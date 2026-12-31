// DF-08 单端群消息契约：隔离后端、真实 Megolm 信封与归档回读。
// TEST_GROUP_ID 指向已完成 Journal cutover 并开启 E2EE 的专用测试群。
// 合成账号 A 为群主，B 为成员。macOS VM 使用锁定依赖的 Vodozemac 动态库。
// 覆盖 required 明文拒收、密文 ACK、PostgreSQL 归档和历史 API。
// 双端密钥分发与解密由独立用例验证。

@TestOn('vm')
library;

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:imboy/service/e2ee/vodozemac_init.dart';
import 'package:imboy/service/protocol/imboy_frame.dart';
import 'package:imboy/service/protocol/imboy_pb_codec.dart';
import 'package:test/test.dart';
import 'package:vodozemac/vodozemac.dart' as vod;

import '../../test/unit_test/api/api_test_client.dart';

const _msgPrefix = 'DEMO-FLOW-20260827';

Future<WebSocket> _connect(ApiTestClient client) async {
  final wsUrl = ApiTestConfig.apiBaseUrl
      .replaceFirst('https://', 'wss://')
      .replaceFirst('http://', 'ws://');
  final wsUri = wsUrl.endsWith('/ws') ? wsUrl : '$wsUrl/api/v1/ws';
  // Journal leases bind the WebSocket to the identity used during login.
  return WebSocket.connect(
    wsUri,
    headers: client.authenticatedHeaders,
    protocols: const ['imboy.v2'],
  );
}

Uint8List _c2gFrame(Map<String, dynamic> message) => ImboyFrame.encode(
  type: FrameType.msgC2G,
  flags: 0,
  payload: Uint8List.fromList(utf8.encode(jsonEncode(message))),
);

Future<String> _archivedMsgId(String msgId) async {
  final password = Platform.environment['PGPASSWORD'] ?? '';
  if (password.isEmpty) throw StateError('DB 归档核验需要 PGPASSWORD');
  final result = await Process.run(
    'psql',
    [
      '-h',
      Platform.environment['PGHOST'] ?? '127.0.0.1',
      '-p',
      Platform.environment['PGPORT'] ?? '4323',
      '-U',
      Platform.environment['PGUSER'] ?? 'imboy_user',
      '-d',
      Platform.environment['PGDATABASE'] ?? 'imboy_v1',
      '-At',
      '-c',
      "SELECT msg_id FROM public.msg_c2g WHERE msg_id='$msgId'",
    ],
    environment: {
      'PGPASSWORD': password,
      'PATH': Platform.environment['PATH'] ?? '',
    },
  );
  if (result.exitCode != 0) throw StateError('psql 归档核验失败: ${result.stderr}');
  return (result.stdout as String).trim();
}

Future<String> _waitForArchivedMsgId(String msgId) async {
  for (var i = 0; i < 10; i++) {
    final archived = await _archivedMsgId(msgId);
    if (archived.isNotEmpty) return archived;
    await Future<void>.delayed(const Duration(milliseconds: 500));
  }
  return '';
}

void main() {
  late ApiTestClient clientA;
  bool ready = false;
  String skipReason = '';
  String uidA = '';
  String uidB = '';
  String gid = '';

  setUpAll(() async {
    clientA = ApiTestClient(baseUrl: ApiTestConfig.apiBaseUrl);
    final expectedUidA = Platform.environment['TEST_EXPECTED_UID_A'] ?? '';
    final expectedUidB = Platform.environment['TEST_EXPECTED_UID_B'] ?? '';
    final loginType2 = Platform.environment['TEST_LOGIN_TYPE2'] ?? '';
    if (!RegExp(r'^\d+$').hasMatch(expectedUidA) ||
        !RegExp(r'^\d+$').hasMatch(expectedUidB) ||
        expectedUidA == expectedUidB ||
        !{'mobile', 'account', 'email'}.contains(loginType2)) {
      skipReason = '需要显式互异数字型 TEST_EXPECTED_UID_A/B 和合法 TEST_LOGIN_TYPE2';
      return;
    }
    final host = Uri.parse(ApiTestConfig.apiBaseUrl).host;
    final pgHost = Platform.environment['PGHOST'];
    final pgPort = int.tryParse(Platform.environment['PGPORT'] ?? '');
    gid = Platform.environment['TEST_GROUP_ID'] ?? '';
    if (!{'localhost', '127.0.0.1', '::1'}.contains(host) ||
        !{'localhost', '127.0.0.1', '::1'}.contains(pgHost) ||
        pgPort == null ||
        pgPort < 1 ||
        pgPort > 65535 ||
        !RegExp(r'^[1-9][0-9]*$').hasMatch(gid)) {
      skipReason = '需要隔离 API/PG 与专用 TEST_GROUP_ID';
      return;
    }
    if (!ApiTestConfig.isDualConfigured) {
      skipReason = '需要双账号（B 用于建群成员集合）';
      return;
    }
    if (!ApiTestConfig.allowBusinessWrites) {
      skipReason = '建群写入需要 TEST_ALLOW_API_WRITES=true';
      return;
    }
    if ((Platform.environment['IMBOY_SOLIDIFIED_KEY'] ?? '').isEmpty) {
      skipReason = 'WS 签名需要 IMBOY_SOLIDIFIED_KEY';
      return;
    }
    final respA = await clientA.login(
      account: ApiTestConfig.testPhone,
      password: ApiTestConfig.testPassword,
    );
    if (respA['code'] != 0) {
      skipReason = 'A 登录失败';
      return;
    }
    uidA = clientA.currentUid ?? '';
    if (uidA != expectedUidA) {
      skipReason = 'A 登录 UID 与 TEST_EXPECTED_UID_A 不一致';
      return;
    }
    final clientB = ApiTestClient(baseUrl: ApiTestConfig.apiBaseUrl);
    try {
      final respB = await clientB.login(
        account: ApiTestConfig.testPhone2,
        password: ApiTestConfig.testPassword2,
        type: loginType2,
      );
      ApiAssert.success(respB, context: 'B login');
      uidB = clientB.currentUid ?? '';
      expect(uidB, expectedUidB);
      final detail = await clientB.get(
        '/api/v1/group/detail',
        queryParameters: {'gid': gid},
      );
      ApiAssert.success(detail, context: 'B group/detail');
      final group = detail['payload'] as Map<String, dynamic>;
      expect('${group['owner_uid']}', uidA);
      expect('${group['e2ee_mode']}', '1');
    } finally {
      clientB.close();
    }
    ready = true;
  });

  tearDownAll(() => clientA.close());

  /// 与 App 端 WebSocketService._dispatchFramePayload 同一解码策略：
  /// imboy.v2 子协议连接上，服务端同步回执（policy_violation/SERVER_ACK
  /// 等）的载荷是 protobuf，投递管道帧是 JSON 原文。此前测试只做
  /// utf8.decode，protobuf 字节抛 FormatException 被 catch(_){} 静默
  /// 吞掉——表现为「下行 0 帧」假象（DF-08-1/DF-08-2 ACK 均受累）。
  String? payloadToText(Uint8List payload) {
    if (payload.isNotEmpty && payload.first == 0x7B /* '{' */ ) {
      return utf8.decode(payload, allowMalformed: true);
    }
    final pbMap = ImboyPbCodec.tryDecode(payload);
    if (pbMap != null) return jsonEncode(pbMap);
    try {
      return utf8.decode(payload, allowMalformed: false);
    } on FormatException {
      return null;
    }
  }

  /// 等待下一帧匹配 [match]（15 秒超时），返回原始帧 map。
  Future<Map<String, dynamic>> waitForFrame(
    WebSocket ws,
    bool Function(Map<String, dynamic>) match, {
    List<String>? inbound,
  }) async {
    final completer = Completer<Map<String, dynamic>>();
    late final StreamSubscription<dynamic> sub;
    sub = ws.listen(
      (data) {
        try {
          final decoded = data is List<int>
              ? ImboyFrame.tryDecode(Uint8List.fromList(data))
              : null;
          final text = data is String
              ? data
              : decoded == null
              ? null
              : payloadToText(decoded.frame.payload);
          if (text == null) return;
          inbound?.add(text);
          final msg = jsonDecode(text);
          if (msg is Map && match(msg.cast<String, dynamic>())) {
            if (!completer.isCompleted) {
              completer.complete(msg.cast<String, dynamic>());
            }
          }
        } catch (_) {}
      },
      onError: (Object e) {
        if (!completer.isCompleted) completer.completeError(e);
      },
      onDone: () {
        if (!completer.isCompleted) {
          completer.completeError(StateError('WS 提前关闭，入站帧=$inbound'));
        }
      },
    );
    try {
      return await completer.future.timeout(const Duration(seconds: 15));
    } on TimeoutException {
      throw TimeoutException('15 秒内未等到匹配帧，入站帧=$inbound');
    } finally {
      await sub.cancel();
    }
  }

  test('DF-08-1 明文群消息被本地 required 策略 fail-closed 拒收', () async {
    if (!ready) return markTestSkipped(skipReason);

    final ws = await _connect(clientA);
    try {
      final ts = DateTime.now().millisecondsSinceEpoch;
      final msgId = 'demoflow-plain-$ts';
      final mark = '$_msgPrefix-PLAIN-$ts';
      ws.add(
        _c2gFrame({
          'id': msgId,
          'type': 'C2G',
          'msg_type': 'text',
          'from': uidA,
          'to': gid,
          'created_at': DateTime.now().millisecondsSinceEpoch,
          'payload': {'text': mark},
        }),
      );
      final inbound = <String>[];
      final frame = await waitForFrame(
        ws,
        (m) => '${m['action'] ?? ''}' == 'policy_violation',
        inbound: inbound,
      );
      final reason =
          '${((frame['payload'] ?? const <String, dynamic>{}) as Map<String, dynamic>)['reason'] ?? ''}';
      expect(reason, 'encrypted_message_required');
    } finally {
      await ws.close();
    }
  });

  test('DF-08-2 Megolm 群消息经 WS 取得服务端 ACK 并归档回读', () async {
    if (!ready) return markTestSkipped(skipReason);

    // DF-08-1 的 WS 关闭后服务端仍短暂视为同设备在线（单设备策略会踢新连接），
    // 等待旧连接完全释放后再建立新连接。
    await Future<void>.delayed(const Duration(seconds: 3));
    final ws = await _connect(clientA);
    try {
      final ts = DateTime.now().millisecondsSinceEpoch;
      final msgId = 'demoflow-cipher-$ts';
      final cipherMark = '$_msgPrefix-CIPHER-$ts';
      await VodozemacInit.ensure();
      final session = vod.GroupSession();
      final ciphertext = session.encrypt(cipherMark);
      ws.add(
        _c2gFrame({
          'id': msgId,
          'type': 'C2G',
          'msg_type': 'text',
          'from': uidA,
          'to': gid,
          'created_at': ts,
          'e2ee': {
            'e2ee_suite': 'MEGOLM.V1',
            'session_id': session.sessionId,
            'gid': gid,
          },
          'payload': ciphertext,
        }),
      );

      final inbound = <String>[];
      final ack = await waitForFrame(ws, (frame) {
        return frame['type'] == 'C2G_SERVER_ACK' &&
            (frame['in_reply_to'] ?? frame['id']) == msgId;
      }, inbound: inbound);
      expect(ack['conv_seq'], isA<int>());

      expect(
        await _waitForArchivedMsgId(msgId),
        msgId,
        reason:
            '服务端 msg_c2g 表应包含刚发送的密文消息归档行'
            '（msgId=$msgId）',
      );
      final page = await clientA.get(
        '/api/v1/group/msg_page',
        queryParameters: {'gid': gid, 'page': 1, 'size': 20},
      );
      ApiAssert.success(page, context: 'group/msg_page');
      final pagePayload =
          (page['payload'] ?? const <String, dynamic>{})
              as Map<String, dynamic>;
      final pageList = pagePayload['list'] as List;
      expect(
        pageList.whereType<Map<String, dynamic>>().map(
          (row) => '${row['msg_id']}',
        ),
        contains(msgId),
      );
    } finally {
      await ws.close();
    }
  });
}
