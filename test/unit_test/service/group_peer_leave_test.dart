import 'package:dio/dio.dart';
import 'package:imboy/component/http/http_response.dart';
import 'package:imboy/component/http/http_transformer.dart';
import 'package:imboy/service/account_preferences.dart';
import 'package:imboy/store/api/group_member_api.dart';
import 'package:imboy/store/repository/group_member_repo_sqlite.dart';
import "package:imboy/service/group_peer_leave.dart";
import "package:imboy/store/repository/group_journal_tenure.dart";
import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/config/const.dart';
import 'package:imboy/service/message_s2c.dart';
import 'package:imboy/service/sqlite.dart';
import 'package:imboy/service/storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

class _PageApi extends GroupMemberApi {
  _PageApi(this.items);
  final List<Map<String, dynamic>> items;
  @override
  Future<IMBoyHttpResponse> get(
    String uri, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
    HttpTransformer? httpTransformer,
  }) async => IMBoyHttpResponse.success({'list': items, 'total': items.length});
}

void main() {
  late Database db;
  setUp(() async {
    SharedPreferences.setMockInitialValues({Keys.currentUid: '7'});
    await StorageService.init();
    sqfliteFfiInit();
    db = await databaseFactoryFfi.openDatabase(inMemoryDatabasePath);
    SqliteService.setDbForTest(db);
  });
  tearDown(() async {
    SqliteService.setDbForTest(null);
    await db.close();
    await StorageService.to.remove(Keys.currentUid);
  });

  test('peer leave without durable storage stays pending on retry', () async {
    final frame = <String, dynamic>{
      'id': 's2cnotice:test-peer-leave',
      'type': 'S2C',
      'action': 'group_member_leave',
      'from': '8',
      'to': '7',
      'payload': {
        'gid': '42',
        'leave_uid': '8',
        'leave_epoch': '1',
        'leave_version': '2',
      },
    };
    for (var n = 0; n < 2; n++) {
      await expectLater(
        MessageS2CService.switchS2C(frame, propagateErrors: true),
        throwsA(isA<DatabaseException>()),
      );
    }
  });

  group('verified leave', () {
    setUp(() async {
      await db.execute(
        'CREATE TABLE "group" (id INTEGER PRIMARY KEY, owner_uid INTEGER, member_count INTEGER)',
      );
      await db.execute('INSERT INTO "group" VALUES (42,7,2)');
      await db.execute(
        'CREATE TABLE group_member (id INTEGER PRIMARY KEY,group_id INTEGER,user_id INTEGER,role INTEGER,status INTEGER)',
      );
      await db.execute(
        'INSERT INTO group_member VALUES (1,42,7,4,1),(2,42,8,1,1)',
      );
    });

    Future<bool> apply({
      Future<String?> Function()? verify,
      bool Function()? current,
      String version = '2',
    }) => GroupPeerLeave.apply(
      uid: '7',
      gid: '42',
      actor: '8',
      epoch: '1',
      version: version,
      isCurrent: current ?? () => true,
      verify: verify ?? () async => '1',
    );

    Future<void> check(int rows, int count) async {
      expect(await db.query('group_member'), hasLength(rows));
      expect((await db.query('"group"')).single['member_count'], count);
      expect(
        (await db.query('group_member', where: 'user_id=7')).single['role'],
        4,
      );
    }

    test('independently cached member is removed before group sync', () async {
      await db.execute('DELETE FROM "group"');
      expect(await apply(), isTrue);
      expect(await apply(), isFalse);
      expect((await db.query('group_member')).single['user_id'], 7);
    });

    test('replay after rejoin does not delete the new row', () async {
      expect(await apply(), isTrue);
      await check(1, 1);
      expect(await apply(), isFalse);
      await db.execute('INSERT INTO group_member VALUES (3,42,8,1,1)');
      await db.execute('UPDATE "group" SET member_count=2');
      expect(await apply(), isFalse);
      await check(2, 2);
      expect(await apply(version: '4'), isTrue);
      await check(1, 1);
    });

    test('superseded, invalid and failed checks never mutate', () async {
      expect(await apply(verify: () async => null), isFalse);
      await expectLater(apply(verify: () async => '0'), throwsFormatException);
      await expectLater(
        apply(verify: () async => throw StateError('503')),
        throwsStateError,
      );
      await check(2, 2);
    });

    test('membership drift during verification requires fresh proof', () async {
      await expectLater(
        apply(
          verify: () async {
            await db.execute('UPDATE group_member SET id=3 WHERE user_id=8');
            return '1';
          },
        ),
        throwsStateError,
      );
      await check(2, 2);
      expect(await apply(), isTrue);
    });

    test('account switch before write rejects', () async {
      var current = true;
      await expectLater(
        apply(
          current: () => current,
          verify: () async {
            current = false;
            return '1';
          },
        ),
        throwsStateError,
      );
      await check(2, 2);
    });

    test('recipient generation must match', () async {
      await db.transaction(
        (txn) => GroupJournalTenureStore.record(
          txn,
          '7',
          '42',
          GroupJournalTenureStore.parse('1', '3'),
        ),
      );
      expect(await apply(), isFalse);
      await expectLater(apply(verify: () async => '5'), throwsStateError);
      await check(2, 2);
      expect(await apply(verify: () async => '3'), isTrue);
    });

    test('count failure rolls back deletion and watermark', () async {
      await db.execute(
        'CREATE TRIGGER fail BEFORE UPDATE ON "group" BEGIN SELECT RAISE(ABORT, "write failure"); END',
      );
      await expectLater(apply(), throwsA(isA<DatabaseException>()));
      await check(2, 2);
      await db.execute('DROP TRIGGER fail');
      expect(await apply(), isTrue);
      await check(1, 1);
    });

    test(
      'whole page rejected before display and inside save on late leave',
      () async {
        final owner = AccountPreferences.capture();
        final rows = <Map<String, dynamic>>[
          {'id': 3, 'group_id': '42', 'user_id': '9'},
          {'id': 2, 'group_id': '42', 'user_id': '8'},
        ];
        final api = _PageApi(rows);
        expect(await api.page(gid: '42'), isNotNull);
        expect(await apply(), isTrue);
        expect(await api.page(gid: '42'), isNull);
        await expectLater(
          api.page(gid: '42', strict: true),
          throwsFormatException,
        );
        final repo = GroupMemberRepo();
        await expectLater(
          repo.savePage(owner, '42', rows),
          throwsFormatException,
        );
        for (final v in ['1', '2']) {
          rows.last.addAll({
            'journal_member_epoch': '1',
            'journal_member_version': v,
          });
          expect(await api.page(gid: '42'), isNull);
          await expectLater(repo.savePage(owner, '42', rows), throwsStateError);
        }
        await check(1, 1);
        rows.last['journal_member_version'] = '3';
        expect(await api.page(gid: '42', strict: true), isNotNull);
        for (final col
            in GroupMemberRepo.defaultColumns
                .skip(3)
                .where((c) => c != 'role' && c != 'status')) {
          await db.execute('ALTER TABLE group_member ADD COLUMN $col');
        }
        expect((await repo.savePage(owner, '42', rows)).last.userId, '8');
        await check(3, 1);
      },
    );

    test('another account or group does not inherit the watermark', () async {
      expect(await apply(), isTrue);
      final row = <String, dynamic>{'group_id': '42', 'user_id': '8'};
      await db.transaction(
        (txn) => GroupPeerLeave.checkPage(txn, '9', '42', [row]),
      );
      row['group_id'] = '43';
      expect(await _PageApi([row]).page(gid: '43'), isNotNull);
      expect(await _PageApi([row]).page(gid: '42'), isNull);
    });

    test('group owner cannot be removed', () async {
      await db.execute('UPDATE "group" SET owner_uid=8');
      await expectLater(apply(), throwsStateError);
      await check(2, 2);
    });
  });
}
