import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/service/sqlite.dart';
import 'package:imboy/store/repository/group_repo_sqlite.dart';
import 'package:imboy/store/repository/group_member_repo_sqlite.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  test('group repository round trips precise identities', () async {
    sqfliteFfiInit();
    final db = await databaseFactoryFfi.openDatabase(inMemoryDatabasePath);
    SqliteService.setDbForTest(db);
    addTearDown(() async {
      SqliteService.setDbForTest(null);
      await db.close();
    });
    await db.execute('''CREATE TABLE "group" (
      id INTEGER PRIMARY KEY, type INTEGER, join_limit INTEGER,
      content_limit INTEGER, owner_uid INTEGER, creator_uid INTEGER,
      member_max INTEGER, member_count INTEGER, introduction TEXT,
      avatar TEXT, title TEXT, status INTEGER, updated_at INTEGER,
      created_at INTEGER)''');
    final repo = GroupRepo();
    await repo.save('', {
      'id': '9007199254740993',
      'owner_uid': '9007199254740995',
      'creator_uid': '9007199254740997',
      'status': 1,
      'created_at': 1,
    });
    final found = await repo.findById('9007199254740993');
    expect(found?.groupId, '9007199254740993');
    expect(found?.ownerUid, '9007199254740995');
    expect(found?.creatorUid, '9007199254740997');
    await repo.update(found!.groupId, {'member_count': 29});
    final late = await repo.saveDetail(
      found.groupId,
      {'member_count': 30, 'title': 'new title'},
      scope: 'scope-a',
      expectedMemberCount: 30,
      checkSession: () {},
    );
    expect(late?.memberCount, 29);
    expect(late?.title, 'new title');
    expect((await repo.findById(found.groupId))?.memberCount, 29);
    expect((await repo.pageActive()).single.groupId, '9007199254740993');

    await expectLater(
      db.transaction(
        (txn) => repo.update(
          '9007199254740994',
          {'title': 'missing group'},
          txn: txn,
          requireExisting: true,
        ),
      ),
      throwsStateError,
    );
    expect(
      await repo.update('9007199254740994', {
        'future_field': 1,
      }, requireExisting: true),
      0,
    );
    const gid = '9007199254740993';
    final newer = BigInt.parse('9007199254741000');
    final older = newer - BigInt.one;
    Future<bool> apply(
      BigInt? revision,
      String title, {
      String scope = 'scope-a',
    }) => db.transaction(
      (txn) => repo.applyEditNotification(
        txn,
        gid,
        {'title': title, 'avatar': 'fixture', 'introduction': 'snapshot'},
        scope: scope,
        revision: revision,
      ),
    );

    expect(await apply(newer, 'newer'), isTrue);
    expect(await apply(older, 'older'), isFalse);
    expect(await apply(newer, 'duplicate'), isFalse);
    expect(await apply(null, 'legacy queued notice'), isFalse);
    expect((await repo.findById(gid))?.title, 'newer');

    final next = newer + BigInt.one;
    await expectLater(
      db.transaction((txn) async {
        expect(
          await repo.applyEditNotification(
            txn,
            gid,
            {'title': 'rolled back'},
            scope: 'scope-a',
            revision: next,
          ),
          isTrue,
        );
        throw StateError('fixture rollback');
      }),
      throwsStateError,
    );
    expect((await repo.findById(gid))?.title, 'newer');
    expect(await apply(next, 'retried'), isTrue);
    expect((await repo.findById(gid))?.title, 'retried');
    expect(await apply(older, 'other endpoint', scope: 'scope-b'), isTrue);
    expect(await apply(older, 'stale on original endpoint'), isFalse);

    Future<String?> saveDetail(BigInt revision, String title) async =>
        (await repo.saveDetail(
          gid,
          {
            'id': gid,
            'title': title,
            'avatar': '',
            'introduction': '',
            'group_edit_revision': revision.toString(),
          },
          scope: 'scope-a',
          checkSession: () {},
        ))?.title;
    final latest = next + BigInt.one;
    expect(await saveDetail(latest, 'http latest'), 'http latest');
    expect(await saveDetail(older, 'late http'), 'http latest');
    expect(await apply(next, 'late wal'), isFalse);
    expect((await repo.findById(gid))?.title, 'http latest');
  });

  test('member repository preserves large group and user identities', () async {
    sqfliteFfiInit();
    final db = await databaseFactoryFfi.openDatabase(inMemoryDatabasePath);
    SqliteService.setDbForTest(db);
    addTearDown(() async {
      SqliteService.setDbForTest(null);
      await db.close();
    });
    await db.execute(
      '''CREATE TABLE group_member (
      id INTEGER PRIMARY KEY, group_id INTEGER, user_id INTEGER,
      nickname TEXT, avatar TEXT, sign TEXT, account TEXT, invite_code TEXT,
      alias TEXT, description TEXT, role INTEGER, is_join INTEGER, join_mode TEXT,
      status INTEGER, updated_at INTEGER, created_at INTEGER, mute_until INTEGER)''',
    );
    await db.insert('group_member', {
      'id': '9007199254740997',
      'group_id': '9007199254740993',
      'user_id': '9007199254740995',
      'status': 1,
    });
    final repo = GroupMemberRepo();
    final member = await repo.findByUserId(
      '9007199254740993',
      '9007199254740995',
    );
    expect(member?.id, '9007199254740997');
    expect(member?.groupId, '9007199254740993');
    expect(member?.userId, '9007199254740995');
    expect(await repo.groupIdsByUserId('9007199254740995'), [
      '9007199254740993',
    ]);
    await db.insert('group_member', {
      'id': '9007199254740998',
      'group_id': '9007199254740992',
      'user_id': '9007199254740994',
      'status': 1,
    });
    final selected = await repo.page(
      where: '${GroupMemberRepo.groupId} = ?',
      whereArgs: ['9007199254740993'],
    );
    expect(selected.map((member) => member.userId), ['9007199254740995']);
  });
}
