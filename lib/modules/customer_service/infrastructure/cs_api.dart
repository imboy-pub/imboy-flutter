/// 客服（坐席侧）API 客户端（amendment §2.4 / plan §5.2 + T-2 裁定）
///
/// 契约（api-surface-freeze API-SURFACE-FREEZE-V1，权威）：坐席端点全部
/// **org 作用域**——路径显式携带 organization_id，服务端逐字校验
/// path org == session.org == 坐席 active member org（客户端申报值只作
/// 逐字比对，不是授权事实）：
/// - `GET /api/v1/cs/me/seat-contexts`（唯一主体作用域端点，无 org 键）；
/// - `GET /api/v1/cs/organizations/:org_id/sessions/queue`（queued 视图）；
/// - `GET /api/v1/cs/organizations/:org_id/seats/sessions?status=active|closed`
///   （active/closed 视图；status 必填且仅接受这两值）；
/// - `GET /api/v1/cs/organizations/:org_id/sessions/:id`（会话详情）；
/// - `GET /api/v1/cs/organizations/:org_id/transfer-targets`（同 Org 坐席
///   最小投影；无 owner/admin 权限要求）；
/// - `POST .../sessions/:id/claim|transfer|close`（CAS 动作，org 在路径）。
///
/// 列表统一键集分页（`after_id`/`limit`）+ 服务端计数（`total` /
/// `total_by_status`，缺省 null——客户端禁止本地推断计数）。
///
/// 错误映射：401 未授权 / 403 被拒绝（含被 suspend 后的 claim 等写操作）
/// / 409 冲突或 offboarding_required；镜像 [EnterpriseApiException] 判定属性。
library;

import 'dart:typed_data';

import '../domain/cs_session_detail.dart';
import 'cs_asset_put_transport.dart';
import 'cs_asset_content.dart';
import 'cs_wal_history.dart';
export 'cs_asset_content.dart';
import 'cs_asset_upload_operation.dart';
export 'cs_asset_upload_operation.dart';
export '../domain/cs_session_detail.dart';

import 'package:dio/dio.dart';

import 'package:imboy/component/http/http_client.dart';
import 'package:imboy/component/http/http_response.dart';
import 'package:imboy/component/http/http_transformer.dart';
import 'package:imboy/modules/customer_service/domain/cs_seat_gate.dart';
import 'package:imboy/modules/customer_service/infrastructure/cs_seat_events_stream.dart';
import 'package:imboy/modules/enterprise/domain/enterprise_models.dart';
import 'package:imboy/modules/enterprise/infrastructure/enterprise_api.dart';
import 'package:imboy/service/asset_url_resolver.dart'
    show S3DirectHttp, S3DirectHttpException;
import 'package:imboy/store/model/model_parse_utils.dart';

part 'cs_api_models.dart';

/// SSE 响应透传 transformer：长连接事件流不是 JSON envelope，payload
/// 原样交付 ResponseBody（鉴权/签名/重试等仍走 HttpClient 统一链路；
/// CSM-03：本模块不 import 个人域 store/repo）。
class _StreamPassthroughTransformer extends HttpTransformer {
  @override
  IMBoyHttpResponse parse(Response<dynamic> response, String uri) {
    return IMBoyHttpResponse.success(response.data);
  }
}

final _streamPassthroughTransformer = _StreamPassthroughTransformer();

/// queue 键集分页默认每页条数（与服务端 page_view limit 语义一致）。
const int kCsQueuePageSize = 20;

/// 客服（坐席侧）API 客户端。
class CsApi extends HttpClient {
  CsApi({
    CsAssetPutTransport Function()? putTransportFactory,
    EnterpriseApi Function()? assetApiFactory,
  }) : _putTransportFactory = putTransportFactory ?? CsAssetPutTransport.new,
       _assetApiFactory = assetApiFactory ?? EnterpriseApi.new;
  final CsAssetPutTransport Function() _putTransportFactory;
  final EnterpriseApi Function() _assetApiFactory;

  /// 坐席上下文清单（主体作用域，无 org 键；api-surface-freeze 坐席面入口）：
  /// GET /api/v1/cs/me/seat-contexts。一次返回当前用户全部 active member
  /// Org 的坐席事实（workspace / active customer_service identity /
  /// seat enabled / capabilities）。入口与组织选择器以此为准，客户端
  /// 不手填 TSID、不猜测 Org。
  Future<CsSeatContexts> seatContexts() async {
    final resp = await get('/api/v1/cs/me/seat-contexts');
    _ensureOk(resp);
    return CsSeatContexts.fromJson(resp.payload);
  }

  /// 坐席排队会话列表（queued 视图；T-2 后 org 显式在路径）：
  /// GET /api/v1/cs/organizations/:org_id/sessions/queue，
  /// query 仅携带非空 `after_id`/`limit`（A0 冻结分页键名）。返回
  /// [CsQueuePage]（列表 + 游标 + 服务端计数元数据）。
  Future<CsQueuePage> queuePage(
    String orgId, {
    String? afterId,
    int? limit,
  }) async {
    final query = <String, dynamic>{
      if (afterId != null && afterId.isNotEmpty) 'after_id': afterId,
      if (limit != null && limit > 0) 'limit': limit,
    };
    final resp = await get(
      '/api/v1/cs/organizations/$orgId/sessions/queue',
      queryParameters: query,
    );
    _ensureOk(resp);
    return CsQueuePage.fromJson(resp.payload);
  }

  /// 坐席 active/closed 两视图（CSB-02R）：GET
  /// /api/v1/cs/organizations/:org_id/seats/sessions。
  ///
  /// `status` 必填且仅接受 `active`/`closed`（queued 视图冻结在
  /// sessions/queue，服务端显式拒绝其他值）；分页与计数口径同
  /// [queuePage]。返回与队列同形的 [CsQueuePage]。
  Future<CsQueuePage> seatSessionsPage(
    String orgId, {
    required String status,
    String? afterId,
    int? limit,
  }) async {
    final query = <String, dynamic>{
      'status': status,
      if (afterId != null && afterId.isNotEmpty) 'after_id': afterId,
      if (limit != null && limit > 0) 'limit': limit,
    };
    final resp = await get(
      '/api/v1/cs/organizations/$orgId/seats/sessions',
      queryParameters: query,
    );
    _ensureOk(resp);
    return CsQueuePage.fromJson(resp.payload);
  }

  /// claim：坐席接单（CAS，§12.5.1；T-2 后 org 显式在路径）。
  ///
  /// `expectedVersion` 为接单前从 queue 详情读到的会话 [CsQueueItem.version]；
  /// 服务端 A0 冻结参数表要求必填。并发竞争（他坐席先接 / 状态已推进）返回
  /// 409（[CsApiException.isConflict]），调用方必须刷新真实状态后提示，
  /// 不得做乐观伪成功。
  ///
  /// 契约对齐（PR-W2-C01 / V1.2 D5a）：`cs_tenant_handler` 的 workspace 门
  /// 对 claim（无 optional 声明）要求正文必带 `workspace_id`——旧仅
  /// `{expected_version}` 形状必 422。[workspaceId] 非空时按冻结契约携带；
  /// 空时透传发出（对齐 [conversationMessages] 先例：缺失由服务端 422
  /// fail-closed 裁决，调用方降级路径已就绪），接线归调用方。
  Future<CsClaimResult> claim(
    String orgId,
    String sessionId, {
    required int expectedVersion,
    String workspaceId = '',
  }) async {
    final resp = await post(
      '/api/v1/cs/organizations/$orgId/sessions/$sessionId/claim',
      data: {
        if (workspaceId.isNotEmpty) 'workspace_id': workspaceId,
        'expected_version': expectedVersion,
      },
    );
    _ensureOk(resp);
    return CsClaimResult.fromJson(sessionId, resp.payload);
  }

  /// transfer：转接给目标业务身份（CAS，§12.5.1 CSM-02）。
  ///
  /// A0 冻结参数表（cs_actions:session_transfer）：`to_identity_id`（tsid）
  /// 与 `expected_version`（int）均必填；正文另受面级 workspace 门
  /// （PR-W2-C01：与 claim 同门对齐，缺 `workspace_id` 即 422）。
  /// 并发/状态竞争 409（[CsApiException.isConflict]），
  /// 调用方刷新真实状态后提示，不做乐观伪成功。
  Future<void> transfer(
    String orgId,
    String sessionId, {
    required String toIdentityId,
    required int expectedVersion,
    String workspaceId = '',
  }) async {
    final resp = await post(
      '/api/v1/cs/organizations/$orgId/sessions/$sessionId/transfer',
      data: {
        if (workspaceId.isNotEmpty) 'workspace_id': workspaceId,
        'to_identity_id': toIdentityId,
        'expected_version': expectedVersion,
      },
    );
    _ensureOk(resp);
  }

  /// close：结束会话（CAS + 可选 reason，§12.5.1 CSM-02）。
  ///
  /// A0 冻结参数表（cs_actions:session_close）：`expected_version` 必填、
  /// `reason` 可选（审计文本，调用方先经 [csSanitizeCloseReason] 白名单清洗）；
  /// 正文另受面级 workspace 门（PR-W2-C01：与 claim 同门对齐）。
  Future<void> close(
    String orgId,
    String sessionId, {
    required int expectedVersion,
    String? reason,
    String workspaceId = '',
  }) async {
    final resp = await post(
      '/api/v1/cs/organizations/$orgId/sessions/$sessionId/close',
      data: {
        if (workspaceId.isNotEmpty) 'workspace_id': workspaceId,
        'expected_version': expectedVersion,
        if (reason != null && reason.isNotEmpty) 'reason': reason,
      },
    );
    _ensureOk(resp);
  }

  /// 坐席会话详情（CSB-03）：GET /api/v1/cs/organizations/:org_id/sessions/:id。
  ///
  /// 用途：打开会话页的**权威** identity/conversation 事实源（路由 query
  /// 只是展示种子，不作授权事实）、claim/transfer/close 冲突后刷新真实
  /// 状态、close 后回显 rating 状态（坐席端只展示评分状态，不代访客评分）。
  ///
  /// 契约（真机 A02 实证 2026-09-30）：session_detail 动作表无
  /// `workspace => optional` 声明，CSB-02R workspace 门 required——缺
  /// `workspace_id` 必 422（转接 CAS 拿不到 version 的根因）。空时透传，
  /// 接线归调用方（与 claim/close 同口径）。
  Future<CsSessionDetail> sessionDetail(
    String orgId,
    String sessionId, {
    String workspaceId = '',
  }) async {
    final resp = await get(
      '/api/v1/cs/organizations/$orgId/sessions/$sessionId',
      queryParameters: <String, dynamic>{
        if (workspaceId.isNotEmpty) 'workspace_id': workspaceId,
      },
    );
    _ensureOk(resp);
    return CsSessionDetail.fromJson(resp.payload);
  }

  /// 转接目标最小投影（BE-S01a）：GET
  /// /api/v1/cs/organizations/:org_id/transfer-targets。
  ///
  /// 同 Org 其他可用坐席（identity id / 显示名 / available），服务端已排除
  /// 调用者本人；无 owner/admin 权限要求——**不复用**治理 identity 列表。
  Future<CsTransferTargetPage> transferTargets(
    String orgId, {
    String? afterId,
    int? limit,
  }) async {
    final query = <String, dynamic>{
      if (afterId != null && afterId.isNotEmpty) 'after_id': afterId,
      if (limit != null && limit > 0) 'limit': limit,
    };
    final resp = await get(
      '/api/v1/cs/organizations/$orgId/transfer-targets',
      queryParameters: query,
    );
    _ensureOk(resp);
    return CsTransferTargetPage.fromJson(resp.payload);
  }

  /// 坐席侧企业消息历史（A0 冻结读路径）：GET
  /// `/api/v1/enterprise/conversations/:conversationId/messages`。
  ///
  /// 冻结 query 契约（cs_tenant 面 org_source=param + workspace 门必填）：
  /// `organization_id` 必填（申报值，服务端用凭证/事实证明）、`workspace_id`
  /// 必填（缺一即 422）；`after_id`/`limit` 非空才携带（EB 真源键集分页；
  /// 游标缺省语义 = 全量首拉）。
  ///
  /// payload 形状：EB `list_messages` 返回裸消息数组（宽容兼容
  /// `{messages: [...]}` / `{list: [...]}` 包裹）。逐行解析为
  /// [CsConversationMessage]（真源消息 + `assets` 五键投影）。
  Future<List<CsConversationMessage>> conversationMessages(
    String conversationId, {
    required String orgId,
    String workspaceId = '',
    String afterId = '',
    int limit = 0,
  }) async {
    final resp = await get(
      '/api/v1/enterprise/conversations/$conversationId/messages',
      queryParameters: {
        'organization_id': orgId,
        if (workspaceId.isNotEmpty) 'workspace_id': workspaceId,
        if (afterId.isNotEmpty) 'after_id': afterId,
        if (limit > 0) 'limit': limit,
      },
    );
    _ensureOk(resp);
    final payload = resp.payload;
    List<dynamic> raw;
    if (payload is List) {
      raw = payload;
    } else if (payload is Map) {
      raw =
          (payload['messages'] ?? payload['list'] ?? const <dynamic>[])
              as List<dynamic>;
    } else {
      raw = const <dynamic>[];
    }
    return raw
        .whereType<Map<dynamic, dynamic>>()
        .map(
          (m) => CsConversationMessage.fromJson(Map<String, dynamic>.from(m)),
        )
        .toList(growable: false);
  }

  Future<CsHistoryMode> discoverConversationHistory(
    String orgId,
    String workspaceId,
    String conversationId,
  ) async {
    final resp = await get(
      '/api/v1/enterprise/organizations/$orgId/conversations/$conversationId/messages',
      queryParameters: {
        'workspace_id': workspaceId,
        'history_mode': 'discover',
      },
    );
    _ensureOk(resp);
    final payload = resp.payload;
    if (payload is Map) {
      if (payload['history_mode'] == 'wal' &&
          payload['cursor'] == 'after_seq') {
        return CsHistoryMode.wal;
      }
      if (payload['history_mode'] == 'canonical' &&
          payload['cursor'] == 'after_id') {
        return CsHistoryMode.canonical;
      }
    }
    throw const CsApiException(0, 'history-mode-unconfirmed');
  }

  Future<CsWalPage> conversationWalPage(
    String orgId,
    String workspaceId,
    String conversationId, {
    required int after,
    int? through,
  }) async {
    final resp = await get(
      '/api/v1/enterprise/organizations/$orgId/conversations/$conversationId/messages',
      queryParameters: {
        'workspace_id': workspaceId,
        'after_seq': after.toString(),
        'limit': csWalHistoryPageLimit,
        if (through != null) 'through_seq': through.toString(),
      },
    );
    _ensureOk(resp);
    return parseCsWalPage(
      resp.payload,
      org: orgId,
      workspace: workspaceId,
      conversation: conversationId,
      after: after,
      through: through,
    );
  }

  Future<void> ackWalDelivery(
    String orgId,
    String workspaceId,
    String conversationId, {
    required String identityId,
    required CsWalAckTarget target,
  }) async {
    final messageId = target.messageId;
    final resp = await post(
      '/api/v1/enterprise/organizations/$orgId/conversations/$conversationId/messages/$messageId/ack',
      data: {
        'workspace_id': workspaceId,
        'recipient_ref': 'identity:$identityId',
        'target_event_id': target.eventId,
        'target_partition_seq': target.sequence.toString(),
      },
    );
    _ensureOk(resp);
    final payload = resp.payload;
    if (payload is! Map ||
        payload['accepted'] != true ||
        payload['delivery_only'] != true ||
        payload['ack_event_id'] is! String ||
        !RegExp(r'^cs-device-ack:[0-9a-fA-F]{64}$')
            .hasMatch(payload['ack_event_id'] as String) ||
        csWalSequence(payload['ack_partition_seq']) == 0) {
      throw const CsApiException(0, 'wal-ack-unconfirmed');
    }
  }

  /// 坐席出站消息（复用 EB 写真源端点，F-SEC-02：conversation.write）：
  /// POST `/api/v1/enterprise/organizations/{orgId}/conversations/{conversationId}/messages`。
  ///
  /// A0/EB 冻结提交面：`client_msg_id`（幂等键，重试必须复用同一 id）、
  /// `sender_type`（坐席恒 business_identity）、`body`、`identity_id`
  /// （经办业务身份）。禁止走个人 C2C/attachment 通道。
  ///
  /// APP-M02-A03（§3.7）：`assetIds` 非空时提交 `asset_ids`——confirmed
  /// asset 与消息**原子绑定**（服务端单事务锁定 active+unbound asset；
  /// 同 client_msg_id + asset_ids 重试返回同一 message，其他重放 409）。
  /// 回显按 CS-BE-01 同形状携带 `assets` 投影（解析见
  /// [CsConversationMessage]）。
  ///
  /// 契约（PR-W2-C01 同门对齐 / 真机 A02 实证 2026-09-30）：EB-03-A01
  /// 显式 workspace 归属必填——旧形状缺 `workspace_id` 必 422
  /// missing_workspace_id（真机发送恒失败的根因）。[workspaceId] 非空时
  /// 携带；空时透传发出（服务端 422 fail-closed 裁决），接线归调用方
  /// （[cs_session_flow] send 已 fail-closed + resolveWorkspaceId）。
  Future<CsConversationMessage> sendConversationMessage(
    String orgId,
    String conversationId, {
    required String body,
    required String clientMsgId,
    required String identityId,
    List<String> assetIds = const <String>[],
    String workspaceId = '',
  }) async {
    final resp = await post(
      '/api/v1/enterprise/organizations/$orgId/conversations/$conversationId/messages',
      data: {
        if (workspaceId.isNotEmpty) 'workspace_id': workspaceId,
        'client_msg_id': clientMsgId,
        'sender_type': EnterpriseSenderType.businessIdentity.wireName,
        'body': body,
        'identity_id': identityId,
        if (assetIds.isNotEmpty) 'asset_ids': assetIds,
      },
    );
    _ensureOk(resp);
    final map = IMBoyHttpResponse.payloadAsMap(resp.payload);
    final message = map['message'];
    return CsConversationMessage.fromJson(
      message is Map ? Map<String, dynamic>.from(message) : map,
    );
  }

  /// delivery ACK（幂等，delivery-only；EB 合同 `recipient_ref` 必填）。
  ///
  /// 成功与否都不触发本地删除/隐藏语义——本地只置投递标记。
  ///
  /// 契约（PR-W2-C01 / V1.2 D3d 同门）：本方法打 enterprise 面 ack 动作，
  /// 正文另受面级 workspace 门（`workspace_id` 必带，缺即 422）。
  /// [workspaceId] 非空时携带；空时透传发出（[conversationMessages] 先例：
  /// 缺失由服务端 422 fail-closed 裁决），接线归调用方。
  Future<void> ackDelivery(
    String orgId,
    String conversationId,
    String messageId, {
    required String recipientRef,
    String deviceId = '',
    String workspaceId = '',
  }) async {
    final resp = await post(
      '/api/v1/enterprise/organizations/$orgId/conversations/$conversationId/messages/$messageId/ack',
      data: {
        if (workspaceId.isNotEmpty) 'workspace_id': workspaceId,
        'recipient_ref': recipientRef,
        if (deviceId.isNotEmpty) 'device_id': deviceId,
      },
    );
    _ensureOk(resp);
  }

  /// Business authentication is used for register, status, renew and confirm.
  /// The storage PUT uses only the headers in the authenticated S3 grant.
  Future<EnterpriseAsset> uploadEnterpriseAsset(
    String orgId, {
    required String workspaceId,
    required String conversationId,
    required String mime,
    required Uint8List bytes,
    String fileName = '',
    CsAssetUploadOperation? operation,
  }) async {
    final ownedApi = _assetApiFactory();
    try {
      return await (operation ?? CsAssetUploadOperation()).upload(
        api: ownedApi,
        transportFactory: _putTransportFactory,
        org: orgId,
        workspace: workspaceId,
        conversation: conversationId,
        mime: mime,
        bytes: bytes,
        fileName: fileName,
      );
    } on CsAssetOperationException catch (e) {
      if (operation != null) rethrow;
      throw CsApiException(e.status ?? 0, 'asset ${e.failure.name}');
    } finally {
      ownedApi.dio.close(force: true);
    }
  }

  /// Read an authorized asset via the negotiated direct-download grant.
  /// The authenticated request never follows redirects. A credential-free HTTP
  /// client reads the object, and the returned bytes must match its grant.
  Future<Uint8List> fetchAssetBytes(
    String orgId,
    String assetId, {
    String workspaceId = '',
  }) async =>
      (await fetchAssetContent(orgId, assetId, workspaceId: workspaceId)).bytes;

  Future<CsVerifiedAssetContent> fetchAssetContent(
    String orgId,
    String assetId, {
    required String workspaceId,
  }) async {
    if (workspaceId.isEmpty) {
      throw const EnterpriseApiException(422, 'missing_workspace_id');
    }
    if (!CsVerifiedAssetContent.isAssetId(orgId) ||
        !CsVerifiedAssetContent.isAssetId(assetId) ||
        !CsVerifiedAssetContent.isAssetId(workspaceId)) {
      throw const EnterpriseApiException(0, 'asset content ID refused');
    }
    for (var attempt = 0; attempt < 2; attempt++) {
      final grant = await _issueAssetDirectGrant(orgId, assetId, workspaceId);
      final List<int> bytes;
      try {
        bytes = await S3DirectHttp.getBytes(
          grant.url,
          maxBytes: 25 * 1024 * 1024,
        );
      } on S3DirectHttpException catch (e) {
        // 可恢复的签名失效 4xx（含 Garage 400）→ 重新 mint 一次并重验 ACL；
        // 404 对象不存在不重签；撤权仍拒/其他状态按企业错误合同抛出。
        if (attempt == 1 || !e.isUrlInvalid) {
          throw _assetDownloadException(e.statusCode);
        }
        continue;
      } on Exception {
        // Transport errors can carry request details with the signed URL.
        throw const EnterpriseApiException(502, 'asset content unavailable');
      }
      if (bytes.length != grant.size) {
        throw const EnterpriseApiException(
          0,
          'asset content integrity refused',
        );
      }
      try {
        return CsVerifiedAssetContent.fromVerifiedBytes(
          assetId: assetId,
          objectHash: grant.sha256,
          mime: grant.mime,
          bytes: bytes,
        );
      } on FormatException {
        throw const EnterpriseApiException(
          0,
          'asset content integrity refused',
        );
      }
    }
    throw const EnterpriseApiException(502, 'asset content unavailable');
  }

  /// Opt in to JSON on the authorized content endpoint. Legacy clients retain
  /// the existing redirect response.
  Future<_CsAssetDirectGrant> _issueAssetDirectGrant(
    String orgId,
    String assetId,
    String workspaceId,
  ) async {
    final resp = await get(
      EnterpriseApi().assetContentPath(orgId, assetId),
      queryParameters: {'workspace_id': workspaceId, 'delivery': 'direct'},
      options: Options(followRedirects: false, maxRedirects: 0),
    );
    if (!resp.ok) throw _assetDownloadException(resp.code);
    final payload = resp.payload;
    if (payload is! Map<String, dynamic>) {
      throw const EnterpriseApiException(502, 'asset content unavailable');
    }
    final url = payload['url'];
    final expiresAt = payload['expires_at'];
    final hash = payload['sha256'];
    final size = payload['size'];
    final mime = payload['content_type'];
    if (payload['asset_id']?.toString() != assetId ||
        payload['method'] != 'GET' ||
        expiresAt is! int ||
        expiresAt <= 0 ||
        url is! String ||
        url.isEmpty ||
        hash is! String ||
        size is! int ||
        size <= 0 ||
        size > 25 * 1024 * 1024 ||
        !RegExp(r'^[0-9a-f]{64}$').hasMatch(hash)) {
      throw const EnterpriseApiException(502, 'asset content unavailable');
    }
    try {
      S3DirectHttp.requirePresignedUri(url);
    } on FormatException {
      throw const EnterpriseApiException(502, 'asset content unavailable');
    }
    return _CsAssetDirectGrant(
      url: url,
      sha256: hash,
      size: size,
      mime: mime is String && mime.isNotEmpty
          ? mime
          : 'application/octet-stream',
    );
  }

  EnterpriseApiException _assetDownloadException(int statusCode) {
    // 任意 4xx（含 Garage 过期 400 "Date is too old"）→ 资产拒达语义；
    // 其余按状态透传（0=网络层 → 502）。
    if (statusCode >= 400 && statusCode < 500) {
      return EnterpriseApiException(statusCode, 'asset content rejected');
    }
    return EnterpriseApiException(
      statusCode == 0 ? 502 : statusCode,
      'asset content unavailable',
    );
  }

  /// 打开坐席事件 SSE 流（底层；由 [CsSeatEventsStream] 驱动重连/游标/
  /// 解析，本方法只负责一次建流）。
  ///
  /// 契约（SSE-EVENT-CONTRACT-V1）：
  /// GET `/api/v1/cs/organizations/:org_id/seats/me/events?workspace_id=...`，
  /// `Last-Event-ID` 头存在时优先于 after_id 查询参数（首连无游标时才带
  /// after_id）。响应 `Content-Type: text/event-stream`；长连接放宽接收
  /// 超时（心跳保活；死连接由超时/对端关闭暴露后走重连退避）。
  /// 非法/跨租户游标返回 400/403 → 抛 [CsSseOpenException]，不静默回退。
  ///
  /// 鉴权/签名/令牌刷新全部走 [HttpClient] 统一链路（透传 transformer
  /// 只免掉 JSON envelope 解析）；测试经 `HttpClient.adapterForTest`
  /// 拦截，不打真网。
  Future<Stream<List<int>>> openSeatEventsStream(
    String orgId,
    String workspaceId, {
    String lastEventId = '',
    String afterId = '',
    CancelToken? cancelToken,
  }) async {
    final resp = await get(
      '/api/v1/cs/organizations/$orgId/seats/me/events',
      queryParameters: {
        'workspace_id': workspaceId,
        if (lastEventId.isEmpty && afterId.isNotEmpty) 'after_id': afterId,
      },
      options: Options(
        responseType: ResponseType.stream,
        receiveTimeout: const Duration(minutes: 5),
        sendTimeout: const Duration(minutes: 1),
        headers: {
          'accept': 'text/event-stream',
          'cache-control': 'no-store',
          if (lastEventId.isNotEmpty) 'Last-Event-ID': lastEventId,
        },
      ),
      httpTransformer: _streamPassthroughTransformer,
      cancelToken: cancelToken,
    );
    if (!resp.ok) {
      throw CsSseOpenException(resp.code, '');
    }
    final body = resp.payload;
    if (body is! ResponseBody) {
      throw CsSseOpenException(resp.code, 'unexpected-payload');
    }
    return body.stream;
  }

  // ---- CS-APP-02（CS-DEC-02/CS-RUNTIME-04）：presence 与已读游标 ----
  // 与 Web 端（CS-WEB-05）共用 wire 语义：heartbeat POST（at 服务端派生
  // 时钟，客户端不可报时）、presence PUT/GET（manual_status away|缺省）、
  // read-cursor GET/POST（服务端单调 upsert，重复/乱序旧值零副作用）。

  /// POST /api/v1/cs/organizations/:org_id/seats/me/heartbeat。
  /// 返回派生运行态（online/away/busy/offline）。调用时机由
  /// [CsPresenceController] 按前台/后台门控——后台不发，不谎报 online。
  ///
  /// 契约（PR-W2-C01 同门对齐 / 真机 A02 实证 2026-09-30）：动作表
  /// `seat_presence_heartbeat` 未声明 `workspace => optional`，workspace 门
  /// required——旧空体形状必 422 missing_workspace_id（坐席恒「状态不可用」
  /// 的根因）。[workspaceId] 非空时携带；空时透传发出，接线归调用方
  /// （控制器对空 workspaceId 诚实不发）。
  Future<CsPresence> seatHeartbeat(
    String orgId, {
    String workspaceId = '',
  }) async {
    final resp = await post(
      '/api/v1/cs/organizations/$orgId/seats/me/heartbeat',
      data: <String, dynamic>{
        if (workspaceId.isNotEmpty) 'workspace_id': workspaceId,
      },
    );
    _ensureOk(resp);
    return CsPresence.fromJson(_presencePayload(resp));
  }

  /// GET /api/v1/cs/organizations/:org_id/seats/me/presence（只读视图，
  /// 降级展示用；不发心跳）。`workspaceId` 同 heartbeat（workspace 门必填）。
  Future<CsPresence> seatPresence(
    String orgId, {
    String workspaceId = '',
  }) async {
    final resp = await get(
      '/api/v1/cs/organizations/$orgId/seats/me/presence',
      queryParameters: <String, dynamic>{
        if (workspaceId.isNotEmpty) 'workspace_id': workspaceId,
      },
    );
    _ensureOk(resp);
    return CsPresence.fromJson(_presencePayload(resp));
  }

  /// PUT seats/me/presence：manualStatus='away' 设手动离开；null=清除
  /// （回到心跳/负载自动派生）。`workspaceId` 同 heartbeat（workspace 门必填）。
  Future<CsPresence> setSeatPresence(
    String orgId,
    String? manualStatus, {
    String workspaceId = '',
  }) async {
    final resp = await put(
      '/api/v1/cs/organizations/$orgId/seats/me/presence',
      data: <String, dynamic>{
        if (workspaceId.isNotEmpty) 'workspace_id': workspaceId,
        'manual_status': ?manualStatus,
      },
    );
    _ensureOk(resp);
    return CsPresence.fromJson(_presencePayload(resp));
  }

  /// GET sessions/:id/read-cursor：游标 + 未读数（未读 badge 数据源）。
  Future<CsReadState> seatReadState(
    String orgId,
    String sessionId, {
    required String workspaceId,
  }) async {
    final resp = await get(
      '/api/v1/cs/organizations/$orgId/sessions/$sessionId/read-cursor',
      queryParameters: {'workspace_id': workspaceId},
    );
    _ensureOk(resp);
    final payload = resp.payload;
    if (payload is! Map) {
      throw const CsApiException(0, 'read-state-invalid');
    }
    return CsReadState.fromJson(payload);
  }

  /// presence 视图 payload 门：非 Map（含 null）即 fail-closed 抛
  /// [CsApiException]——绝不 `as Map`（TypeError 会击穿调用方的
  /// `on Exception` 诚实降级路径）。
  Map<dynamic, dynamic> _presencePayload(IMBoyHttpResponse resp) {
    final payload = resp.payload;
    if (payload is! Map) {
      throw const CsApiException(0, 'presence-invalid');
    }
    return payload;
  }

  /// POST sessions/:id/read-cursor：ACK（服务端单调 upsert——多端/多标签
  /// 页交错后到的旧值是零副作用 no-op，游标不倒退）。
  Future<void> seatAckRead(
    String orgId,
    String sessionId,
    String lastReadMessageId, {
    required String workspaceId,
  }) async {
    final resp = await post(
      '/api/v1/cs/organizations/$orgId/sessions/$sessionId/read-cursor',
      data: <String, dynamic>{
        'workspace_id': workspaceId,
        'last_read_message_id': lastReadMessageId,
      },
    );
    _ensureOk(resp);
  }

  // rating 面是访客侧动作（/api/v1/cs/sessions/:id/rating = cs_visit 主体）：
  // 坐席端只展示评分状态（sessionDetail.rating），不代访客评分——CsApi
  // 无评分提交面（compile-time 事实，契约测试钉住）。

  void _ensureOk(IMBoyHttpResponse resp) {
    if (!resp.ok) {
      throw CsApiException(resp.code, resp.msg);
    }
  }
}

/// 企业资产直连签发载荷（V3 合同 B01 §1）：url= presigned GET、
/// sha256/size 为完整性锚、content_type 为服务端声明 MIME。
class _CsAssetDirectGrant {
  const _CsAssetDirectGrant({
    required this.url,
    required this.sha256,
    required this.size,
    required this.mime,
  });

  final String url;
  final String sha256;
  final int size;
  final String mime;
}
