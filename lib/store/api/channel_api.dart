import 'package:dio/dio.dart' show Options;
import 'package:imboy/component/http/http_request_policy.dart';
import 'package:imboy/component/http/channel_id_response_decoder.dart';
import 'package:imboy/config/env.dart';
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/store/repository/user_repo_local.dart';
import 'package:imboy/component/http/http_client.dart';
import 'package:imboy/component/http/http_exceptions.dart';
import 'package:imboy/component/http/http_response.dart';
import 'package:imboy/component/ui/app_loading.dart';
import 'package:imboy/service/creation_receipt/creation_receipt_contract.dart';
import 'package:imboy/store/model/channel_model.dart';
import 'package:imboy/store/model/channel_decimal_id.dart';
import 'package:imboy/store/model/channel_message_model.dart';
import 'package:imboy/store/model/channel_order_model.dart';
import 'package:imboy/store/model/channel_stats_model.dart';
import 'package:imboy/store/model/model_parse_utils.dart';

import 'channel_comment_api.dart';
import 'channel_micro_community_api.dart';
import 'channel_message_interaction_api.dart';
import 'channel_micro_community_policy.dart';
import 'channel_results.dart';

export 'channel_results.dart';

/// 频道 API 客户端
///
/// 负责与后端 API 通信，处理频道相关的网络请求
class ChannelApi extends HttpClient
    with
        ChannelMicroCommunityApi,
        ChannelCommentApi,
        ChannelMessageInteractionApi {
  /// Fail closed for stale manifests, delivery profiles and disabled channel flags.
  static bool get microCommunityEnabled => ChannelMicroCommunityPolicy.enabled;

  // ==================== 频道 CRUD ====================

  /// 创建频道
  Future<ChannelModel?> createChannel({
    required String name,
    String? description,
    String? avatar,
    int visibility = 0,
    int accessType = 0,
    int joinPolicy = 0,
    String? customId,
    List<String>? tags,
  }) async {
    final data = <String, dynamic>{
      'name': name,
      'visibility': visibility,
      'access_type': accessType,
      'join_policy': joinPolicy,
    };

    if (description != null) data['description'] = description;
    if (avatar != null) data['avatar'] = avatar;
    if (customId != null) data['custom_id'] = customId;
    if (tags != null) data['tags'] = tags;

    final resp = await post(
      '/api/v1/channel/create',
      data: data,
      options: Options(
        responseDecoder: channelIdResponseDecoder(ChannelResponseShape.detail),
      ),
    );

    if (!resp.ok || resp.payload == null) {
      return null;
    }

    return ChannelModel.fromJson(IMBoyHttpResponse.payloadAsMap(resp.payload));
  }

  /// W04.d.c：创建频道受理合同请求（§6.4 C1）。
  ///
  /// [fields] 为创建字段（name/visibility/access_type/join_policy/
  /// description/avatar/custom_id/tags/scope/workspace_id），重放时由
  /// 调用方传入存储意图的原载荷（同键绝不换载荷）；本方法只附加
  /// request_id/recover_only。既有键less [createChannel] 原样保留为
  /// 能力未启用时的回退路径（回归红线：绝不剥键）。
  Future<CreationReceiptResult> createChannelWithReceipt({
    required String requestId,
    required Map<String, dynamic> fields,
    bool recoverOnly = false,
    void Function()? guard,
  }) async {
    final data = <String, dynamic>{
      ...fields,
      'request_id': requestId,
      if (recoverOnly) 'recover_only': true,
    };
    final resp = await post(
      '/api/v1/channel/create',
      data: data,
      options: Options(
        responseDecoder: channelIdResponseDecoder(ChannelResponseShape.detail),
        extra: guard == null
            ? null
            : {httpRequestGuard: guard, httpNoAutoRetry: true},
      ),
    );
    // 传输层失败（网络断连/超时/会话切换等）：结果未知——服务端可能已受理
    // 也可能未收到；调用方必须保留意图，不得当作"信封已确认拒绝"。
    // 仅 BadRequestException（envelope 业务错误）与 BadResponseException
    // （响应形状损坏）代表已完成 HTTP 交换。
    if (!resp.ok &&
        resp.error is! BadRequestException &&
        resp.error is! BadResponseException) {
      return CreationReceiptResult(ok: false, errorText: resp.msg);
    }
    return parseCreationReceiptResponse(
      ok: resp.ok,
      code: resp.code,
      msg: resp.msg,
      payload: resp.payload,
      extractResourceId: (payload) {
        final cid = payload['channel_id'];
        return cid == null ? null : '$cid';
      },
    );
  }

  /// 获取频道信息
  Future<ChannelModel?> getChannel(String channelId) async {
    final resp = await get(
      '/api/v1/channel/$channelId',
      options: Options(
        responseDecoder: channelIdResponseDecoder(ChannelResponseShape.detail),
      ),
    );

    if (!resp.ok || resp.payload == null) {
      return null;
    }

    return ChannelModel.fromJson(IMBoyHttpResponse.payloadAsMap(resp.payload));
  }

  /// 保留服务端拒绝、网络异常与无效响应，供具备错误态的详情链使用。
  Future<ChannelModel> getChannelChecked(String channelId) async {
    final resp = await get(
      '/api/v1/channel/$channelId',
      options: Options(
        responseDecoder: channelIdResponseDecoder(ChannelResponseShape.detail),
      ),
    );
    return _parseChannelResponse(resp);
  }

  /// 通过自定义 ID 获取频道
  Future<ChannelModel?> getChannelByCustomId(String customId) async {
    final resp = await get(
      '/api/v1/channel/by_custom_id/$customId',
      options: Options(
        responseDecoder: channelIdResponseDecoder(ChannelResponseShape.detail),
      ),
    );

    if (!resp.ok || resp.payload == null) {
      return null;
    }

    return ChannelModel.fromJson(IMBoyHttpResponse.payloadAsMap(resp.payload));
  }

  Future<ChannelModel> getChannelByCustomIdChecked(String customId) async {
    final resp = await get(
      '/api/v1/channel/by_custom_id/$customId',
      options: Options(
        responseDecoder: channelIdResponseDecoder(ChannelResponseShape.detail),
      ),
    );
    return _parseChannelResponse(resp);
  }

  ChannelModel _parseChannelResponse(IMBoyHttpResponse response) {
    response.throwIfFailed();
    if (response.payload is! Map<String, dynamic>) {
      throw const FormatException('invalid channel payload');
    }
    final channel = ChannelModel.fromJson(
      response.payload as Map<String, dynamic>,
    );
    if ((BigInt.tryParse(channel.id) ?? BigInt.zero) <= BigInt.zero) {
      throw const FormatException('invalid channel id');
    }
    return channel;
  }

  /// 更新频道信息
  Future<ChannelModel?> updateChannel(
    String channelId, {
    String? name,
    String? description,
    String? avatar,
    List<String>? tags,
    String? customId,
  }) async {
    final data = <String, dynamic>{};

    if (name != null) data['name'] = name;
    if (description != null) data['description'] = description;
    if (avatar != null) data['avatar'] = avatar;
    if (tags != null) data['tags'] = tags;
    // 仅在原值为空时才由调用方传入；后端 resolve_custom_id_update 会二次校验
    // 「设过即锁定」，客户端置灰只是体验，不是权威。
    if (customId != null) data['custom_id'] = customId;

    final resp = await put(
      '/api/v1/channel/$channelId/update',
      data: data,
      options: Options(
        responseDecoder: channelIdResponseDecoder(ChannelResponseShape.detail),
      ),
    );

    if (!resp.ok) {
      throw Exception(resp.msg);
    }

    if (resp.payload == null) {
      throw Exception(
        resp.msg.isEmpty ? 'update response payload is empty' : resp.msg,
      );
    }

    return ChannelModel.fromJson(IMBoyHttpResponse.payloadAsMap(resp.payload));
  }

  /// 删除频道
  Future<bool> deleteChannel(String channelId) async {
    final resp = await post(
      '/api/v1/channel/$channelId/delete',
      data: <String, dynamic>{},
    );
    return resp.ok;
  }

  /// 归档频道（GZAPP-02/G4 契约：`POST /channel/:id/archive`）。
  ///
  /// 权限为「频道创建者 或 所属企业 owner/admin」（GZAPP-03）；服务端 403
  /// 是唯一裁决。工作区已归档时同事务 980 拒绝。返回 null = 成功，
  /// 非 null = 服务端错误文案（页面原样透出，不叠兜底）。
  Future<String?> archiveChannel(String channelId) async {
    final resp = await post(
      '/api/v1/channel/$channelId/archive',
      data: <String, dynamic>{},
    );
    if (resp.ok) return null;
    return resp.msg.isEmpty ? '${resp.code}' : '${resp.msg} (${resp.code})';
  }

  /// 恢复频道（仅归档态可恢复；非归档态服务端 409）。
  Future<String?> restoreChannel(String channelId) async {
    final resp = await post(
      '/api/v1/channel/$channelId/restore',
      data: <String, dynamic>{},
    );
    if (resp.ok) return null;
    return resp.msg.isEmpty ? '${resp.code}' : '${resp.msg} (${resp.code})';
  }

  // ==================== 订阅管理 ====================

  Options _subscriptionWriteOptions() {
    final user = UserRepoLocal.to;
    final uid = user.currentUid;
    final generation = user.sessionGeneration;
    final source = Env().apiBaseUrl;
    return Options(
      extra: {
        httpNoAutoRetry: true,
        httpRequestGuard: () {
          if (uid.isEmpty ||
              user.currentUid != uid ||
              !user.isCurrentSession(generation) ||
              user.isAuthTransitioning ||
              Env().apiBaseUrl != source) {
            throw StateError('stale channel subscription session');
          }
        },
      },
    );
  }

  /// 订阅频道
  Future<bool> subscribe(String channelId) async {
    final options = _subscriptionWriteOptions();
    final resp = await post(
      '/api/v1/channel/$channelId/subscribe',
      data: <String, dynamic>{},
      options: options,
    );
    if (!resp.ok) {
      // 透出后端中文原因（如"私有频道需要邀请"），页面层不再叠兜底文案
      _showSubscriptionErrorIfCurrent(resp.msg, options);
      return false;
    }
    return true;
  }

  void _showSubscriptionErrorIfCurrent(String message, Options options) {
    try {
      (options.extra![httpRequestGuard] as void Function())();
      AppLoading.showBackendError(message);
    } catch (_) {
      // An obsolete request must not show its error in another account.
    }
  }

  /// 取消订阅
  Future<bool> unsubscribe(String channelId) async {
    final options = _subscriptionWriteOptions();
    final resp = await post(
      '/api/v1/channel/$channelId/unsubscribe',
      data: <String, dynamic>{},
      options: options,
    );
    if (!resp.ok) {
      _showSubscriptionErrorIfCurrent(resp.msg, options);
      return false;
    }
    return true;
  }

  List<ChannelModel> _parseChannelList(dynamic payload) {
    final rows = payload is Map ? payload['list'] : null;
    if (rows is! List) return [];
    return rows.map((row) {
      if (row is! Map<String, dynamic>) {
        throw const FormatException('invalid channel list row');
      }
      return _channelListRow(row);
    }).toList();
  }

  ChannelModel _channelListRow(Map<String, dynamic> json) {
    final rawId = json['id'];
    if ((rawId is! String && rawId is! int) ||
        !RegExp(r'^[0-9]+$').hasMatch('$rawId') ||
        channelDecimalId(rawId) == null) {
      throw const FormatException('invalid channel id field: id');
    }
    return ChannelModel.fromJson(json);
  }

  /// 获取我订阅的频道列表
  Future<List<ChannelModel>> getSubscribedChannels({
    String? cursor,
    int limit = 50,
  }) async {
    final result = await getSubscribedChannelsPage(
      cursor: cursor,
      limit: limit,
    );
    return result.list;
  }

  /// W07.b/c（C2 已订阅频道 cursor 协议）：签名游标分页。
  /// [token] 为 null/空 = 首页；非空 = 上一页响应的 next_cursor（签名
  /// 游标，绑定 uid/scope/list_kind/规范 q/排序版本/上界）。服务端对
  /// 绑定不符/篡改/过期一律 400 invalid_request——调用方**不得回落
  /// 第 1 页**（J27.c），按错误态处理即可。
  Future<ChannelPageResult<ChannelModel>> getSubscribedChannelsCursorPage({
    String? token,
    int limit = 50,
    String? q,
  }) async {
    final params = <String, dynamic>{'pagination': 'cursor', 'limit': limit};
    if (token != null && token.isNotEmpty) params['cursor'] = token;
    if (q != null && q.isNotEmpty) params['q'] = q;

    final resp = await get(
      '/api/v1/channels/subscribed',
      queryParameters: params,
      options: Options(
        responseDecoder: channelIdResponseDecoder(
          ChannelResponseShape.subscribed,
        ),
      ),
    );
    resp.throwIfFailed();

    if (resp.payload == null) {
      return const ChannelPageResult(
        list: [],
        nextCursor: null,
        hasMore: false,
      );
    }
    final channels = _parseChannelList(resp.payload);
    // 新 envelope 显式回传 has_more（服务端按 keyset 取 limit+1 判定），
    // 不再按「满一页」推导；终止页 next_cursor 为空串/缺省 → null。
    final hasMore = resp.payload['has_more'] == true;
    final dynamic next = resp.payload['next_cursor'];
    final nextCursor = (next == null || next.toString().isEmpty)
        ? null
        : next.toString();
    return ChannelPageResult(
      list: channels,
      nextCursor: nextCursor,
      hasMore: hasMore && nextCursor != null,
    );
  }

  /// 获取我订阅的频道列表（带分页信息）
  Future<ChannelPageResult<ChannelModel>> getSubscribedChannelsPage({
    String? cursor,
    int limit = 50,
  }) async {
    final params = <String, dynamic>{'limit': limit};
    if (cursor != null) params['cursor'] = cursor;

    final resp = await get(
      '/api/v1/channels/subscribed',
      queryParameters: params,
      options: Options(
        responseDecoder: channelIdResponseDecoder(
          ChannelResponseShape.subscribed,
        ),
      ),
    );

    // 三个调用点均已有 catch + error 态：channel_provider 的
    // loadSubscribedChannels / loadMoreSubscribedChannels（error: loadError），
    // channel_discover_page._loadSubscribedChannelIds（catch 后降级）。
    resp.throwIfFailed();

    if (resp.payload == null) {
      return const ChannelPageResult(
        list: [],
        nextCursor: null,
        hasMore: false,
      );
    }

    final channels = _parseChannelList(resp.payload);
    // 只认「下一页游标」字段，绝不回落到 `cursor` —— 那是**请求参数的回显**。
    // /channels/subscribed 目前把入参原样返回（channel_handler.erl:219
    // `#{list => .., cursor => Cursor, ..}`），首屏 Cursor=undefined 又被
    // jsone 编成字符串 "undefined"（jsone_encode 默认 undefined_as_null=false，
    // 且 ?IS_STR 含 is_atom），于是 hasMore 恒为真：列表底部转圈永不消失，
    // 滚动还会带 cursor=undefined 重复拉全量、把列表 append 成重复项。
    final dynamic next =
        resp.payload['next_cursor'] ??
        resp.payload['next'] ??
        resp.payload['nextCursor'];
    final nextCursor = normalizeCursor(next);
    // hasMore 判据与 MomentPageResult.fromPayload 对齐：本页满一页
    // （list.length >= limit）且游标非空。服务端对最后一页也照样回
    // next_cursor，只按游标非空推导会让「加载更多」在末页也一直显示。
    final hasMore = hasMoreByPage(
      listLength: channels.length,
      limit: limit,
      nextCursor: nextCursor,
    );

    return ChannelPageResult(
      list: channels,
      nextCursor: nextCursor,
      hasMore: hasMore,
    );
  }

  /// 归一化游标：空、以及 Erlang atom 被 jsone 序列化出来的哨兵字符串
  /// （`undefined` / `null`）一律视为「没有下一页」。
  ///
  /// 后端 `jsone:encode` 未开 `undefined_as_null`，任何 `undefined` 字段都会
  /// 变成字符串而非 JSON null —— 这不是本接口独有，故在此统一挡掉，避免同类
  /// 「永远还有下一页」的假象再次出现。
  static String? normalizeCursor(dynamic raw) {
    if (raw == null) return null;
    final value = raw.toString().trim();
    if (value.isEmpty || value == 'undefined' || value == 'null') return null;
    return value;
  }

  /// hasMore 判据：本页满一页（listLength >= limit）且游标非空。
  ///
  /// 与 `MomentPageResult.fromPayload` 同款修法 —— 服务端末页也照常回
  /// 游标，只按「游标非空」推导会让「加载更多」在末页也一直显示。
  static bool hasMoreByPage({
    required int listLength,
    required int limit,
    required String? nextCursor,
  }) {
    return limit > 0 && listLength >= limit && nextCursor != null;
  }

  /// 拉取频道未读汇总（服务端权威）
  ///
  /// 对应 `GET /api/v1/channels/unread/summary`。
  Future<Map<String, dynamic>> getUnreadSummary() async {
    final resp = await get(
      '/api/v1/channels/unread/summary',
      options: Options(
        responseDecoder: channelIdResponseDecoder(ChannelResponseShape.unread),
      ),
    );

    resp.throwIfFailed();
    if (resp.payload is! Map<String, dynamic>) {
      throw const FormatException('invalid unread summary');
    }
    final payload = Map<String, dynamic>.from(resp.payload as Map);
    final rawChannels = payload['channels'];
    if (rawChannels is! List) {
      throw const FormatException('invalid unread channels');
    }
    final channels = <Map<String, dynamic>>[];
    final seen = <String>{};
    for (final row in rawChannels) {
      if (row is! Map<String, dynamic>) {
        throw const FormatException('invalid unread channel');
      }
      final id = channelDecimalId(row['channel_id']);
      final count = int.tryParse('${row['unread_count']}');
      if (id == null || count == null || count < 0 || !seen.add(id)) {
        throw const FormatException('invalid unread channel');
      }
      channels.add({'channel_id': id, 'unread_count': count});
    }

    return <String, dynamic>{
      'total_unread': parseModelInt(payload['total_unread']),
      'unread_channels': parseModelInt(payload['unread_channels']),
      'channels': channels,
    };
  }

  /// 获取我管理的频道列表
  Future<List<ChannelModel>> getManagedChannels() async {
    final resp = await get(
      '/api/v1/channels/managed',
      options: Options(
        responseDecoder: channelIdResponseDecoder(
          ChannelResponseShape.subscribed,
        ),
      ),
    );

    if (!resp.ok || resp.payload == null) {
      return [];
    }

    return _parseChannelList(resp.payload);
  }

  /// 获取频道订阅者列表
  Future<List<Map<String, dynamic>>> getSubscribers({
    required String channelId,
    int? cursor,
    int limit = 50,
  }) async {
    final params = <String, dynamic>{'limit': limit};
    if (cursor != null) params['cursor'] = cursor;

    final resp = await get(
      '/api/v1/channel/$channelId/subscribers',
      queryParameters: params,
    );

    if (!resp.ok || resp.payload == null) {
      throw StateError('channel_subscribers_request_failed');
    }

    final list = IMBoyHttpResponse.payloadList(resp.payload);

    return list;
  }

  // ==================== 消息操作 ====================

  /// 发布消息
  Future<ChannelMessageModel?> publishMessage({
    required String channelId,
    required String content,
    required String msgType,
    Map<String, dynamic>? payload,
    String? requestId,
  }) async {
    final data = <String, dynamic>{'content': content, 'msg_type': msgType};

    if (payload != null) data['payload'] = payload;
    if (requestId != null && requestId.isNotEmpty) {
      data['request_id'] = requestId;
    }

    final resp = await post(
      '/api/v1/channel/$channelId/message',
      data: data,
      options: Options(
        responseDecoder: channelIdResponseDecoder(ChannelResponseShape.detail),
      ),
    );

    if (!resp.ok) {
      throw Exception(resp.msg);
    }
    if (resp.payload == null) {
      throw Exception('publish response payload is empty');
    }

    return ChannelMessageModel.fromJson(
      IMBoyHttpResponse.payloadAsMap(resp.payload),
    );
  }

  /// 获取频道消息列表
  /// 按 ID 读取单篇，服务端验证频道归属及内容访问权限。
  Future<ChannelMessageModel?> getMessage(
    String channelId,
    String messageId,
  ) async {
    final resp = await get(
      '/api/v1/channel/$channelId/message/$messageId',
      options: Options(
        responseDecoder: channelIdResponseDecoder(ChannelResponseShape.detail),
      ),
    );
    if (!resp.ok || resp.payload == null) return null;
    return ChannelMessageModel.fromJson(
      IMBoyHttpResponse.payloadAsMap(resp.payload),
    );
  }

  Future<List<ChannelMessageModel>> getMessages({
    required String channelId,
    int? cursor,
    int limit = 20,
  }) async {
    final params = <String, dynamic>{'limit': limit};
    if (cursor != null) params['cursor'] = cursor;

    final resp = await get(
      '/api/v1/channel/$channelId/messages',
      options: Options(
        responseDecoder: channelIdResponseDecoder(
          ChannelResponseShape.subscribed,
        ),
      ),
      queryParameters: params,
    );

    if (!resp.ok || resp.payload == null) {
      return [];
    }

    final list = IMBoyHttpResponse.payloadList(resp.payload);

    return list.map((json) => ChannelMessageModel.fromJson(json)).toList();
  }

  Future<ChannelPageResult<ChannelMessageModel>> getMessagesPage({
    required String channelId,
    String? cursor,
    int limit = 20,
  }) async {
    final params = <String, dynamic>{'limit': limit};
    if (cursor != null) params['cursor'] = cursor;
    final resp = await get(
      '/api/v1/channel/$channelId/messages',
      options: Options(
        responseDecoder: channelIdResponseDecoder(
          ChannelResponseShape.subscribed,
        ),
      ),
      queryParameters: params,
    );
    if (!resp.ok || resp.payload == null) {
      throw StateError('channel_messages_request_failed');
    }
    return messagesPageFromPayload(resp.payload, limit: limit);
  }

  static ChannelPageResult<ChannelMessageModel> messagesPageFromPayload(
    dynamic payload, {
    int limit = 20,
  }) {
    final list = IMBoyHttpResponse.payloadList(payload)
        .map((json) => ChannelMessageModel.fromJson(json))
        .toList();
    final map = IMBoyHttpResponse.payloadAsMap(payload);
    String? next;
    if (map.containsKey('next_cursor')) {
      final value = map['next_cursor'];
      if (value != null && (value is! String || value.isEmpty)) {
        throw const FormatException('invalid_channel_message_cursor');
      }
      next = value as String?; // Explicit null is authoritative end-of-list.
    } else if (list.isNotEmpty && list.length >= limit) {
      // Legacy server only: preserve the existing millisecond request contract.
      next = list.last.createdAt.millisecondsSinceEpoch.toString();
    }
    return ChannelPageResult(
      list: list,
      nextCursor: next,
      hasMore: next != null,
    );
  }

  /// 标记已读
  Future<bool> markAsRead(String channelId, String messageId) async {
    final resp = await post(
      '/api/v1/channel/$channelId/read',
      data: {'message_id': messageId},
    );
    return resp.ok;
  }

  /// W08（§6.8 C4/D3）：显式标记已查看到此更新边界。
  ///
  /// 仅 manifest `channel_contracts.view_watermark == 1`（整数 1）时由
  /// 调用方发起（未知能力不发送新边界）；boundary 为本次成功内容响应
  /// 持有的更新边界（不从后来未展示的新推送取最大值）。服务端 GREATEST
  /// 推进并夹到发布上界，晚到旧边界不倒退（J13.d）。
  /// 返回 (view_seq, unseen_count)；失败返回 null（调用方给重试，不洗成
  /// 已查看）。
  Future<({int viewSeq, int unseenCount})?> markViewed(
    String channelId,
    String boundary,
  ) async {
    final resp = await post(
      '/api/v1/channel/$channelId/viewed',
      data: {'boundary': boundary},
    );
    if (!resp.ok) return null;
    final payload = IMBoyHttpResponse.payloadAsMap(resp.payload);
    final viewSeq = int.tryParse('${payload['view_seq']}');
    final unseen = int.tryParse('${payload['unseen_count']}');
    if (viewSeq == null || unseen == null) return null;
    return (viewSeq: viewSeq, unseenCount: unseen);
  }

  // ==================== 搜索和发现 ====================

  /// 搜索频道
  Future<List<ChannelModel>> searchChannels(
    String keyword, {
    int limit = 20,
  }) async {
    final resp = await get(
      '/api/v1/channels/search',
      options: Options(
        responseDecoder: channelIdResponseDecoder(
          ChannelResponseShape.subscribed,
        ),
      ),
      queryParameters: {'keyword': keyword, 'limit': limit},
    );

    return _parseDiscoveryResponse(resp);
  }

  /// 发现频道（channel_discovery_handler 新契约：分类/排序/分页）
  Future<List<ChannelModel>> discoverChannels({
    int? categoryId,
    String sort = 'popular',
    int page = 1,
    int size = 20,
  }) async {
    final params = <String, dynamic>{'page': page, 'size': size, 'sort': sort};
    if (categoryId != null) params['category_id'] = categoryId;

    final resp = await get(
      '/api/v1/channels/discover',
      options: Options(
        responseDecoder: channelIdResponseDecoder(
          ChannelResponseShape.subscribed,
        ),
      ),
      queryParameters: params,
    );

    return _parseDiscoveryResponse(resp);
  }

  List<ChannelModel> _parseDiscoveryResponse(IMBoyHttpResponse resp) {
    resp.throwIfFailed();
    if (resp.degraded) {
      throw BadServiceException(message: t.common.errorServerDown, code: 503);
    }
    final payload = resp.payload;
    if (payload is! Map || payload['list'] is! List) {
      throw const FormatException('invalid channel discovery list');
    }
    return _parseChannelList(payload);
  }

  /// 频道分类列表 GET /api/v1/channels/categories
  Future<List<Map<String, dynamic>>> channelCategories() async {
    final resp = await get('/api/v1/channels/categories');
    resp.throwIfFailed();
    if (resp.degraded) {
      throw BadServiceException(message: t.common.errorServerDown, code: 503);
    }
    if (resp.payload == null) return [];
    return IMBoyHttpResponse.payloadList(resp.payload);
  }

  // ==================== 管理员操作 ====================

  /// 添加管理员
  Future<bool> addAdmin(String channelId, String userId, int role) async {
    final resp = await post(
      '/api/v1/channel/$channelId/admin',
      data: {'user_id': userId, 'role': role},
    );
    // 透出服务端中文错误消息（如权限不足/用户不存在），页面层不再重复兜底
    if (!resp.ok && resp.msg.isNotEmpty) {
      AppLoading.showBackendError(resp.msg);
    }
    return resp.ok;
  }

  /// 移除管理员
  Future<bool> removeAdmin(String channelId, String userId) async {
    final resp = await delete('/api/v1/channel/$channelId/admin/$userId');
    // 透出服务端中文错误消息，页面层不再重复兜底
    if (!resp.ok && resp.msg.isNotEmpty) {
      AppLoading.showBackendError(resp.msg);
    }
    return resp.ok;
  }

  /// 获取管理员列表
  Future<List<Map<String, dynamic>>> getAdmins(String channelId) async {
    final resp = await get('/api/v1/channel/$channelId/admins');

    if (!resp.ok || resp.payload == null) {
      return [];
    }

    final list = IMBoyHttpResponse.payloadList(resp.payload);

    return list;
  }

  /// 更新管理员角色
  Future<bool> updateAdminRole(
    String channelId,
    String userId,
    int role,
  ) async {
    final resp = await put(
      '/api/v1/channel/$channelId/admin/$userId/role',
      data: {'role': role},
    );
    // 透出服务端中文错误消息，页面层不再重复兜底
    if (!resp.ok && resp.msg.isNotEmpty) {
      AppLoading.showBackendError(resp.msg);
    }
    return resp.ok;
  }

  /// 移除订阅者
  Future<bool> removeSubscriber(String channelId, String userId) async {
    final resp = await delete('/api/v1/channel/$channelId/subscriber/$userId');
    // 透出服务端中文错误消息，页面层不再重复兜底
    if (!resp.ok && resp.msg.isNotEmpty) {
      AppLoading.showBackendError(resp.msg);
    }
    return resp.ok;
  }

  /// 设置消息置顶
  Future<bool> setMessagePinned(
    String channelId,
    String messageId,
    bool pinned,
  ) async {
    final resp = await post(
      '/api/v1/channel/$channelId/message/$messageId/pin',
      data: {'pinned': pinned},
    );
    return resp.ok;
  }

  /// 删除消息
  Future<bool> deleteMessage(String channelId, String messageId) async {
    final resp = await post(
      '/api/v1/channel/$channelId/message/$messageId/delete',
      data: <String, dynamic>{},
    );
    return resp.ok;
  }

  // ==================== 同步操作 ====================

  /// 同步频道数据（增量同步）
  Future<Map<String, dynamic>?> sync({int? lastSyncTime}) async {
    final params = <String, dynamic>{};
    if (lastSyncTime != null) params['since'] = lastSyncTime;

    final resp = await get('/api/v1/channels/sync', queryParameters: params);

    if (!resp.ok || resp.payload == null) {
      return null;
    }

    return resp.payload is Map<String, dynamic>
        ? resp.payload as Map<String, dynamic>
        : null;
  }

  // ==================== 统计相关 API ====================

  /// 获取频道统计数据
  Future<ChannelStatsModel?> getChannelStats(String channelId) async {
    final resp = await get('/api/v1/channel/$channelId/stats');

    if (!resp.ok || resp.payload == null) {
      return null;
    }

    return ChannelStatsModel.fromJson(
      IMBoyHttpResponse.payloadAsMap(resp.payload),
    );
  }

  /// 获取频道每日统计数据
  Future<List<ChannelDailyStatsModel>> getDailyStats({
    required String channelId,
    int days = 7,
  }) async {
    final resp = await get(
      '/api/v1/channel/$channelId/stats/daily',
      queryParameters: {'days': days},
    );

    if (!resp.ok || resp.payload == null) {
      return [];
    }

    final list = IMBoyHttpResponse.payloadList(resp.payload);

    return list.map((json) => ChannelDailyStatsModel.fromJson(json)).toList();
  }

  /// 记录消息阅读
  Future<bool> recordMessageView({
    required String channelId,
    required String messageId,
  }) async {
    final resp = await post(
      '/api/v1/channel/$channelId/message/$messageId/view',
      data: <String, dynamic>{},
    );
    return resp.ok;
  }

  // ==================== 邀请相关（私有频道） ====================

  /// 创建频道邀请
  Future<Map<String, dynamic>?> createInvitation({
    required String channelId,
    required String inviteeUid,
  }) async {
    final resp = await post(
      '/api/v1/channel/$channelId/invitation',
      data: {'invitee_uid': inviteeUid},
    );
    if (!resp.ok || resp.payload == null) {
      // 透出服务端中文错误消息（如已邀请/权限不足），页面层不再重复兜底
      if (!resp.ok && resp.msg.isNotEmpty) {
        AppLoading.showBackendError(resp.msg);
      }
      return null;
    }
    return IMBoyHttpResponse.payloadAsMap(resp.payload);
  }

  /// 接受频道邀请
  Future<bool> acceptInvitation({required String invitationId}) async {
    final resp = await post(
      '/api/v1/channel/invitation/accept',
      data: {'invitation_id': invitationId},
    );
    return resp.ok;
  }

  /// 拒绝频道邀请
  Future<bool> rejectInvitation({required String invitationId}) async {
    final resp = await post(
      '/api/v1/channel/invitation/reject',
      data: {'invitation_id': invitationId},
    );
    return resp.ok;
  }

  /// 获取我收到的邀请列表
  Future<List<Map<String, dynamic>>> getMyInvitations() async {
    final resp = await get('/api/v1/channel/invitations/my');
    // 调用点 channel_invitation_page 有 _error + 重试 UI
    resp.throwIfFailed();

    if (resp.payload == null) return [];
    return IMBoyHttpResponse.payloadList(resp.payload);
  }

  /// 获取我发出的邀请列表
  Future<List<Map<String, dynamic>>> getSentInvitations() async {
    final resp = await get('/api/v1/channel/invitations/sent');
    // 调用点 channel_invitation_page(_error) 与 channel_subscriber_page(catch 降级)
    resp.throwIfFailed();

    if (resp.payload == null) return [];
    return IMBoyHttpResponse.payloadList(resp.payload);
  }

  // ==================== 订单相关（付费频道） ====================

  /// 创建频道订单
  Future<ChannelOrderModel?> createOrder({required String channelId}) async {
    final resp = await post(
      '/api/v1/channel/$channelId/order',
      data: <String, dynamic>{},
    );

    if (!resp.ok || resp.payload == null) {
      return null;
    }

    return ChannelOrderModel.fromJson(
      Map<String, dynamic>.from(IMBoyHttpResponse.payloadAsMap(resp.payload)),
    );
  }

  /// 支付订单（模拟支付）
  Future<bool> payOrder({required String orderNo}) async {
    final resp = await post(
      '/api/v1/channel/order/pay',
      data: {'order_no': orderNo},
    );
    return resp.ok;
  }

  /// 取消待支付订单；已支付订单必须改走退款。
  Future<bool> cancelOrder({required String orderNo}) async {
    final resp = await post(
      '/api/v1/channel/order/cancel',
      data: {'order_no': orderNo},
    );
    return resp.ok;
  }

  /// 获取我的订单列表
  Future<List<ChannelOrderModel>> getMyOrders() async {
    final resp = await get('/api/v1/channel/orders/my');

    // 付费场景不得伪装成"暂无订单"；调用点 channel_paywall_view._showMyOrdersSheet 已补 catch

    resp.throwIfFailed();

    if (resp.payload == null) {
      return [];
    }

    final list = IMBoyHttpResponse.payloadList(resp.payload);
    return list.map((json) => ChannelOrderModel.fromJson(json)).toList();
  }

  /// 获取订单详情
  Future<ChannelOrderModel?> getOrder({required String orderNo}) async {
    final resp = await get('/api/v1/channel/order/$orderNo');

    if (!resp.ok || resp.payload == null) {
      return null;
    }

    return ChannelOrderModel.fromJson(
      Map<String, dynamic>.from(IMBoyHttpResponse.payloadAsMap(resp.payload)),
    );
  }
}
