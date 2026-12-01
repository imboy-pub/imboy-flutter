/// WP5 (T9) — Workspace API 客户端（双体验 v2.5.2）
///
/// 契约源：imboy `src/api/workspace_handler.erl`（全部 JWT 保护；TSID
/// integer 传输）。错误语义透传：失败统一抛 [WorkspaceApiException]，
/// `code` 携带服务端 envelope code（403 越权 / 404 不存在 / 409 成员冲突 /
/// 980 workspace 已归档），页面据此区分 UI（409 冲突清单、980 归档提示）。
library;

import 'package:dio/dio.dart' show Options;
import 'package:imboy/component/http/channel_id_response_decoder.dart';
import 'package:imboy/store/model/channel_decimal_id.dart';
import 'package:imboy/component/http/http_client.dart';
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/component/http/http_response.dart';
import 'package:imboy/store/model/channel_model.dart';
import 'package:imboy/store/model/group_model.dart';
import 'package:imboy/store/model/workspace_conversation_model.dart';
import 'package:imboy/store/model/workspace_model.dart';
import 'package:imboy/app_core/feature_flags/app_manifest_service.dart';
import 'package:imboy/store/repository/user_repo_local.dart';

/// Workspace API 失败（透传服务端 envelope code 与消息）。
class WorkspaceApiException implements Exception {
  final int code;
  final String message;

  const WorkspaceApiException(this.code, this.message);

  /// 归档写守卫（T7 workspace_guard 稳定错误码）。
  bool get isArchived => code == 980;

  /// 团队码无效/已撤销（T2 invite_code；envelope 981）。
  ///
  /// 字面量与 isArchived(980) 同款风格；契约真源 imboy/include/error_code.hrl
  /// （ErrorCode.WORKSPACE_INVITE_INVALID，生成物已同步）。
  bool get isInviteInvalid => code == 981;

  /// 团队码已过期（T2 invite_code；envelope 982）。
  bool get isInviteExpired => code == 982;

  /// 成员移除冲突（未完成任务 / 项目 Owner 清单由服务端拼进消息）。
  bool get isConflict => code == 409;

  @override
  String toString() => 'WorkspaceApiException($code): $message';
}

/// 工作区 API 客户端。
///
/// 镜像 [ChannelApi] / [GroupMemberApi] 的 HttpClient 模式；与二者不同的
/// 是：本模块所有方法在失败时抛异常而非静默返回空值——Workspace 页面
/// 均设计了独立错误态（Day-1 Bar），静默空值会把失败伪装成"没有数据"。
class WorkspaceApi extends HttpClient {
  // ==================== Workspace 生命周期 ====================

  /// 创建工作区（Template 原子初始化；request_id 幂等）。
  ///
  /// [organizationId] 非空 = 在指定企业下建工作区：服务端按归属裁决
  /// （`workspace_logic:create/4` 的 organization_id 分支），企业成员角色
  /// 不足/跨企业由服务端 403 拒绝，客户端只传事实不做本地放行。
  Future<WorkspaceCreateResult> create({
    required String name,
    required String requestId,
    EntityId? organizationId,
  }) async {
    final resp = await post(
      '/api/v1/workspaces',
      data: {
        'name': name,
        'request_id': requestId,
        if (organizationId != null && organizationId.isNotEmpty)
          'organization_id': organizationId,
      },
    );
    return _unwrap(
      resp,
      (json) => WorkspaceCreateResult.fromJson(json),
      fallback: const WorkspaceCreateResult(
        workspace: WorkspaceModel(id: '', name: '', ownerId: ''),
        channelId: '',
        groupId: '',
        status: 'created',
      ),
    );
  }

  /// 我的工作区列表（分页；稳定排序 created_at DESC,id DESC）。
  Future<WorkspacePageResult<WorkspaceModel>> mine({
    int page = 1,
    int size = 20,
  }) async {
    final resp = await get(
      '/api/v1/workspaces/mine',
      queryParameters: {'page': page, 'size': size},
    );
    return _unwrap(
      resp,
      (json) => WorkspacePageResult.fromJson(json, WorkspaceModel.fromJson),
      fallback: const WorkspacePageResult<WorkspaceModel>(),
    );
  }

  /// 工作区详情（active 工作区成员可读）。
  Future<WorkspaceModel> detail(EntityId workspaceId) async {
    final resp = await get('/api/v1/workspaces/$workspaceId');
    return _unwrap(
      resp,
      WorkspaceModel.fromJson,
      fallback: const WorkspaceModel(id: '', name: '', ownerId: ''),
    );
  }

  /// 改名 / 改 logo（仅 Owner；archived 980）。
  Future<WorkspaceModel> updateProfile(
    EntityId workspaceId, {
    String? name,
    String? logo,
  }) async {
    final data = <String, dynamic>{};
    if (name != null) data['name'] = name;
    if (logo != null) data['logo'] = logo;
    final resp = await post(
      '/api/v1/workspaces/$workspaceId/update',
      data: data,
    );
    return _unwrap(
      resp,
      WorkspaceModel.fromJson,
      fallback: const WorkspaceModel(id: '', name: '', ownerId: ''),
    );
  }

  /// 归档工作区（T7；仅 Owner）。
  Future<void> archive(EntityId workspaceId) async {
    final resp = await post(
      '/api/v1/workspaces/$workspaceId/archive',
      data: <String, dynamic>{},
    );
    _ensureOk(resp);
  }

  /// 恢复工作区（T7；仅 Owner）。
  Future<void> restore(EntityId workspaceId) async {
    final resp = await post(
      '/api/v1/workspaces/$workspaceId/restore',
      data: <String, dynamic>{},
    );
    _ensureOk(resp);
  }

  // ==================== Branding（T12） ====================

  /// 从 branding 接口 envelope 解析白名单视图。
  ///
  /// 服务端契约（workspace_handler branding_read/branding_write）：
  /// payload = `{workspace_id, branding: {name, logo, primaryColor}}` ——
  /// branding 嵌套一层；曾按顶层解析导致读/写返回恒为空（壳主题拿不到
  /// primaryColor、保存后本地回填也被空值覆盖）。
  WorkspaceBranding _unwrapBranding(
    IMBoyHttpResponse resp,
    WorkspaceBranding fallback,
  ) {
    final json = _ensureOk(resp);
    if (json.isEmpty) return fallback;
    final branding = json['branding'];
    if (branding is Map<String, dynamic>) {
      return WorkspaceBranding.fromJson(branding);
    }
    return fallback;
  }

  /// Branding 读（白名单 name/logo/primaryColor）。
  Future<WorkspaceBranding> readBranding(EntityId workspaceId) async {
    final resp = await get('/api/v1/workspaces/$workspaceId/branding');
    return _unwrapBranding(resp, const WorkspaceBranding());
  }

  /// Branding 写（仅 Owner；白名单外键由服务端静默丢弃）。
  ///
  /// 服务端要求请求体 `{branding: {...}}`（branding_write 里
  /// `maps:get(<<"branding">>, PostVals)`，缺键 = 空对象 = 静默无写入）。
  Future<WorkspaceBranding> updateBranding(
    EntityId workspaceId,
    WorkspaceBranding branding,
  ) async {
    final resp = await post(
      '/api/v1/workspaces/$workspaceId/branding',
      data: {'branding': branding.toJson()},
    );
    return _unwrapBranding(resp, branding);
  }

  // ==================== Overview / 资源清单 ====================

  /// Overview：资源摘要 + 工作区成员预览（后端有什么就展示什么）。
  Future<WorkspaceOverview> overview(EntityId workspaceId) async {
    final resp = await get('/api/v1/workspaces/$workspaceId/overview');
    return _unwrap(
      resp,
      WorkspaceOverview.fromJson,
      fallback: const WorkspaceOverview(),
    );
  }

  /// 工作区频道列表（scope=workspace 严格分区；active 成员可读）。
  ///
  /// [status] = active（缺省，等价于未加过滤前的行为）| archived | all。
  /// 治理页要枚举归档频道才能提供「恢复」入口——缺省口径下归档频道
  /// 已退出全部公开面，列表里不会出现。
  /// Complete scoped keyset pages; fail instead of returning a partial directory.
  Future<List<ChannelModel>> channels(
    EntityId workspaceId, {
    String? status,
  }) async {
    // W07.b/c（C2 工作区频道目录 cursor 协议）：manifest 声明
    // list_contracts 时发 pagination=cursor 并线程签名 token（opaque，
    // 终止页 null）；未声明 → 数值 cursor 旧语义零变化（J27.a/b）。
    final signed = AppManifestService.manifest?.listCursorGateEnabled ?? false;
    var cursor = BigInt.zero;
    String? signedToken;
    // ponytail: keep this workspace in memory for local search; use server search for very large directories.
    final result = <ChannelModel>[];
    while (true) {
      final payload = _ensureOk(
        await get(
          '/api/v1/workspaces/$workspaceId/channels',
          options: Options(
            responseDecoder: channelIdResponseDecoder(
              ChannelResponseShape.workspace,
            ),
          ),
          queryParameters: {
            'paged': 1,
            'limit': 200,
            if (signed) 'pagination': 'cursor',
            if (signed && signedToken != null) 'cursor': signedToken,
            if (!signed)
              'cursor': cursor <= BigInt.from(9007199254740991)
                  ? cursor.toInt()
                  : cursor.toString(),
            if (status != null && status.isNotEmpty) 'status': status,
          },
        ),
      );
      final rows = payload['list'];
      final more = payload['has_more'];
      final next =
          BigInt.tryParse('${payload['next_cursor']}') ??
          (signed ? BigInt.zero : BigInt.from(-1));
      final nextDyn = payload['next_cursor'];
      final nextToken = (nextDyn == null || nextDyn.toString().isEmpty)
          ? null
          : nextDyn.toString();
      if (entityIdOf(payload['workspace_id']) != workspaceId ||
          rows is! List ||
          rows.length > 200 ||
          more is! bool ||
          (signed ? false : next < BigInt.zero)) {
        throw WorkspaceApiException(503, t.common.errorNetwork);
      }
      var lastId = cursor;
      for (final row in rows) {
        final channel = _workspaceChannelRow(row, workspaceId, lastId, status);
        lastId = BigInt.parse(channel.id);
        result.add(channel);
      }
      if (!more) {
        if (!signed && next != BigInt.zero) {
          throw WorkspaceApiException(503, t.common.errorNetwork);
        }
        // 签名协议终止页：next_cursor 为空串/缺省即终止（服务端 ws_next_
        // cursor(false,…) → <<>>）；数值协议仍强制 next==0 旧契约。
        return result;
      }
      if (signed) {
        // J20.d：并发新增（更高 id）不误入旧扫描；token 为 opaque，
        // 「前进性/无漏重」由服务端 keyset + J20 PG 向量保证。
        if (rows.isEmpty || nextToken == null) {
          throw WorkspaceApiException(503, t.common.errorNetwork);
        }
        signedToken = nextToken;
      } else {
        if (rows.isEmpty || next != lastId) {
          throw WorkspaceApiException(503, t.common.errorNetwork);
        }
        cursor = next;
      }
    }
  }

  ChannelModel _workspaceChannelRow(
    Object? value,
    EntityId wsId,
    BigInt before,
    String? status,
  ) {
    final canonicalId = value is Map<String, dynamic>
        ? channelDecimalId(value['id'])
        : null;
    final id = canonicalId == null ? null : BigInt.tryParse(canonicalId);
    if (value is! Map<String, dynamic> ||
        id == null ||
        id <= BigInt.zero ||
        (before > BigInt.zero && id >= before) ||
        value['scope'] != 'workspace' ||
        entityIdOf(value['workspace_id']) != wsId ||
        (status == 'all'
            ? ![0, 1].contains(value['status'])
            : value['status'] != (status == 'archived' ? 0 : 1))) {
      throw WorkspaceApiException(503, t.common.errorNetwork);
    }
    return ChannelModel.fromJson(value);
  }

  /// 工作区群列表（scope=workspace 严格分区；active 成员可读）。
  Future<List<GroupModel>> groups(EntityId workspaceId) async {
    final resp = await get(
      '/api/v1/workspaces/$workspaceId/groups',
      options: Options(
        responseDecoder: channelIdResponseDecoder(
          ChannelResponseShape.groupWorkspace,
        ),
      ),
    );
    return _unwrapList(resp, (json) {
      validateGroupResourceId(json);
      return GroupModel.fromJson(json);
    });
  }

  /// 本人已加入的群，完整消费游标；任一页失败不返回部分列表。
  Future<List<GroupModel>> memberGroups(EntityId workspaceId) async =>
      (await _memberGroupRows(workspaceId)).map(GroupModel.fromJson).toList();

  Future<List<WorkspaceConversationModel>> conversations(
    EntityId workspaceId,
  ) async {
    final rows = await _memberGroupRows(workspaceId, preview: true);
    try {
      return rows.map(WorkspaceConversationModel.fromJson).toList();
    } on FormatException {
      throw WorkspaceApiException(503, t.common.errorNetwork);
    }
  }

  /// Group ownership is resolved by the server, independent of the current tab.
  Future<void> markGroupRead(
    EntityId groupId,
    List<String> messageIds, {
    required String owner,
  }) async {
    if (groupId.isEmpty || messageIds.isEmpty) return;
    final ids = messageIds.toSet().toList();
    for (var start = 0; start < ids.length; start += 200) {
      if (owner.isEmpty || UserRepoLocal.to.currentUid != owner) {
        throw WorkspaceApiException(409, t.common.errorNetwork);
      }
      final end = start + 200 < ids.length ? start + 200 : ids.length;
      final reply = await post(
        '/api/v1/groups/$groupId/read',
        data: {'msg_ids': ids.sublist(start, end)},
      );
      if (UserRepoLocal.to.currentUid != owner) {
        throw WorkspaceApiException(409, t.common.errorNetwork);
      }
      _ensureOk(reply);
    }
  }

  Future<List<Map<String, dynamic>>> _memberGroupRows(
    EntityId workspaceId, {
    bool preview = false,
  }) async {
    // W07.b/c（C2 成员群子集 cursor 协议）：manifest 声明 list_contracts
    // 时发 pagination=cursor 并线程签名 token（opaque，终止页 null）；
    // 未声明 → 数值 cursor 旧契约零变化（J27.a/b）。
    final signed = AppManifestService.manifest?.listCursorGateEnabled ?? false;
    var cursor = BigInt.zero;
    String? signedToken;
    final result = <Map<String, dynamic>>[];
    while (true) {
      final payload = _ensureOk(
        await get(
          '/api/v1/workspaces/$workspaceId/groups',
          options: Options(
            responseDecoder: channelIdResponseDecoder(
              ChannelResponseShape.groupWorkspace,
            ),
          ),
          queryParameters: {
            'member_only': 1,
            'limit': 200,
            if (signed) 'pagination': 'cursor',
            if (signed && signedToken != null) 'cursor': signedToken,
            if (!signed)
              'cursor': cursor <= BigInt.from(9007199254740991)
                  ? cursor.toInt()
                  : cursor.toString(),
            if (preview) 'preview': 1,
          },
        ),
      );
      final raw = payload['list'];
      final more = payload['has_more'];
      final next = BigInt.tryParse('${payload['next_cursor']}');
      final nextDyn = payload['next_cursor'];
      final nextToken = (nextDyn == null || nextDyn.toString().isEmpty)
          ? null
          : nextDyn.toString();
      if (entityIdOf(payload['workspace_id']) != workspaceId ||
          raw is! List ||
          raw.length > 200 ||
          more is! bool ||
          (signed ? false : next == null || next < BigInt.zero)) {
        throw WorkspaceApiException(503, t.common.errorNetwork);
      }
      var lastId = cursor;
      for (final value in raw) {
        final (row, id) = _memberGroupRow(value, workspaceId, lastId);
        lastId = id;
        result.add(row);
      }
      if (!more) {
        if (!signed && next != BigInt.zero) {
          throw WorkspaceApiException(503, t.common.errorNetwork);
        }
        // 签名协议终止页：next_cursor 空串/缺省即终止。
        return result;
      }
      if (signed) {
        if (raw.isEmpty || nextToken == null) {
          throw WorkspaceApiException(503, t.common.errorNetwork);
        }
        signedToken = nextToken;
      } else {
        if (raw.isEmpty || next == null || next != lastId) {
          throw WorkspaceApiException(503, t.common.errorNetwork);
        }
        cursor = next;
      }
    }
  }

  (Map<String, dynamic>, BigInt) _memberGroupRow(
    Object? raw,
    EntityId workspaceId,
    BigInt after,
  ) {
    if (raw is! Map<String, dynamic> ||
        raw['scope'] != 'workspace' ||
        entityIdOf(raw['workspace_id']) != workspaceId ||
        raw['status'] != 1) {
      throw WorkspaceApiException(503, t.common.errorNetwork);
    }
    final id = BigInt.tryParse(GroupModel.fromJson(raw).groupId) ?? BigInt.zero;
    if (id <= after) {
      throw WorkspaceApiException(503, t.common.errorNetwork);
    }
    return (raw, id);
  }

  // ==================== 工作区成员（Workspace Member） ====================

  /// 工作区成员分页列表（active 成员可读）。
  Future<WorkspacePageResult<WorkspaceMemberModel>> members(
    EntityId workspaceId, {
    int page = 1,
    int size = 20,
  }) async {
    final resp = await get(
      '/api/v1/workspaces/$workspaceId/members',
      queryParameters: {'page': page, 'size': size},
    );
    return _unwrap(
      resp,
      (json) =>
          WorkspacePageResult.fromJson(json, WorkspaceMemberModel.fromJson),
      fallback: const WorkspacePageResult<WorkspaceMemberModel>(),
    );
  }

  /// 邀请工作区成员（仅 Owner；仅已注册用户；幂等；不自动入群/订阅）。
  ///
  /// 返回 `status`: changed | unchanged（幂等命中）。
  Future<String> invite({
    required EntityId workspaceId,
    required EntityId userId,
    required WorkspaceMemberRole role,
  }) async {
    final resp = await post(
      '/api/v1/workspaces/$workspaceId/members/invite',
      data: {'user_id': userId, 'role': role.wireName},
    );
    final payload = _ensureOk(resp);
    return payload['status']?.toString() ?? '';
  }

  /// 移除工作区成员（仅 Owner）。
  ///
  /// 冲突（仍是项目 Owner / 有未完成任务）时服务端返回 409，消息内含
  /// 冲突清单文本——以 [WorkspaceApiException.message] 原样透出。
  Future<void> removeMember({
    required EntityId workspaceId,
    required EntityId userId,
  }) async {
    final resp = await post(
      '/api/v1/workspaces/$workspaceId/members/remove',
      data: {'user_id': userId},
    );
    _ensureOk(resp);
  }

  /// 改角色（仅 Owner；最后 Owner 保护）。
  Future<void> changeRole({
    required EntityId workspaceId,
    required EntityId userId,
    required WorkspaceMemberRole role,
  }) async {
    final resp = await post(
      '/api/v1/workspaces/$workspaceId/members/role',
      data: {'user_id': userId, 'role': role.wireName},
    );
    _ensureOk(resp);
  }

  /// 主 Owner 转移（仅 Owner；目标须为非 Guest active 成员）。
  Future<void> transferOwner({
    required EntityId workspaceId,
    required EntityId userId,
  }) async {
    final resp = await post(
      '/api/v1/workspaces/$workspaceId/members/transfer_owner',
      data: {'user_id': userId},
    );
    _ensureOk(resp);
  }

  // ==================== 团队码（T2.5 invite_code / join） ====================

  /// 生成团队码（仅 Owner；一工作区一个 active 码，重新生成覆盖旧码）。
  ///
  /// envelope data `{code, expires_at}`（8 位大写字母数字）；错误透传
  /// [WorkspaceApiException]（403 越权 / 980 归档）。
  Future<WorkspaceInviteCode> createInviteCode(EntityId workspaceId) async {
    final resp = await post(
      '/api/v1/workspaces/$workspaceId/invite_code',
      data: <String, dynamic>{},
    );
    return _unwrap(
      resp,
      WorkspaceInviteCode.fromJson,
      fallback: const WorkspaceInviteCode(),
    );
  }

  /// 团队码加入工作区（body `{code}`；joined | unchanged 均为成功）。
  ///
  /// 错误语义（envelope code）：981 码无效/已撤销、982 码过期、980 工作区
  /// 已归档、404 不存在——页面经 [WorkspaceApiException.isInviteInvalid] /
  /// [WorkspaceApiException.isInviteExpired] 等区分 UI 文案。
  Future<WorkspaceJoinResult> joinByCode(String code) async {
    final resp = await post('/api/v1/workspaces/join', data: {'code': code});
    return _unwrap(
      resp,
      WorkspaceJoinResult.fromJson,
      fallback: const WorkspaceJoinResult(),
    );
  }

  /// 撤销团队码（仅 Owner；幂等：无 active 码 → revoked 0）。
  ///
  /// 撤销后输码即 981。envelope data `{revoked}`。
  Future<int> revokeInviteCode(EntityId workspaceId) async {
    final resp = await post(
      '/api/v1/workspaces/$workspaceId/invite_code/revoke',
      data: <String, dynamic>{},
    );
    final payload = _ensureOk(resp);
    return (payload['revoked'] as num?)?.toInt() ?? 0;
  }

  // ==================== 内部：envelope 解包 ====================

  Future<Map<String, dynamic>> attachments(
    EntityId workspaceId,
    Map<String, dynamic> filters,
  ) async {
    final response = await get(
      '/api/v1/workspaces/$workspaceId/attachments',
      queryParameters: filters,
    );
    final payload = _ensureOk(response);
    if (payload['items'] is! List ||
        entityIdOf(payload['workspace_id']) != workspaceId) {
      throw const WorkspaceApiException(502, 'Invalid attachment index');
    }
    final items = payload['items'] as List;
    if (items.length > 100 ||
        items.any(
          (item) =>
              !_validAttachment(item) ||
              (item is Map &&
                  item['scope'] == 'talk_record' &&
                  entityIdOf(item['workspace_id']) != workspaceId),
        )) {
      throw const WorkspaceApiException(502, 'Invalid attachment metadata');
    }
    final cursor = payload['next_cursor'];
    if (cursor != null) {
      final next = int.tryParse(entityIdOf(cursor));
      final previous = int.tryParse('${filters['cursor']}');
      if (next == null || next <= 0 || (previous != null && next >= previous)) {
        throw const WorkspaceApiException(502, 'Invalid attachment cursor');
      }
    }
    return payload;
  }

  Future<Map<String, dynamic>> organizationAttachments(
    EntityId organizationId,
    Map<String, dynamic> filters,
  ) async {
    final response = await get(
      '/api/v1/organizations/$organizationId/attachments',
      queryParameters: filters,
    );
    final payload = _ensureOk(response);
    if (payload['items'] is! List ||
        entityIdOf(payload['organization_id']) != organizationId ||
        payload['workspace_id'] != null) {
      throw const WorkspaceApiException(
        502,
        'Invalid organization attachment index',
      );
    }
    final items = payload['items'] as List;
    if (items.length > 100 ||
        items.any(
          (row) =>
              !_validAttachment(row) ||
              entityIdOf((row as Map)['organization_id']) != organizationId,
        )) {
      throw const WorkspaceApiException(502, 'Invalid attachment metadata');
    }
    final cursor = payload['next_cursor'];
    if (cursor != null) {
      final next = int.tryParse(entityIdOf(cursor));
      final previous = int.tryParse('${filters['cursor']}');
      if (next == null || next <= 0 || (previous != null && next >= previous)) {
        throw const WorkspaceApiException(502, 'Invalid attachment cursor');
      }
    }
    return payload;
  }

  bool _validAttachment(Object? row) {
    if (row is! Map<String, dynamic>) return false;
    final id = int.tryParse(entityIdOf(row['id']));
    return id != null &&
        id > 0 &&
        row['name'] is String &&
        row['size'] is num &&
        ['group', 'channel', 'talk_record'].contains(row['scope']) &&
        row['scope_ref'] != null &&
        (row['scope'] != 'talk_record' ||
            (row['open_kind'] == 'talk_record' &&
                (int.tryParse(entityIdOf(row['record_id'])) ?? 0) > 0 &&
                entityIdOf(row['record_id']) ==
                    entityIdOf(row['scope_ref']))) &&
        !row.containsKey('path') &&
        !row.containsKey('url');
  }

  /// V3 直连签发载荷（合同 B01 §1）：`{url, expires_at, method}`。
  /// `expiresAtSec` 为 unix 秒；载荷无该键时为 null（客户端按 scope 缓存
  /// 上限兜底）。
  Future<(String, int?)> attachmentGrant(
    EntityId workspaceId,
    EntityId attachmentId,
  ) async {
    final response = await get(
      '/api/v1/workspaces/$workspaceId/attachments/$attachmentId/open',
    );
    final payload = _ensureOk(response);
    final url = payload['url'];
    if (url is! String || url.isEmpty) {
      throw const WorkspaceApiException(502, 'Invalid attachment URL');
    }
    int? expiresAtSec;
    final raw = payload['expires_at'];
    if (raw is int && raw > 0) {
      expiresAtSec = raw.abs() < 1000000000000 ? raw : raw ~/ 1000;
    } else if (raw is String) {
      final asInt = int.tryParse(raw);
      if (asInt != null && asInt > 0) {
        expiresAtSec = asInt.abs() < 1000000000000 ? asInt : asInt ~/ 1000;
      } else {
        final parsed = DateTime.tryParse(raw);
        if (parsed != null) {
          expiresAtSec = parsed.millisecondsSinceEpoch ~/ 1000;
        }
      }
    }
    return (url, expiresAtSec);
  }

  Future<String> attachmentUrl(
    EntityId workspaceId,
    EntityId attachmentId,
  ) async => (await attachmentGrant(workspaceId, attachmentId)).$1;

  Map<String, dynamic> _ensureOk(IMBoyHttpResponse resp) {
    if (!resp.ok) {
      throw WorkspaceApiException(resp.code, resp.msg);
    }
    return IMBoyHttpResponse.payloadAsMap(resp.payload);
  }

  T _unwrap<T>(
    IMBoyHttpResponse resp,
    T Function(Map<String, dynamic>) fromJson, {
    required T fallback,
  }) {
    final payload = _ensureOk(resp);
    if (payload.isEmpty) return fallback;
    return fromJson(payload);
  }

  List<T> _unwrapList<T>(
    IMBoyHttpResponse resp,
    T Function(Map<String, dynamic>) fromJson,
  ) {
    _ensureOk(resp);
    final payload = resp.payload;
    final rows = payload is Map ? payload['list'] : null;
    if (rows is! List) return [];
    return rows
        .map((row) {
          if (row is! Map<String, dynamic>) {
            throw const FormatException('invalid group list row');
          }
          return fromJson(row);
        })
        .toList(growable: false);
  }
}
