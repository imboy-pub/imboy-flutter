import 'dart:convert';

import 'package:dio/dio.dart';

/// Explicit response contracts. Do not use for other endpoints.
enum ChannelResponseShape {
  detail,
  subscribed,
  workspace,
  socket,
  s2cSocket,
  unread,
  groupDetail,
  groupList,
  groupCreate,
  groupMember,
  groupNotice,
  groupWorkspace,
  groupSocket,
  groupQuotePayload,
  groupHistory,
  e2eeGroupHistoryGrant,
  trustSocket,
  deviceKeySocket,
  offline,
  contact,
  denylist,
  people,
  fts,
  messageResult,
  conversation,
  momentFeed,
  momentDetail,
  login,
  feedbackPage,
  feedbackReply,
}

/// Opt-in Dio response decoder. Set it on a JSON request for the matching
/// endpoint; ordinary requests retain Dio's normal decoder.
ResponseDecoder channelIdResponseDecoder(ChannelResponseShape shape) =>
    (List<int> bytes, RequestOptions options, ResponseBody response) {
      final decoded = utf8.decode(bytes, allowMalformed: true);
      final isJson =
          options.responseType == ResponseType.json &&
          Transformer.isJsonMimeType(
            response.headers[Headers.contentTypeHeader]?.first,
          );
      if (!isJson) return decoded;
      if (decoded.isEmpty) return null;
      return rewriteChannelIds(decoded, shape);
    };

/// Preserve raw decimal ID tokens before Dio's JSON parser can round them.
/// Each response shape selects only its declared identity paths. Counts,
/// timestamps, content and other values retain standard JSON semantics.
String rewriteChannelIds(String source, ChannelResponseShape shape) {
  final decoded = jsonDecode(source); // Validate before scanning.
  return _Scanner(source, shape, decoded).rewrite();
}

class _Scanner {
  _Scanner(this.source, this.shape, this.decoded);
  final String source;
  final ChannelResponseShape shape;
  final dynamic decoded;
  String? offlineAction;
  final edits = <(int, int)>[];
  int pos = 0;

  String rewrite() {
    _value(const []);
    final out = StringBuffer();
    var previous = 0;
    for (final (start, end) in edits) {
      out.write(source.substring(previous, start));
      out.write('"');
      out.write(source.substring(start, end));
      out.write('"');
      previous = end;
    }
    out.write(source.substring(previous));
    return out.toString();
  }

  void _space() {
    while (pos < source.length &&
        (source.codeUnitAt(pos) == 32 ||
            source.codeUnitAt(pos) == 10 ||
            source.codeUnitAt(pos) == 13 ||
            source.codeUnitAt(pos) == 9)) {
      pos++;
    }
  }

  String _string() {
    final start = pos++;
    while (pos < source.length) {
      final c = source.codeUnitAt(pos++);
      if (c == 92) {
        pos++;
      } else if (c == 34) {
        break;
      }
    }
    return jsonDecode(source.substring(start, pos)) as String;
  }

  void _value(List<String> path) {
    _space();
    final c = source[pos];
    if (c == '{') {
      pos++;
      _space();
      if (source[pos] == '}') {
        pos++;
        return;
      }
      while (true) {
        _space();
        final key = _string();
        _space();
        pos++; // colon
        _value([...path, key]);
        _space();
        if (source[pos++] == '}') return;
      }
    } else if (c == '[') {
      pos++;
      _space();
      if (source[pos] == ']') {
        pos++;
        return;
      }
      var index = 0;
      final isOfflineList =
          shape == ChannelResponseShape.offline &&
          (_matches(path, const ['payload', 's2c', 'list']) ||
              _matches(path, const ['payload', 's2c_delete', 'list']));
      final dynamic payload = isOfflineList && decoded is Map
          ? decoded['payload']
          : null;
      final dynamic s2c = payload is Map ? payload[path[1]] : null;
      final dynamic rows = s2c is Map ? s2c['list'] : null;
      while (true) {
        if (isOfflineList && rows is List && index < rows.length) {
          final row = rows[index];
          offlineAction = row is Map ? row['action']?.toString() : null;
        }
        _value([...path, '*']);
        if (isOfflineList) offlineAction = null;
        index++;
        _space();
        if (source[pos++] == ']') return;
      }
    } else if (c == '"') {
      _string();
    } else {
      final start = pos;
      while (pos < source.length && !',]} \n\r\t'.contains(source[pos])) {
        pos++;
      }
      final token = source.substring(start, pos);
      final digits =
          shape == ChannelResponseShape.socket && token.startsWith('-')
          ? token.substring(1)
          : token;
      final isDecimal =
          digits.isNotEmpty &&
          digits.codeUnits.every((n) => n >= 48 && n <= 57);
      final isGroup =
          shape == ChannelResponseShape.groupDetail ||
          shape == ChannelResponseShape.groupList ||
          shape == ChannelResponseShape.groupCreate ||
          shape == ChannelResponseShape.groupMember ||
          shape == ChannelResponseShape.groupWorkspace;
      final groupKeys = [
        'id',
        'gid',
        'group_id',
        'owner_uid',
        'creator_uid',
        'user_id',
        'workspace_id',
        'member_generation_id',
      ];
      final offlineGroup = offlineAction?.startsWith('group_') ?? false;
      final offlineChannel = offlineAction?.startsWith('channel_') ?? false;
      final offlineFriend =
          offlineAction == 'apply_friend' ||
          offlineAction == 'apply_friend_confirm';
      final offlineTrust = offlineAction == 'e2ee_trust_changed';
      final offlineDeviceKey = offlineAction == 'e2ee_device_key_changed';
      // DEF-SYN04-READSYNC-WEB-1：离线拉取的 message_read_sync 行与在线
      // WS 同帧同契约（from/to 为 64-bit uid JSON integer），必须同样
      // 在解码前保真，否则读侧 _requireReadOwner 因 V8 舍入 mismatch
      // 丢弃同步帧（未读不收敛）。
      final offlineReadSync = offlineAction == 'message_read_sync';
      const feedActions = {'moment_new', 'moment_deleted', 'moment_at'};
      final offlineMoment = feedActions.contains(offlineAction);
      final offlineLane = path.length > 1 && path[1] == 's2c_delete'
          ? 's2c_delete'
          : 's2c';
      final offlineSchedule = offlineAction == 'schedule_remind';
      final socketAction = decoded is Map
          ? decoded['action']?.toString()
          : null;
      final socketChannelAdmin =
          socketAction?.startsWith('channel_admin_') ?? false;
      final selected = shape == ChannelResponseShape.momentFeed
          ? _matches(path, const ['payload', 'cursor']) ||
                _matches(path, const ['payload', 'list', '*', 'id']) ||
                _matches(path, const ['payload', 'list', '*', 'author_uid'])
          : shape == ChannelResponseShape.momentDetail
          ? _matches(path, const ['payload', 'id']) ||
                _matches(path, const ['payload', 'author_uid'])
          : shape == ChannelResponseShape.groupQuotePayload
          ? _matches(path, const ['quote_msg', 'id'])
          : shape == ChannelResponseShape.e2eeGroupHistoryGrant
          ? _matches(path, const ['payload', 'gid'])
          : shape == ChannelResponseShape.groupHistory
          ? _matches(path, const [
                  'payload',
                  'messages',
                  '*',
                  'payload',
                  'quote_msg',
                  'id',
                ]) ||
                _matches(path, const [
                  'payload',
                  'messages',
                  '*',
                  'payload',
                  'payload',
                  'quote_msg',
                  'id',
                ])
          : shape == ChannelResponseShape.conversation
          ? _matches(path, const ['payload', '*', 'conversation_id']) ||
                ['list', 'items', 'rows'].any(
                  (list) =>
                      _matches(path, ['payload', list, '*', 'conversation_id']),
                )
          : shape == ChannelResponseShape.login
          ? ['uid', 'user_id'].any((key) => _matches(path, ['payload', key]))
          : shape == ChannelResponseShape.feedbackPage
          ? [
              'feedback_id',
              'id',
            ].any((key) => _matches(path, ['payload', 'list', '*', key]))
          : shape == ChannelResponseShape.feedbackReply
          ? [
              'feedback_reply_id',
              'feedback_id',
              'feedback_reply_pid',
              'replier_user_id',
            ].any((key) => _matches(path, ['payload', 'list', '*', key]))
          : shape == ChannelResponseShape.groupNotice
          ? ['list', 'items'].any(
              (list) => [
                'id',
                'notice_id',
                'group_id',
                'publisher_id',
                'user_id',
              ].any((key) => _matches(path, ['payload', list, '*', key])),
            )
          : shape == ChannelResponseShape.messageResult
          ? _matches(path, const ['payload', 'peer_id'])
          : shape == ChannelResponseShape.fts
          ? ['list', 'items'].any(
              (list) => [
                'message_id',
                'id',
                'from',
                'to',
                'from_id',
                'to_id',
                'group_id',
              ].any((key) => _matches(path, ['payload', list, '*', key])),
            )
          : shape == ChannelResponseShape.denylist
          ? [
              'id',
              'denied_user_id',
            ].any((key) => _matches(path, ['payload', 'list', '*', key]))
          : shape == ChannelResponseShape.offline
          ? _matches(path, const [
                  'payload',
                  'c2g',
                  'list',
                  '*',
                  'payload',
                  'quote_msg',
                  'id',
                ]) ||
                ['c2c', 'c2g'].any(
                  (kind) => ['from', 'to'].any(
                    (key) =>
                        _matches(path, ['payload', kind, 'list', '*', key]),
                  ),
                ) ||
                (offlineGroup ||
                        offlineChannel ||
                        offlineFriend ||
                        offlineTrust ||
                        offlineDeviceKey ||
                        offlineReadSync ||
                        offlineMoment ||
                        offlineSchedule) &&
                    (['from', 'to', 'msg_id', 'id'].any(
                          (key) => _matches(path, [
                            'payload',
                            offlineLane,
                            'list',
                            '*',
                            key,
                          ]),
                        ) ||
                        [
                          if (offlineTrust) ...['actor_uid', 'target_uid'],
                          if (offlineDeviceKey) 'uid',
                          if (offlineMoment) ...['moment_id', 'author_uid'],
                          if (offlineAction == 'moment_deleted') 'deleted_by',
                          if (offlineGroup) ...[
                            'gid',
                            'group_id',
                            'user_id',
                            'leave_uid',
                            'leave_epoch',
                            'leave_version',
                            'from_owner_uid',
                            'to_owner_uid',
                            'notice_id',
                            'publisher_id',
                          ],
                          if (offlineChannel) ...[
                            'id',
                            'channel_id',
                            'message_id',
                            'author_id',
                            'user_id',
                            'parent_id',
                            'reply_to_uid',
                            'creator_id',
                            'creator_uid',
                            'workspace_id',
                            'discussion_group_id',
                            'local_id',
                            'real_id',
                          ],
                        ].any(
                          (key) =>
                              _matches(path, [
                                'payload',
                                offlineLane,
                                'list',
                                '*',
                                'payload',
                                key,
                              ]) ||
                              (offlineChannel &&
                                  _matches(path, [
                                    'payload',
                                    's2c',
                                    'list',
                                    '*',
                                    'payload',
                                    'channel',
                                    key,
                                  ])),
                        ))
          : shape == ChannelResponseShape.people
          ? [
              'id',
              'uid',
            ].any((key) => _matches(path, ['payload', 'list', '*', key]))
          : shape == ChannelResponseShape.contact
          ? ['id', 'peer_id', 'peerId', 'user_id'].any(
              (key) =>
                  _matches(path, ['payload', key]) ||
                  _matches(path, ['payload', 'friend', '*', key]),
            )
          : shape == ChannelResponseShape.deviceKeySocket
          ? _matches(path, const ['payload', 'uid']) ||
                _matches(path, const ['from']) ||
                _matches(path, const ['to'])
          : shape == ChannelResponseShape.trustSocket
          ? [
                  'actor_uid',
                  'target_uid',
                ].any((key) => _matches(path, ['payload', key])) ||
                _matches(path, const ['from']) ||
                _matches(path, const ['to'])
          // DEF-SYN04-READSYNC-WEB-1（safeParseBigIntJson 语义）：S2C 帧的
          // 顶层 from/to 是 64-bit uid JSON integer（服务器裸数字下发），
          // 普通解码在 web 上经 V8 最短往返舍入丢精度（…856→…860），
          // 读侧 _requireReadOwner 与 owner.uid 不等 → StateError 被吞 →
          // markAsRead 永不执行（未读不收敛）。解码前保真 top-level
          // from/to（c2c_revoke/c2c_del_everyone 的 `from as String` 消费
          // 亦按 TSID 契约期待字符串）。新持久事件还需要保留帧和业务 ID。
          : shape == ChannelResponseShape.s2cSocket
          ? _matches(path, const ['from']) ||
                _matches(path, const ['to']) ||
                ((socketChannelAdmin ||
                        feedActions.contains(socketAction) ||
                        socketAction == 'schedule_remind') &&
                    _matches(path, const ['id'])) ||
                (socketChannelAdmin &&
                    _matches(path, const ['payload', 'channel_id'])) ||
                (feedActions.contains(socketAction) &&
                    (_matches(path, const ['payload', 'moment_id']) ||
                        _matches(path, const ['payload', 'author_uid']))) ||
                (socketAction == 'moment_deleted' &&
                    _matches(path, const ['payload', 'deleted_by']))
          : shape == ChannelResponseShape.groupSocket
          ? [
                  'gid',
                  'group_id',
                  'user_id',
                  'leave_uid',
                  'leave_epoch',
                  'leave_version',
                  'from_owner_uid',
                  'to_owner_uid',
                  'notice_id',
                  'publisher_id',
                ].any((key) => _matches(path, ['payload', key])) ||
                _matches(path, const ['from']) ||
                _matches(path, const ['to']) ||
                (_matches(path, const ['payload', 'quote_msg', 'id']) &&
                    decoded is Map &&
                    decoded['type'] == 'C2G' &&
                    decoded['msg_type'] == 'quote')
          : isGroup
          ? groupKeys.any(
                  (key) =>
                      _matches(path, ['payload', key]) ||
                      _matches(path, ['payload', 'group', key]) ||
                      _matches(path, ['payload', 'list', '*', key]) ||
                      _matches(path, ['payload', 'member_list', '*', key]),
                ) ||
                (shape == ChannelResponseShape.groupDetail &&
                    ['gid', 'self_uid'].any(
                      (key) =>
                          _matches(path, ['payload', 'send_permission', key]),
                    )) ||
                (shape == ChannelResponseShape.groupWorkspace &&
                    _matches(path, const ['payload', 'next_cursor']))
          : shape == ChannelResponseShape.unread
          ? _matches(path, const ['payload', 'channels', '*', 'channel_id'])
          : shape == ChannelResponseShape.socket
          ? [
                  'id',
                  'channel_id',
                  'message_id',
                  'author_id',
                  'message_id',
                  'user_id',
                  'parent_id',
                  'reply_to_uid',
                  'creator_id',
                  'creator_uid',
                  'workspace_id',
                  'discussion_group_id',
                  'local_id',
                  'real_id',
                ].any(
                  (key) =>
                      _matches(path, ['payload', key]) ||
                      _matches(path, ['payload', 'channel', key]),
                ) ||
                _matches(path, const ['id'])
          : (shape == ChannelResponseShape.workspace &&
                    _matches(path, const ['payload', 'workspace_id'])) ||
                (shape != ChannelResponseShape.detail &&
                    _matches(path, const ['payload', 'next_cursor']))
          ? true
          : shape == ChannelResponseShape.detail
          ? [
              'id',
              'creator_uid',
              'creator_id',
              'author_id',
              'message_id',
              'user_id',
              'parent_id',
              'reply_to_uid',
              'channel_id',
              'workspace_id',
              'discussion_group_id',
            ].any((key) => _matches(path, ['payload', key]))
          : [
              'id',
              'creator_uid',
              'creator_id',
              'author_id',
              'message_id',
              'user_id',
              'parent_id',
              'reply_to_uid',
              'channel_id',
              'workspace_id',
              'discussion_group_id',
            ].any((key) => _matches(path, ['payload', 'list', '*', key]));
      if (selected && isDecimal) edits.add((start, pos));
    }
  }

  bool _matches(List<String> a, List<String> b) =>
      a.length == b.length &&
      List.generate(a.length, (i) => a[i] == b[i]).every((v) => v);
}
