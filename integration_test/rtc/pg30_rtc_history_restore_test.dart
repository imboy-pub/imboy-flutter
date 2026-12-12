// Run after a real connected call has ended and its app process has exited.
// The call process must use the same owned H2 storage tag and leave it intact.
// On Android the runner must preserve app data across both invocations.
import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart' show debugPrintSynchronously;
import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/page/chat/p2p_call_screen/p2p_call_constants.dart';
import 'package:imboy/service/message_type_constants.dart';
import 'package:imboy/service/sqlite.dart';
import 'package:imboy/store/model/workspace_model.dart' show EntityId;
import 'package:integration_test/integration_test.dart';

import '../chat/support/c2c_journey_support.dart';

const _storageTag = String.fromEnvironment('PG30_RTC_HISTORY_STORAGE_TAG');
const EntityId _uid = String.fromEnvironment('TEST_EXPECTED_UID');
const EntityId _peerUid = String.fromEnvironment('PG30_RTC_HISTORY_PEER_UID');
const _callId = String.fromEnvironment('PG30_RTC_HISTORY_CALL_ID');
const _role = String.fromEnvironment('PG30_RTC_HISTORY_ROLE');
const _media = String.fromEnvironment('LK_RTC_MEDIA');
const _priorPid = int.fromEnvironment('PG30_RTC_HISTORY_PRIOR_PID');
const _notBefore = int.fromEnvironment('PG30_RTC_HISTORY_NOT_BEFORE_MS');
const _notAfter = int.fromEnvironment('PG30_RTC_HISTORY_NOT_AFTER_MS');
const _priorRowId = int.fromEnvironment('PG30_RTC_HISTORY_PRIOR_ROW_ID');
const _priorPayloadHash = String.fromEnvironment('PG30_RTC_HISTORY_PRIOR_HASH');

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('PG30 RTC connected call survives app restart', (tester) async {
    final uidPattern = RegExp(r'^[1-9][0-9]{0,19}$');
    expect(
      uidPattern.hasMatch(_uid) &&
          uidPattern.hasMatch(_peerUid) &&
          _uid != _peerUid,
      isTrue,
      reason: 'provide the two distinct isolated fixture account IDs',
    );
    expect(
      RegExp(r'^[A-Za-z0-9_-]{1,64}$').hasMatch(_callId),
      isTrue,
      reason: 'provide the exact call ID observed in the completed call',
    );
    expect(_role == 'caller' || _role == 'callee', isTrue);
    expect(_media == 'audio' || _media == 'video', isTrue);
    expect(
      _priorPid > 0 && pid != _priorPid,
      isTrue,
      reason: 'run in a different app process after the call process exits',
    );
    expect(_notBefore > 0 && _notAfter > _notBefore, isTrue);

    expect(
      _priorRowId > 0 && RegExp(r'^[a-f0-9]{64}$').hasMatch(_priorPayloadHash),
      isTrue,
      reason: 'provide the row identity and payload digest from before exit',
    );

    await restoreOwnedChat(tester, _storageTag, _uid);
    expect(await tester.runAsync(_verifyHistory), isTrue);
    debugPrintSynchronously('PG30_RTC_HISTORY_RESTORE_PASS role=$_role');
  });
}

Future<bool> _verifyHistory() async {
  final db = await SqliteService.to.db;
  expect(db != null, isTrue, reason: 'open restored account SQLCipher store');
  final rows = await db!.query(
    'msg_c2c',
    columns: [
      'auto_id',
      'msg_type',
      'from_id',
      'to_id',
      'is_author',
      'payload',
    ],
    where: 'id = ?',
    whereArgs: [_callId],
  );
  expect(rows.length, 1, reason: 'exactly one row for the specified call ID');

  final row = rows.single;
  final caller = _role == 'caller';
  final messageType = _media == 'video'
      ? MessageType.webrtcVideo
      : MessageType.webrtcAudio;
  expect(
    row['auto_id'] == _priorRowId &&
        row['from_id'].toString() == (caller ? _uid : _peerUid) &&
        row['to_id'].toString() == (caller ? _peerUid : _uid) &&
        row['is_author'] == (caller ? 1 : 0),
    isTrue,
    reason: 'row identity, participants and direction match the original call',
  );
  expect(row['msg_type'] == messageType, isTrue);
  final rawPayload = row['payload'];
  expect(
    rawPayload is String &&
        sha256.convert(utf8.encode(rawPayload)).toString() == _priorPayloadHash,
    isTrue,
    reason: 'the persisted payload matches the pre-restart digest',
  );
  final payload = _decodePayload(rawPayload);
  expect(
    payload['peer_id'].toString() == _peerUid &&
        payload['media'] == _media &&
        payload['msg_type'] == messageType &&
        payload['state'] == CallStateCode.connected,
    isTrue,
    reason: 'stored payload matches the peer and completed connected call',
  );

  final start = payload['start_at'];
  final end = payload['end_at'];
  expect(
    start is int &&
        end is int &&
        start >= _notBefore &&
        start < end &&
        end <= _notAfter,
    isTrue,
    reason: 'record has a positive duration within the real call window',
  );
  return true;
}

Map<String, dynamic> _decodePayload(Object? value) {
  try {
    final payload = value is String ? jsonDecode(value) : null;
    if (payload is Map<String, dynamic>) return payload;
  } on FormatException {
    // Failed parse must not expose the stored payload in a test log.
  }
  fail('call history payload must be a JSON object');
}
