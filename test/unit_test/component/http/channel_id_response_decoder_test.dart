import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/component/http/channel_id_response_decoder.dart';

import 'package:imboy/service/websocket_message_parser.dart';

import 'package:imboy/store/model/message_model.dart';

import 'package:imboy/store/repository/offline_message_payload.dart';

class _Adapter implements HttpClientAdapter {
  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<List<int>>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    if (options.path == '/html') {
      return ResponseBody.fromString(
        '<html>bad gateway</html>',
        502,
        headers: {
          Headers.contentTypeHeader: ['text/html'],
        },
      );
    }
    if (options.path == '/empty') {
      return ResponseBody.fromString(
        '',
        204,
        headers: {
          Headers.contentTypeHeader: ['application/json'],
        },
      );
    }
    return ResponseBody.fromString(
      '{"payload":{"id":9007199254740993,"timestamp":12}}',
      200,
      headers: {
        Headers.contentTypeHeader: ['application/json'],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  test('moment feed and detail retain the exact WAL deletion target', () {
    const id = '9007199254740993';
    const post = '{"id":$id,"author_uid":$id,"like_count":2,"extra":{"id":3}}';
    final feed = jsonDecode(
      rewriteChannelIds(
        '{"payload":{"list":[$post],"cursor":$id}}',
        ChannelResponseShape.momentFeed,
      ),
    )['payload'];
    final detail = jsonDecode(
      rewriteChannelIds('{"payload":$post}', ChannelResponseShape.momentDetail),
    )['payload'];
    final deletion = jsonDecode(
      rewriteChannelIds(
        '{"type":"S2C","action":"moment_deleted","payload":{"moment_id":$id}}',
        ChannelResponseShape.s2cSocket,
      ),
    )['payload'];
    expect(deletion['moment_id'], id);
    expect(feed['cursor'], id);
    for (final row in [feed['list'].single, detail]) {
      expect(row['id'], deletion['moment_id']);
      expect(row['author_uid'], id);
      expect(row['like_count'], 2);
      expect(row['extra']['id'], 3);
    }
  });

  test('durable S2C exact identities match on websocket and offline HTTP', () {
    const id = '9007199254740993';
    for (final (action, key) in [
      ('channel_admin_added', 'channel_id'),
      ('moment_at', 'moment_id'),
      ('moment_new', 'moment_id'),
      ('moment_new', 'author_uid'),
      ('moment_deleted', 'moment_id'),
      ('moment_deleted', 'deleted_by'),
      ('schedule_remind', 'author_uid'),
    ]) {
      final payload = action == 'schedule_remind'
          ? '{"schedule_id":"sched_0123456789ABCDEF0123456789ABCDEF"}'
          : '{"$key":$id}';
      final row =
          '{"action":"$action","type":"S2C","id":$id,"to":$id,"payload":$payload}';
      final live = parseWebSocketMessage(row);
      final offline = jsonDecode(
        rewriteChannelIds(
          '{"payload":{"s2c":{"list":[$row]}}}',
          ChannelResponseShape.offline,
        ),
      )['payload']['s2c']['list'][0];
      expect(live['id'], id);
      expect(live['to'], id);
      expect(offline, live);
      if (action == 'moment_new' || action == 'moment_deleted') {
        final replay = jsonDecode(
          rewriteChannelIds(
            '{"payload":{"s2c_delete":{"list":[$row]}}}',
            ChannelResponseShape.offline,
          ),
        )['payload']['s2c_delete']['list'][0];
        expect(replay, live);
      }
      if (action != 'schedule_remind') expect(live['payload'][key], id);
    }
  });

  test('group quotes keep exact source ID across cached and wire paths', () {
    const sourceId = '1817128709888509001';
    const payload =
        '{"quote_msg":{"id":$sourceId,"text":"original","created_at":42},'
        '"quote_text":"reply"}';
    final row = MessageModel.fromJson({
      'id': '1817128709888509002',
      'type': 'C2G',
      'msg_type': 'quote',
      'payload': payload,
    }, fromLocalStore: true);
    final wire = parseWebSocketMessage(
      '{"type":"C2G","msg_type":"quote","payload":$payload}',
    );
    final offline = jsonDecode(
      rewriteChannelIds(
        '{"payload":{"c2g":{"list":[{"payload":$payload}]}}}',
        ChannelResponseShape.offline,
      ),
    )['payload']['c2g']['list'][0]['payload'];
    final history = jsonDecode(
      rewriteChannelIds(
        '{"payload":{"messages":[{"payload":$payload},'
        '{"payload":{"payload":$payload}}]}}',
        ChannelResponseShape.groupHistory,
      ),
    )['payload']['messages'];
    final trustedArchive = OfflineMessagePayload.decode({
      'type': 'C2G',
      'msg_type': 'quote',
      'payload': payload,
    }, trustedArchive: true);
    for (final value in [
      row.payloadMap,
      wire['payload'],
      offline,
      history[0]['payload'],
      history[1]['payload']['payload'],
      trustedArchive.payload,
    ]) {
      expect(value['quote_msg']['id'], sourceId);
      expect(value['quote_msg']['created_at'], 42);
      expect(value['quote_text'], 'reply');
    }
  });

  test('login rewrites only top-level payload identity numbers', () {
    const wire =
        '{"code":0,"payload":{"uid":9007199254740993,'
        '"user_id":9007199254740995,"status":1,"role":7,'
        '"nested":{"uid":55},"text":"9007199254740993"}}';
    final value = jsonDecode(
      rewriteChannelIds(wire, ChannelResponseShape.login),
    );
    expect(value['payload']['uid'], '9007199254740993');
    expect(value['payload']['user_id'], '9007199254740995');
    expect(value['payload']['status'], 1);
    expect(value['payload']['role'], 7);
    expect(value['payload']['nested']['uid'], 55);
    expect(value['payload']['text'], '9007199254740993');
  });

  test('conversation list preserves only top-level row identities', () {
    const id = '9007199254740993';
    for (final key in ['list', 'items', 'rows']) {
      final wire =
          '{"payload":{"$key":[{"conversation_id":$id,'
          '"server_ts":42,"nested":{"conversation_id":7}},'
          '{"conversation_id":"$id"}],"total":2}}';
      final decoded = jsonDecode(
        rewriteChannelIds(wire, ChannelResponseShape.conversation),
      );
      final rows = decoded['payload'][key] as List;
      expect(rows[0]['conversation_id'], id);
      expect(rows[1]['conversation_id'], id);
      expect(rows[0]['server_ts'], 42);
      expect(rows[0]['nested']['conversation_id'], 7);
      expect(decoded['payload']['total'], 2);
    }
    const direct = '{"payload":[{"conversation_id":9007199254740993}]}';
    expect(
      jsonDecode(
        rewriteChannelIds(direct, ChannelResponseShape.conversation),
      )['payload'][0]['conversation_id'],
      id,
    );
    const empty = '{"payload":{"list":[]}}';
    expect(
      jsonDecode(
        rewriteChannelIds(empty, ChannelResponseShape.conversation),
      )['payload']['list'],
      isEmpty,
    );
  });

  test('group notice list preserves only declared identity tokens', () {
    const id = '9007199254740993123';
    final wire =
        '{"code":0,"payload":{"list":[{"id":$id,"group_id":$id,"publisher_id":$id,"content":"notice","created_at":123}],"total":1}}';
    final rewritten = rewriteChannelIds(wire, ChannelResponseShape.groupNotice);
    final root = jsonDecode(rewritten) as Map<String, dynamic>;
    final row = root['payload']['list'][0] as Map<String, dynamic>;
    expect(row['id'], id);
    expect(row['group_id'], id);
    expect(row['publisher_id'], id);
    expect(row['created_at'], 123);
    expect(root['payload']['total'], 1);
  });

  test('Dio applies decoder only when explicitly requested', () async {
    final dio = Dio()..httpClientAdapter = _Adapter();
    final enabled = await dio.get<dynamic>(
      '/channel/1',
      options: Options(
        responseDecoder: channelIdResponseDecoder(ChannelResponseShape.detail),
      ),
    );
    expect(enabled.data['payload']['id'], '9007199254740993');
    expect(enabled.data['payload']['timestamp'], 12);
    final normal = await dio.get<dynamic>('/channel/1');
    expect(normal.data['payload']['id'], isA<num>());
  });
  test('non JSON HTTP errors and empty JSON retain Dio behavior', () async {
    final dio = Dio()..httpClientAdapter = _Adapter();
    final options = Options(
      responseDecoder: channelIdResponseDecoder(ChannelResponseShape.detail),
    );
    await expectLater(
      dio.get<dynamic>('/html', options: options),
      throwsA(
        isA<DioException>()
            .having((e) => e.response?.statusCode, 'status', 502)
            .having(
              (e) => e.response?.data,
              'body',
              '<html>bad gateway</html>',
            ),
      ),
    );
    final ordinary = await dio.get<dynamic>('/empty');
    final optedIn = await dio.get<dynamic>('/empty', options: options);
    expect(optedIn.statusCode, 204);
    expect(optedIn.data, ordinary.data);
  });
  test('detail preserves only the channel ID token', () {
    const raw =
        '{"payload":{"id":9007199254740993,"timestamp":9007199254740993,"nested":{"id":42},"message_id":123,"amount":2.5,"text":"9007199254740993"}}';
    final result = jsonDecode(
      rewriteChannelIds(raw, ChannelResponseShape.detail),
    );
    expect(result['payload']['id'], '9007199254740993');
    expect(result['payload']['timestamp'], jsonDecode('9007199254740993'));
    expect(result['payload']['nested']['id'], 42);
    // detail 形状键表包含 message_id：payload 顶层 message_id 属于
    // 改写范围（与 socket 形状一致），字符串才是契约；嵌套与范围外
    // 字段保持原生 JSON 语义。
    expect(result['payload']['message_id'], '123');
    expect(result['payload']['amount'], 2.5);
    expect(result['payload']['text'], '9007199254740993');
  });

  test('channel creator IDs retain exact decimal digits', () {
    final detail = jsonDecode(
      rewriteChannelIds(
        '{"payload":{"id":1,"creator_uid":9007199254740993}}',
        ChannelResponseShape.detail,
      ),
    );
    final list = jsonDecode(
      rewriteChannelIds(
        '{"payload":{"list":[{"id":1,"creator_id":9007199254740993}]}}',
        ChannelResponseShape.subscribed,
      ),
    );
    expect(detail['payload']['creator_uid'], '9007199254740993');
    expect(list['payload']['list'][0]['creator_id'], '9007199254740993');
  });

  test('preserves receipt, workspace and discussion identities', () {
    final detail = jsonDecode(
      rewriteChannelIds(
        '{"payload":{"channel_id":9007199254740993,"workspace_id":9007199254740995,"discussion_group_id":9007199254740997}}',
        ChannelResponseShape.detail,
      ),
    );
    expect(detail['payload']['channel_id'], '9007199254740993');
    expect(detail['payload']['workspace_id'], '9007199254740995');
    expect(detail['payload']['discussion_group_id'], '9007199254740997');
  });

  test('workspace pagination preserves identity and numeric cursor', () {
    final value = jsonDecode(
      rewriteChannelIds(
        '{"payload":{"workspace_id":9007199254740993,"next_cursor":9007199254740995,"list":[{"id":9007199254740995,"workspace_id":9007199254740993}]}}',
        ChannelResponseShape.workspace,
      ),
    );
    expect(value['payload']['workspace_id'], '9007199254740993');
    expect(value['payload']['next_cursor'], '9007199254740995');
    expect(value['payload']['list'][0]['id'], '9007199254740995');
  });

  test('channel socket preserves identities without changing content', () {
    final data = jsonDecode(
      rewriteChannelIds(
        '{"action":"channel_message","payload":{"id":9007199254740993,"channel_id":9007199254740995,"author_id":9007199254740997,"content":"9007199254740993","channel":{"id":9007199254740995}}}',
        ChannelResponseShape.socket,
      ),
    );
    expect(data['payload']['id'], '9007199254740993');
    expect(data['payload']['channel_id'], '9007199254740995');
    expect(data['payload']['author_id'], '9007199254740997');
    expect(data['payload']['channel']['id'], '9007199254740995');
    expect(data['payload']['content'], '9007199254740993');
  });

  test('subscription list preserves boundaries and already quoted IDs', () {
    const raw =
        '{"payload":{"list":[{"id":9007199254740991},{"id":9007199254740992},{"id":9007199254740993},{"id":9223372036854775807},{"id":"123"}],"cursor":9007199254740991}}';
    final result = jsonDecode(
      rewriteChannelIds(raw, ChannelResponseShape.subscribed),
    );
    expect((result['payload']['list'] as List).map((e) => e['id']), [
      '9007199254740991',
      '9007199254740992',
      '9007199254740993',
      '9223372036854775807',
      '123',
    ]);
    expect(result['payload']['cursor'], jsonDecode('9007199254740991'));
  });

  test('escaped keys, invalid JSON and noninteger IDs', () {
    final result = jsonDecode(
      rewriteChannelIds(
        r'{"payload":{"\u0069d":12.5}}',
        ChannelResponseShape.detail,
      ),
    );
    expect(result['payload']['id'], 12.5);
    expect(
      () => rewriteChannelIds('{"payload":', ChannelResponseShape.detail),
      throwsFormatException,
    );
  });

  test('feedback IDs keep exact TSID across page and reply responses', () {
    const feedbackId = '107381873581492224';
    const replyId = '115124335655782400';
    final page = jsonDecode(
      rewriteChannelIds(
        '{"payload":{"list":[{"feedback_id":$feedbackId,"reply_count":1,"status":2}],"total":1}}',
        ChannelResponseShape.feedbackPage,
      ),
    )['payload'];
    expect(page['list'][0]['feedback_id'], feedbackId);
    // 非 ID 数值保持 JSON number 语义。
    expect(page['list'][0]['reply_count'], 1);
    expect(page['total'], 1);

    final reply = jsonDecode(
      rewriteChannelIds(
        '{"payload":{"list":[{"feedback_reply_id":$replyId,"feedback_id":$feedbackId,"feedback_reply_pid":0,"replier_user_id":96792392237320192,"body":"x","status":1}],"total":1}}',
        ChannelResponseShape.feedbackReply,
      ),
    )['payload'];
    expect(reply['list'][0]['feedback_reply_id'], replyId);
    expect(reply['list'][0]['feedback_id'], feedbackId);
    expect(reply['list'][0]['replier_user_id'], '96792392237320192');
    expect(reply['list'][0]['status'], 1);
  });
}
