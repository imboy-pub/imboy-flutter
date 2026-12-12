@TestOn('chrome')
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/service/message_s2c.dart';
import 'package:imboy/service/sqlite.dart';
import 'package:imboy/store/repository/message_repo_sqlite.dart';

import 'web_personal_history_chrome_support.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final harness = WebPersonalHistoryChromeHarness();
  setUpAll(harness.setUpAll);
  setUp(harness.setUp);

  test('WAL group dissolution clears the browser account database', () async {
    const group = 301;
    await harness.db.insert('group', {
      'id': group,
      'owner_uid': 100,
      'creator_uid': 100,
      'created_at': 1,
    });
    await MessageS2CService.switchS2C({
      'msg_id': 's2cnotice:web-dissolution',
      'type': 'S2C',
      'action': 'group_dissolve',
      'from': '100',
      'to': harness.uid,
      'payload': {'gid': group, 'group_terminal_epoch': 1},
    }, propagateErrors: true);
    expect(
      await harness.db.query('group', where: 'id = ?', whereArgs: [group]),
      isEmpty,
    );
    await SqliteService.to.close();
    final reopened = (await SqliteService.to.db)!;
    expect(
      await reopened.query('group', where: 'id = ?', whereArgs: [group]),
      isEmpty,
    );
    await SqliteService.to.close();
  });

  test(
    'aborted group cleanup stays pending and the same WAL ID can retry',
    () async {
      const group = 302;
      const noticeId = 's2cnotice:web-dissolution-retry';
      await harness.db.insert('group', {
        'id': group,
        'owner_uid': 100,
        'creator_uid': 100,
        'created_at': 1,
      });
      await harness.db.insert('group_member', {
        'id': group,
        'group_id': group,
        'user_id': 100,
        'created_at': 1,
      });
      await harness.db.execute(
        'CREATE TRIGGER reject_pg30_group_cleanup BEFORE DELETE ON "group" '
        'WHEN OLD.id = $group BEGIN '
        "SELECT RAISE(ABORT, 'test group cleanup failure'); END",
      );

      final repository = MessageRepo(
        tableName: MessageRepo.getTableName('C2C'),
      );
      Future<List<String>?> replay() => repository.batchInsertOfflineMessages(
        [
          {
            'msg_id': noticeId,
            'type': 'S2C',
            'action': 'group_dissolve',
            'from': '100',
            'to': harness.uid,
            'payload': {'gid': group, 'group_terminal_epoch': 1},
          },
        ],
        onS2CMessage: (frame) =>
            MessageS2CService.switchS2C(frame, propagateErrors: true),
      );

      expect(await replay(), isEmpty);
      expect(
        await harness.db.query('group', where: 'id = ?', whereArgs: [group]),
        hasLength(1),
      );
      expect(
        await harness.db.query(
          'group_member',
          where: 'group_id = ?',
          whereArgs: [group],
        ),
        hasLength(1),
      );
      await harness.db.execute('DROP TRIGGER reject_pg30_group_cleanup');
      expect(await replay(), [noticeId]);
      await SqliteService.to.close();
      final reopened = (await SqliteService.to.db)!;
      expect(
        await reopened.query('group', where: 'id = ?', whereArgs: [group]),
        isEmpty,
      );
      expect(
        await reopened.query(
          'group_member',
          where: 'group_id = ?',
          whereArgs: [group],
        ),
        isEmpty,
      );
      await SqliteService.to.close();
    },
  );
}
