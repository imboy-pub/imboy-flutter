import 'package:dio/dio.dart';
import 'package:imboy/component/http/channel_id_response_decoder.dart';
import 'package:imboy/component/http/http_client.dart';
import 'package:imboy/component/http/http_response.dart';
import 'package:imboy/component/http/http_request_policy.dart';
import 'package:imboy/config/const.dart';

/// 消息 API 客户端
///
/// 负责消息相关的 HTTP REST 请求（历史查询、离线同步等）。
/// WebSocket 消息投递由 service/websocket.dart 负责，不在此处处理。
class MsgApi extends HttpClient {
  /// 仅服务端正面证据可确认；unknown、失败或身份错配均不得触发重发。
  Future<bool> isCommitted({
    required String chatType,
    required String peerId,
    required String messageId,
  }) async =>
      await _committedMessage(
        chatType: chatType,
        peerId: peerId,
        messageId: messageId,
      ) !=
      null;

  /// Journal ACK can precede the C2C file or image projection. Only an
  /// exact, still-unknown result warrants another lookup. Never resend here.
  Future<bool> confirmServerAck({
    required String chatType,
    required String? msgType,
    required String peerId,
    required String messageId,
    required bool Function() current,
  }) async {
    if (chatType != 'c2c' || (msgType != 'file' && msgType != 'image')) {
      return isCommitted(
        chatType: chatType,
        peerId: peerId,
        messageId: messageId,
      );
    }
    final elapsed = Stopwatch()..start();
    bool active() => elapsed.elapsed < const Duration(seconds: 3) && current();

    void check() {
      if (!active()) {
        throw StateError('Session changed during attachment receipt');
      }
    }

    // Probe near the end of a normal projection cycle, then allow one
    // bounded lookup for late visibility before the background retry scan.
    for (final delay in const [0, 120, 300, 400, 550]) {
      if (delay > 0) await Future<void>.delayed(Duration(milliseconds: delay));
      if (!active()) return false;
      final result = await _messageResult(
        chatType: 'c2c',
        peerId: peerId,
        messageId: messageId,
        requireCurrent: check,
      );
      if (!active()) return false;
      if (result?['state'] != 'unknown') return result?['state'] == 'committed';
    }
    return false;
  }

  /// The caller must still verify that a local reservation never began I/O.
  /// An unusable response is distinct from an exact response of `unknown`.
  Future<String?> legacyAttachmentDispatchResult({
    required String chatType,
    required String peerId,
    required String messageId,
    required void Function() requireCurrent,
  }) async {
    final result = await _messageResult(
      chatType: chatType,
      peerId: peerId,
      messageId: messageId,
      requireCurrent: requireCurrent,
    );
    final state = result?['state'];
    return state == 'committed' || state == 'unknown' ? state as String : null;
  }

  Future<int?> acceptedC2cSequence({
    required String peerId,
    required String messageId,
    required CancelToken cancelToken,
    required void Function() requireCurrent,
  }) async {
    final accepted = await _committedMessage(
      chatType: 'c2c',
      peerId: peerId,
      messageId: messageId,
      cancelToken: cancelToken,
      requireCurrent: requireCurrent,
    );
    final sequence = accepted?['conv_seq'];
    return sequence is int && sequence > 0 ? sequence : null;
  }

  Future<Map<String, dynamic>?> _committedMessage({
    required String chatType,
    required String peerId,
    required String messageId,
    CancelToken? cancelToken,
    void Function()? requireCurrent,
  }) async {
    final result = await _messageResult(
      chatType: chatType,
      peerId: peerId,
      messageId: messageId,
      cancelToken: cancelToken,
      requireCurrent: requireCurrent,
    );
    return result?['state'] == 'committed' ? result : null;
  }

  Future<Map<String, dynamic>?> _messageResult({
    required String chatType,
    required String peerId,
    required String messageId,
    CancelToken? cancelToken,
    void Function()? requireCurrent,
  }) async {
    final response = await get(
      '/api/v1/msg/result',
      queryParameters: {
        'chat_type': chatType,
        'peer_id': peerId,
        'message_id': messageId,
      },
      cancelToken: cancelToken,
      options: Options(
        extra: {
          if (requireCurrent != null) ...{
            httpRequestGuard: requireCurrent,
            httpNoAutoRetry: true,
          },
        },
        responseDecoder: channelIdResponseDecoder(
          ChannelResponseShape.messageResult,
        ),
      ),
    );
    if (!response.ok) return null;
    final payload = IMBoyHttpResponse.payloadAsMap(response.payload);
    if (payload['message_id'] != messageId ||
        payload['chat_type'] != chatType ||
        payload['peer_id'].toString() != peerId) {
      return null;
    }
    return payload;
  }

  /// 查询会话消息历史（conv_seq 游标分页）
  ///
  /// 后端接口：GET /api/v1/msg/history
  ///
  /// 参数：
  /// - [chatType]  会话类型，'c2c' 或 'c2g'
  /// - [peerId]    对端 ID（uid 或 group_id）
  /// - [afterSeq]  从该 conv_seq 之后查询（0 表示从头）
  /// - [limit]     每页条数，最大 100，默认 50
  /// - [did]       本设备 DID（可选）。携带时服务端不下发 per_device
  ///   fan-out 信封不含本机的收件消息（发生率压降路径2：该类消息恢复
  ///   密钥也永远解不开）；缺省保持旧语义
  ///
  /// 返回值（解析自 payload）：
  /// ```json
  /// {
  ///   "messages":  [...],   // 消息列表
  ///   "next_seq":  42,      // 下一页起始 conv_seq（传给 afterSeq）
  ///   "has_more":  true,    // 是否还有更多
  ///   "conv_key":  "c2c:1:2",
  ///   "safe_head": 40,      // 安全推进边界 B（blocked 时 next_seq 不越过）
  ///   "blocked":   false,   // true=等待下一轮，禁止自行推断 gap
  ///   "gaps":      []       // [{from_seq,to_seq,reason}] reason∈terminal_failure/authorization
  /// }
  /// ```
  /// 失败时返回 null。
  Future<Map<String, dynamic>?> history({
    required String chatType,
    required String peerId,
    int afterSeq = 0,
    int limit = 50,
    String did = '',
  }) async {
    final resp = await get(
      API.msgHistory,
      options: chatType == 'c2g'
          ? Options(
              responseDecoder: channelIdResponseDecoder(
                ChannelResponseShape.groupHistory,
              ),
            )
          : null,
      queryParameters: {
        'chat_type': chatType,
        'peer_id': peerId,
        'after_seq': afterSeq,
        'limit': limit.clamp(1, 100),
        if (did.isNotEmpty) 'did': did,
      },
    );
    if (!resp.ok || resp.payload == null) return null;
    return Map<String, dynamic>.from(
      IMBoyHttpResponse.payloadAsMap(resp.payload),
    );
  }

  Future<IMBoyHttpResponse> historyContext({
    required String chatType,
    required String peerId,
    required String targetMsgId,
    int limit = 41,
    String did = '',
  }) => fetchHistoryContext(
    this,
    chatType: chatType,
    peerId: peerId,
    targetMsgId: targetMsgId,
    limit: limit,
    did: did,
  );

  static Future<IMBoyHttpResponse> fetchHistoryContext(
    HttpClient client, {
    required String chatType,
    required String peerId,
    required String targetMsgId,
    required int limit,
    String did = '',
    void Function()? requireCurrent,
    CancelToken? cancelToken,
  }) => client.get(
    API.msgHistory,
    cancelToken: cancelToken,
    options: Options(
      extra: {
        if (requireCurrent != null) ...{
          httpRequestGuard: requireCurrent,
          httpNoAutoRetry: true,
        },
      },
      responseDecoder: chatType == 'c2g'
          ? channelIdResponseDecoder(ChannelResponseShape.groupHistory)
          : null,
    ),
    queryParameters: {
      'chat_type': chatType,
      'peer_id': peerId,
      'target_msg_id': targetMsgId,
      'limit': limit.clamp(1, 100),
      if (did.isNotEmpty) 'did': did,
    },
  );

  /// R02/D05 有界范围补取（晚到低序号 / 过冲游标恢复）。
  ///
  /// 后端接口：GET /api/v1/msg?action=history_backfill（msg_handler.erl:206）
  ///
  /// 扫描 (afterSeq, 服务端 safe_head] 内已归档行；批次 = limit、
  /// 恢复位置 = 响应 next_seq（has_more 时以 next_seq 续扫直至 >= safe_head）、
  /// 每次扫描跨度受服务端 range_limit 约束，历史总长度不受此上限拒绝。返回：
  /// ```json
  /// {
  ///   "messages": [...], "next_seq": n, "has_more": b,
  ///   "conv_key": "...", "range_limit": 1000
  /// }
  /// ```
  /// 失败时返回 null。
  Future<Map<String, dynamic>?> historyBackfill({
    required String chatType,
    required String peerId,
    required int afterSeq,
    int limit = 50,
    String did = '',
  }) async {
    final resp = await get(
      API.msgBackfill,
      options: chatType == 'c2g'
          ? Options(
              responseDecoder: channelIdResponseDecoder(
                ChannelResponseShape.groupHistory,
              ),
            )
          : null,
      queryParameters: {
        'action': 'history_backfill',
        'chat_type': chatType,
        'peer_id': peerId,
        'after_seq': afterSeq,
        'limit': limit.clamp(1, 100),
        if (did.isNotEmpty) 'did': did,
      },
    );
    if (!resp.ok || resp.payload == null) return null;
    return Map<String, dynamic>.from(
      IMBoyHttpResponse.payloadAsMap(resp.payload),
    );
  }
}
