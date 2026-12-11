/// 日程卡片自愈：B′ `schedule_invalidate` 消费 + 渲染期/事件驱动 refetch
/// （ECC-074 O3.2 F/B′ 消费侧）。
///
/// 职责（设计：`.task-state/ecc074-o3-impl` O3.1 §3.2 / O3.2 §1.4/§1.6）：
///   - detail 重取（权威源）+ per-schedule single-flight：同 schedule_id
///     至多一个 refetch 在飞，并发调用共享同一在飞 Future（完成序=请求序，
///     last-write-wins——最后落库的即最新权威快照）；
///   - 防乱序比较：以本地消息 payload 的 schedule_updated_at 为基准，
///     incoming 明显更旧才跳过；相等/异常/无法解析一律应用（偏向服务端真相，
///     详 O3.2 §1.4，updated_at 非单调性已披露）；
///   - patch 只写回 payload.id == schedule_id 的 groupSchedule 消息，
///     且禁改 `status`（消息投递/撤回状态）键——日程态走 `schedule_status`。
///
/// 线格式注记（后端 PR #270）：`/msg/history` 响应经既有
/// `elib_cnv:convert_at_timestamps` 把 `*_at` 字段统一为整数毫秒，
/// 而 B′ 事件 payload 的 updated_at 为 RFC3339 字符串——本文件的
/// [parseScheduleUpdatedAtMs] 对两种形态均防御解析。
library;

import 'dart:async';

import 'package:imboy/component/helper/func.dart';
import 'package:imboy/component/http/http_exceptions.dart';
import 'package:imboy/modules/messaging/infrastructure/message_model_mapper.dart';
import 'package:imboy/service/event_bus.dart';
import 'package:imboy/service/group_schedule_service.dart';
import 'package:imboy/store/api/group_schedule_api.dart';
import 'package:imboy/store/model/channel_decimal_id.dart';
import 'package:imboy/store/model/message_model.dart';
import 'package:imboy/store/repository/message_repo_sqlite.dart';
import 'package:imboy/store/repository/user_repo_local.dart';
import 'package:imboy/utils/conversation_uk3_generator.dart';

/// detail 重取超时（O3.1 §3.2：10s）。
const Duration scheduleDetailTimeout = Duration(seconds: 10);

/// per-schedule single-flight：同 id 至多一个 refetch 在飞。
final Map<String, Future<void>> _scheduleRefetchInFlight = {};

/// 测试钩子：清空 single-flight 状态（用例间隔离）。
void resetScheduleRefetchForTest() {
  _scheduleRefetchInFlight.clear();
}

/// 测试钩子：指定 id 的 refetch 是否在飞。
bool isScheduleRefetchInFlight(String scheduleId) =>
    _scheduleRefetchInFlight.containsKey(scheduleId);

/// 防乱序基准解析：schedule_updated_at 支持 int/num 毫秒、十进制字符串毫秒、
/// RFC3339 字符串；无法解析返回 null（异常形态由调用方按"一律应用"处理）。
int? parseScheduleUpdatedAtMs(Object? raw) {
  if (raw == null) return null;
  if (raw is int) return raw > 0 ? raw : null;
  if (raw is num) return raw.toInt() > 0 ? raw.toInt() : null;
  final text = raw.toString().trim();
  if (text.isEmpty) return null;
  final asInt = int.tryParse(text);
  if (asInt != null) return asInt > 0 ? asInt : null;
  final dt = DateTime.tryParse(text);
  if (dt != null) return dt.millisecondsSinceEpoch;
  return null;
}

/// incoming 是否比本地基准「明显更旧」（true=跳过 refetch）。
/// 任一方无法解析 → false（一律应用，偏向服务端真相；O3.2 §1.4）。
bool isIncomingStale(Object? incomingUpdatedAt, Object? localUpdatedAt) {
  final incoming = parseScheduleUpdatedAtMs(incomingUpdatedAt);
  final local = parseScheduleUpdatedAtMs(localUpdatedAt);
  if (incoming == null || local == null) return false;
  return incoming < local;
}

/// 渲染期/事件驱动的日程卡自愈入口：detail 重取 → 本地 patch → 广播。
/// per-schedule single-flight；同 id 并发调用共享同一在飞 Future。
Future<void> refetchScheduleMessage({
  required String groupId,
  required String scheduleId,
}) {
  final existing = _scheduleRefetchInFlight[scheduleId];
  if (existing != null) return existing;
  final future = _doRefetchScheduleMessage(
    groupId: groupId,
    scheduleId: scheduleId,
  ).whenComplete(() => _scheduleRefetchInFlight.remove(scheduleId));
  _scheduleRefetchInFlight[scheduleId] = future;
  return future;
}

Future<void> _doRefetchScheduleMessage({
  required String groupId,
  required String scheduleId,
}) async {
  final uid = UserRepoLocal.to.currentUid;
  final repo = MessageRepo(tableName: MessageRepo.getTableName('C2G'));
  final uk3 = ConversationUk3Generator.generateSmart(
    type: 'C2G',
    currentUserId: uid,
    peerId: groupId,
  );
  final candidates = await repo.findByMsgTypeInConversation(
    conversationUk3: uk3,
    msgType: 'groupSchedule',
  );
  MessageModel? target;
  for (final msg in candidates) {
    final payload = msg.payloadMap;
    if (payload['id']?.toString() == scheduleId) {
      target = msg;
      break;
    }
  }
  if (target == null) {
    // 本地无该日程卡（窗口外/未拉到）：仅刷新列表态，无卡可 patch
    // （O3 蓝图 §4.4 步骤 3 的空命中分支）。
    AppEventBus.fire(
      ScheduleUpdatedEvent(groupId: groupId, scheduleId: scheduleId),
    );
    return;
  }
  final schedule = await fetchScheduleDetail(
    groupId: groupId,
    scheduleId: scheduleId,
  );
  if (schedule == null) {
    // 终态（401 族/403/404/400）：ACK 语义由 B′ 分发层承接，这里仅放弃 patch。
    return;
  }
  await patchScheduleMessage(
    repo: repo,
    target: target,
    schedule: schedule,
    groupId: groupId,
    scheduleId: scheduleId,
  );
}

/// detail 重取（10s 超时 + 终态/瞬态分类，O3.2 §1.6 表）。
///
/// 返回 schedule 权威 map；返回 null = 终态（401 族/403/404/400：重试无意义，
/// 上层按 ACK+log 丢弃）；瞬态（5xx/超时/断网）抛出——由 B′ 分发层 rethrow
/// 触发服务端重投（渲染期调用按 best-effort 捕获记日志）。
Future<Map<String, dynamic>?> fetchScheduleDetail({
  required String groupId,
  required String scheduleId,
}) async {
  late final Map<String, dynamic> detail;
  try {
    final fetched = await GroupScheduleApi()
        .getSchedule(groupId: groupId, scheduleId: scheduleId)
        .timeout(scheduleDetailTimeout);
    if (fetched == null) {
      // payload 空/参数非法 → 400 族终态：ACK+log，不再重试
      iPrint(
        '[schedule_invalidate] detail empty scheduleId=$scheduleId（终态 ACK+log）',
      );
      return null;
    }
    detail = fetched;
  } on TimeoutException {
    // 瞬态：超时 → 服务端重投/离线补拉自愈
    rethrow;
  } catch (e) {
    final code = e is HttpException ? e.code : -1;
    if (isScheduleDetailTerminalCode(code)) {
      iPrint(
        '[schedule_invalidate] detail terminal code=$code '
        'scheduleId=$scheduleId（终态 ACK+log，不再重试）',
      );
      return null;
    }
    // 瞬态（5xx/网络/未知）：rethrow → 不 ACK → 服务端重投
    rethrow;
  }
  final schedule = (detail['schedule'] as Map<String, dynamic>?) ?? detail;
  return schedule;
}

/// O3.2 §1.6 分类表终态码集合：401 族（401/705/706/910 会话终结）、
/// 403（非成员/已退群）、404（已删除）、400（参数错，不应发生）。
bool isScheduleDetailTerminalCode(int code) =>
    const {400, 401, 403, 404, 705, 706, 910}.contains(code);

/// 权威 detail → 本地日程卡 patch（last-write-wins，无条件落库）。
///
/// 只合并日程语义键；`status`（消息投递/撤回状态）键禁改——payload 展开会
/// 覆盖 App metadata 的消息状态（硬约束：字段名必须是 schedule_status）。
Future<void> patchScheduleMessage({
  required MessageRepo repo,
  required MessageModel target,
  required Map<String, dynamic> schedule,
  required String groupId,
  required String scheduleId,
}) async {
  final payload = target.payloadMap;
  final patch = <String, dynamic>{
    'schedule_status': schedule['status'],
    if (schedule['end_time'] != null) 'end_time': schedule['end_time'],
    if (schedule['start_time'] != null) 'start_time': schedule['start_time'],
    if (schedule['title'] != null) 'title': schedule['title'],
    // detail 响应经 schedule_transfer 已剥离 updated_at；在场则落基准
    if (schedule['updated_at'] != null)
      'schedule_updated_at': schedule['updated_at'],
    'group_id': groupId,
  };
  final merged = <String, dynamic>{...payload}..addAll(patch);
  await repo.update({'id': target.id, MessageRepo.payload: merged});
  target.payload = merged;
  // 与 setSysPrompt 同款：广播更新后的消息，聊天页原位刷新卡片
  AppEventBus.fireData([await target.toTypeMessage()], 'List<Message>');
}

/// ============================================================
/// B′：schedule_invalidate 薄失效事件消费（O3.2 §1.6 分类表）
/// ============================================================

/// 事件 payload 解析结果（sealed，镜像 group_notice_s2c.dart 风格）。
sealed class ScheduleInvalidateParseResult {
  const ScheduleInvalidateParseResult();
}

/// 合法 payload 的结构化视图。
final class ScheduleInvalidatePayload extends ScheduleInvalidateParseResult {
  /// 日程 ID（sched_…，必需）
  final String scheduleId;

  /// 群 ID（十进制字符串，硬约束：Web 端 V8 精度）
  final String groupId;

  /// cancel | update
  final String action;

  /// 写后行值（int 毫秒；RFC3339/字符串均防御解析；无法解析为 null）
  final int? updatedAtMs;

  const ScheduleInvalidatePayload({
    required this.scheduleId,
    required this.groupId,
    required this.action,
    required this.updatedAtMs,
  });
}

/// 解析失败（reason 为稳定机器码）。
final class ScheduleInvalidateParseError extends ScheduleInvalidateParseResult {
  final String reason;
  const ScheduleInvalidateParseError(this.reason);
}

/// 解析 S2C `schedule_invalidate` payload；非法帧返回稳定机器码。
ScheduleInvalidateParseResult parseScheduleInvalidatePayload(
  Map<String, dynamic> payload,
) {
  final scheduleId = payload['schedule_id']?.toString().trim() ?? '';
  if (scheduleId.isEmpty) {
    return const ScheduleInvalidateParseError('invalid_schedule_id');
  }
  final groupId = channelDecimalId(payload['group_id']);
  if (groupId == null) {
    return const ScheduleInvalidateParseError('invalid_group_id');
  }
  final action = payload['action']?.toString() ?? '';
  if (action != 'cancel' && action != 'update') {
    return const ScheduleInvalidateParseError('invalid_action');
  }
  return ScheduleInvalidatePayload(
    scheduleId: scheduleId,
    groupId: groupId,
    action: action,
    updatedAtMs: parseScheduleUpdatedAtMs(payload['updated_at']),
  );
}

/// 防乱序裁决（纯函数）：仅当双方可解析且 incoming < local 才跳过 refetch。
bool shouldSkipScheduleRefetch(int? incomingMs, int? localMs) =>
    incomingMs != null && localMs != null && incomingMs < localMs;

/// B′ 分发入口：**await（禁 unawaited）**——P0-1 不变量「效果落库成功才 ACK」。
///
/// 语义（O3.2 §1.6）：
///   - 非法帧 / 防乱序跳过 / detail 终态码 → 正常返回（上层 ACK 丢弃，终态）；
///   - 瞬态（detail 5xx/超时/断网）→ **rethrow**（上层不 ACK → 服务端
///     18s×6 重发 → 离线补拉逐帧重投）；
///   - patch 落库成功 → 上层 ACK（帧 id 去重 + single-flight 去抖）。
Future<void> handleScheduleInvalidateS2C({
  required Map<String, dynamic> payload,
  void Function(String message)? log,
}) async {
  final logFn = log ?? iPrint;
  final parsed = parseScheduleInvalidatePayload(payload);
  switch (parsed) {
    case ScheduleInvalidateParseError(:final reason):
      logFn(
        '[schedule_invalidate] parse_failed reason=$reason payload=$payload',
      );
      return;
    case ScheduleInvalidatePayload p:
      final localBase = await readLocalScheduleUpdatedAtMs(
        p.groupId,
        p.scheduleId,
      );
      if (shouldSkipScheduleRefetch(p.updatedAtMs, localBase)) {
        logFn(
          '[schedule_invalidate] stale skip scheduleId=${p.scheduleId} '
          'local=$localBase incoming=${p.updatedAtMs}',
        );
        return;
      }
      await refetchScheduleMessage(
        groupId: p.groupId,
        scheduleId: p.scheduleId,
      );
  }
}

/// 读本地日程卡 payload 的 schedule_updated_at 基准（无卡返回 null）。
Future<int?> readLocalScheduleUpdatedAtMs(
  String groupId,
  String scheduleId,
) async {
  final uid = UserRepoLocal.to.currentUid;
  final repo = MessageRepo(tableName: MessageRepo.getTableName('C2G'));
  final uk3 = ConversationUk3Generator.generateSmart(
    type: 'C2G',
    currentUserId: uid,
    peerId: groupId,
  );
  final candidates = await repo.findByMsgTypeInConversation(
    conversationUk3: uk3,
    msgType: 'groupSchedule',
  );
  for (final msg in candidates) {
    final payload = msg.payloadMap;
    if (payload['id']?.toString() == scheduleId) {
      return parseScheduleUpdatedAtMs(payload['schedule_updated_at']);
    }
  }
  return null;
}
