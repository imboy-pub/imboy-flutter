import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/store/repository/group_journal_tenure.dart';
import 'package:imboy/store/repository/group_member_repo_sqlite.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  test(
    'WAL group roles reject an older tenure and deduplicate revisions',
    () async {
      sqfliteFfiInit();
      final db = await databaseFactoryFfi.openDatabase(inMemoryDatabasePath);
      addTearDown(db.close);
      await db.execute(
        'CREATE TABLE group_member (group_id TEXT, user_id TEXT, role INTEGER, status INTEGER)',
      );
      await db.execute("INSERT INTO group_member VALUES ('10', '100', 1, 1)");
      final active = GroupJournalTenureStore.parse('1', '2');
      final stale = GroupJournalTenureStore.parse('1', '1');
      await db.transaction(
        (txn) => GroupJournalTenureStore.record(txn, '100', '10', active),
      );

      Future<bool> apply(GroupJournalTenure tenure, int revision, int role) =>
          db.transaction(
            (txn) => GroupMemberRepo.applyJournalRole(
              txn,
              owner: '100',
              group: '10',
              member: '100',
              recipientTenure: tenure,
              subjectTenure: tenure,
              revision: BigInt.from(revision),
              role: role,
            ),
          );

      expect(await apply(stale, 9, 5), isFalse);
      expect(await apply(active, 3, 3), isTrue);
      expect(await apply(active, 3, 5), isFalse);
      expect((await db.query('group_member')).single['role'], 3);
    },
  );
}
