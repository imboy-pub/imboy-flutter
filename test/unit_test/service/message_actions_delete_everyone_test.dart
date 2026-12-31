import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/config/const.dart';
import 'package:imboy/modules/messaging/application/messaging_facade.dart';
import 'package:imboy/modules/messaging/domain/message_models.dart';
import 'package:imboy/modules/messaging/infrastructure/message_service_adapter.dart';
import 'package:imboy/service/message.dart';
import 'package:imboy/service/storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_sqlcipher/sqflite.dart' show Transaction;

class _Rows extends Fake implements MessageRepo {
  MessageModel? row;
  Future<void> Function()? onRead;

  @override
  Future<MessageModel?> find(
    String id, {
    Transaction? txn,
    bool includeConversationSequence = false,
  }) async {
    expect(id, 'original');
    expect(includeConversationSequence, isTrue);
    await onRead?.call();
    return row;
  }
}

class _Service extends Fake implements MessageService {
  final rows = _Rows();

  @override
  MessageRepo getMessageRepo(String type) {
    expect(type, anyOf('C2C', 'C2G'));
    return rows;
  }
}

MessageModel _original([String type = 'C2C']) => MessageModel(
  'original',
  autoId: 1,
  type: type,
  status: IMBoyMessageStatus.sent,
  fromId: '100',
  toId: '200',
  payload: {'uri': 'synthetic'},
  isAuthor: 1,
  conversationUk3: '${type}_100_200',
  msgType: 'image',
  createdAt: DateTime.now()
      .subtract(const Duration(hours: 1))
      .millisecondsSinceEpoch,
  convSeq: 7,
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late _Service service;
  late MessagingFacade facade;
  final writes = <String>[];
  bool accepted = true;
  bool switchDuringSend = false;
  Future<void> changeAccount() async {
    await StorageService.to.setString(Keys.currentUid, '101');
  }

  setUp(() async {
    SharedPreferences.setMockInitialValues({Keys.currentUid: '100'});
    await StorageService.init();
    service = _Service();
    writes.clear();
    accepted = true;
    switchDuringSend = false;
    facade = MessagingFacade(
      adapter: MessageServiceAdapter(
        service: service,
        sendDeletion:
            ({
              required type,
              required peerId,
              required messageId,
              required uid,
              required isCurrent,
            }) async {
              expect(isCurrent(), isTrue);
              writes.add('$type/$uid/$peerId/$messageId');
              if (switchDuringSend) {
                await changeAccount();
                expect(isCurrent(), isFalse);
              }
              return accepted;
            },
      ),
    );
  });

  Future<bool> send([String type = 'C2C', String peer = '200']) =>
      facade.sendDeleteForEveryone('original', type, peer);

  for (final type in ['C2C', 'C2G']) {
    test(
      '$type older than revoke window writes one delete and leaves original intact',
      () async {
        final row = _original(type);
        service.rows.row = row;
        expect(await send(type), isTrue);
        expect(writes, ['$type/100/200/original']);
        expect(row.status, IMBoyMessageStatus.sent);
        expect(row.payload, {'uri': 'synthetic'});
      },
    );
  }

  test(
    'missing, stale, unconfirmed or unsupported originals never dispatch',
    () async {
      for (final row in <MessageModel?>[
        null,
        _original()..id = 'other',
        _original()..fromId = '999',
        _original()..isAuthor = 0,
        _original()..toId = '999',
        _original()..type = 'C2G',
        _original()..msgType = 'custom',
        _original()..action = 'message_revoke',
        _original()..status = IMBoyMessageStatus.error,
        _original()..status = IMBoyMessageStatus.sending,
        _original()..status = IMBoyMessageStatus.pendingRetry,
        _original()..status = IMBoyMessageStatus.myRevoked,
        _original()..status = null,
        _original()..convSeq = null,
        _original()..conversationUk3 = 'organization_direct:200',
        _original()..payload = {'conversation_kind': 'organization_direct'},
        _original()..payload = {'attachment_descriptor': <String, dynamic>{}},
        _original()..payload = 'ciphertext',
        _original()..e2ee = {'meta_version': 3},
      ]) {
        service.rows.row = row;
        expect(await send(), isFalse);
      }
      expect(await send('S2C'), isFalse);
      expect(await send('C2C', '100'), isFalse);
      expect(await send('C2C', '00200'), isFalse);
      expect(writes, isEmpty);
    },
  );

  test(
    'transport refusal never falls back to revoke or local deletion',
    () async {
      service.rows.row = _original()..status = IMBoyMessageStatus.delivered;
      accepted = false;
      expect(await send(), isFalse);
      expect(writes, hasLength(1));
      expect(service.rows.row!.status, IMBoyMessageStatus.delivered);
    },
  );

  test('account switch during lookup prevents dispatch', () async {
    service.rows.row = _original();
    service.rows.onRead = changeAccount;
    expect(await send(), isFalse);
    expect(writes, isEmpty);
  });

  test('account switch during transport invalidates completion', () async {
    service.rows.row = _original()..status = IMBoyMessageStatus.seen;
    switchDuringSend = true;
    expect(await send(), isFalse);
    expect(writes, hasLength(1));
  });
}
