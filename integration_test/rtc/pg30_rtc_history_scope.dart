// Test-only owned storage and pre-exit receipt for the PG30 restart leg.
import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/component/helper/datetime.dart';
import 'package:imboy/config/env.dart';
import 'package:imboy/config/init.dart' show AppInitializer;
import 'package:imboy/page/chat/p2p_call_screen/p2p_call_constants.dart';
import 'package:imboy/service/message_type_constants.dart';
import 'package:imboy/service/sqlite.dart';
import 'package:imboy/store/repository/user_repo_local.dart';

import '../enterprise/macos_storage_isolation.dart';
import '../flows/test_utils.dart' show FlowConfig;
import 'rtc_e2e_helpers.dart';

const _storageTag = String.fromEnvironment('PG30_RTC_HISTORY_STORAGE_TAG');
const _apiOverride = String.fromEnvironment('API_BASE_URL_OVERRIDE');
const _wsOverride = String.fromEnvironment('WS_URL_OVERRIDE');
int? _windowStart;

Future<void> preparePg30RtcHistoryScope(
  WidgetTester tester, {
  required String calleeCase,
}) async {
  if (_storageTag.isEmpty) return;

  final api = Uri.tryParse(_apiOverride);
  final ws = Uri.tryParse(_wsOverride);
  expect(
    (Platform.isAndroid || Platform.isMacOS) &&
        lkRtcStrict &&
        lkRtcRunEnabled &&
        calleeCase == 'accept' &&
        FlowConfig.appEnv == 'local' &&
        FlowConfig.allowBusinessWrites &&
        FlowConfig.testPhone.isNotEmpty &&
        FlowConfig.testPassword.isNotEmpty &&
        const bool.fromEnvironment('IMBOY_TEST_ISOLATED') &&
        const bool.fromEnvironment('IMBOY_ANDROID_QA_BUILD') &&
        const bool.fromEnvironment('IMBOY_LOCAL_EXTERNAL_SERVICES_DISABLED') &&
        !const bool.fromEnvironment('PG30_RTC_ISOLATED_LOGIN_STORAGE') &&
        const String.fromEnvironment('TEST_TOKEN').isEmpty,
    isTrue,
    reason: 'RTC history requires a strict isolated native password login',
  );
  expect(
    api != null &&
        ws != null &&
        api.scheme == 'http' &&
        api.host == '127.0.0.1' &&
        api.userInfo.isEmpty &&
        api.hasPort &&
        ws.scheme == 'ws' &&
        ws.userInfo.isEmpty &&
        ws.host == api.host &&
        ws.port == api.port &&
        ws.path == '/api/v1/ws' &&
        FlowConfig.apiBaseUrl == _apiOverride,
    isTrue,
    reason: 'RTC history requires matching explicit loopback API and WS',
  );

  final root = await tester.runAsync(
    () => isolateH2NativeStorage(_storageTag, lkExpectedUid, restore: false),
  );
  expect(root != null, isTrue, reason: 'create owned RTC history storage');
  addTearDown(() async {
    try {
      await tester.pumpWidget(const SizedBox.shrink());
    } finally {
      await tester.runAsync(() async {
        try {
          await AppInitializer.dispose();
        } finally {
          await SqliteService.to.close();
        }
      });
    }
  });
}

void verifyPg30RtcHistoryEndpoint() {
  if (_storageTag.isEmpty) return;
  expect(
    Uri.tryParse(Env().apiBaseUrl)?.origin == Uri.parse(_apiOverride).origin &&
        Uri.tryParse(Env.effectiveWsUrl ?? '') == Uri.parse(_wsOverride) &&
        UserRepoLocal.to.lastLoginAccount == FlowConfig.testPhone,
    isTrue,
    reason: 'the running app must use the isolated endpoint and owned account',
  );
  _windowStart = DateTimeHelper.millisecond();
}

Future<void> recordPg30RtcHistoryReceipt(
  WidgetTester tester, {
  required String callId,
  required bool caller,
}) async {
  if (_storageTag.isEmpty) return;

  Map<String, Object>? receipt;
  final ready = await pollUntil(
    () async {
      receipt = await tester.runAsync<Map<String, Object>?>(
        () => _readReceipt(callId, caller),
      );
      if (tester.takeException() != null) {
        fail('unable to validate the stored call receipt');
      }
      return receipt != null;
    },
    tester: tester,
    timeout: const Duration(seconds: 10),
  );
  expect(ready, isTrue, reason: 'persist the completed connected call first');
  flowLog('PG30_RTC_HISTORY_CAPTURE ${jsonEncode(receipt)}');
}

Future<Map<String, Object>?> _readReceipt(String callId, bool caller) async {
  final db = await SqliteService.to.db;
  if (db == null) return null;
  final rows = await db.query(
    'msg_c2c',
    columns: [
      'auto_id',
      'from_id',
      'to_id',
      'is_author',
      'msg_type',
      'payload',
    ],
    where: 'id = ?',
    whereArgs: [callId],
  );
  if (rows.isEmpty) return null;
  expect(rows.length, 1, reason: 'exactly one stored call row');
  final row = rows.single;
  final autoId = row['auto_id'];
  final rawPayload = row['payload'];
  if (autoId is! int || autoId <= 0 || rawPayload is! String) {
    fail('stored call row lacks identity or raw payload');
  }
  final payload = _decodePayload(rawPayload);
  final start = payload['start_at'];
  final end = payload['end_at'];
  if (payload['state'] != CallStateCode.connected || end == 0) return null;

  final media = lkMedia == 'audio' ? 'audio' : 'video';
  final messageType = media == 'audio'
      ? MessageType.webrtcAudio
      : MessageType.webrtcVideo;
  expect(
    row['from_id'].toString() == (caller ? lkExpectedUid : lkPeerUid) &&
        row['to_id'].toString() == (caller ? lkPeerUid : lkExpectedUid) &&
        row['is_author'] == (caller ? 1 : 0) &&
        row['msg_type'] == messageType &&
        payload['peer_id'].toString() == lkPeerUid &&
        payload['media'] == media &&
        payload['msg_type'] == messageType,
    isTrue,
    reason: 'call row belongs to the expected participants and media',
  );
  final observedAt = DateTimeHelper.millisecond();
  expect(
    start is int &&
        end is int &&
        start >= _windowStart! &&
        start < end &&
        end <= observedAt,
    isTrue,
    reason: 'call row has a real connected interval inside the run',
  );
  return {
    'role': caller ? 'caller' : 'callee',
    'call_sha256': sha256.convert(utf8.encode(callId)).toString(),
    'prior_pid': pid,
    'prior_row_id': autoId,
    'prior_hash': sha256.convert(utf8.encode(rawPayload)).toString(),
    'not_before_ms': _windowStart!,
    'not_after_ms': observedAt,
  };
}

Map<String, dynamic> _decodePayload(String raw) {
  try {
    final payload = jsonDecode(raw);
    if (payload is Map<String, dynamic>) return payload;
  } on FormatException {
    // Do not include the raw payload in failure output.
  }
  fail('stored call payload must be a JSON object');
}
