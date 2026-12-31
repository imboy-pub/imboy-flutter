import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/config/const.dart';
import 'package:imboy/page/conversation/conversation_provider.dart';
import 'package:imboy/service/sqlite.dart';
import 'package:imboy/service/storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import '../../../fixtures/sqlite_migration/sqlite_migration_fixtures.dart';
import 'conversation_authority_actions_support.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Database db;

  setUpAll(() async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    await StorageService.init();
    await StorageService.to.setString(Keys.currentUid, authorityTestUid);
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
    db = await openFixtureDatabaseAtVersion(version: 39);
    SqliteService.setDbForTest(db);
  });

  tearDownAll(() async {
    SqliteService.setDbForTest(null);
    await db.close();
  });

  Future<String?> project(
    int peer,
    _FirstContact notifier, {
    String local = '',
  }) async {
    await db.insert('contact', {
      'user_id': authorityTestUid,
      'peer_id': '$peer',
      'nickname': '',
      'remark': local,
      'account': '',
    });
    final conversation = await insertConversationFixture(
      peerId: peer,
      type: 'C2C',
      lastTime: 1000,
    );
    await db.update(
      'conversation',
      {'title': '', 'msg_type': 'file'},
      where: 'id = ?',
      whereArgs: [conversation.id],
    );
    final container = ProviderContainer(
      overrides: [conversationProvider.overrideWith(() => notifier)],
    );
    addTearDown(container.dispose);
    container.listen(conversationProvider, (_, _) {});
    await notifier.applyConversationEvent(conversation);
    await Future<void>.delayed(const Duration(milliseconds: 200));
    return container
        .read(conversationProvider)
        .conversationMap[conversation.uk3]
        ?.resolvedTitle;
  }

  Map<String, dynamic> friend(int peer) => {
    'id': '$peer',
    'is_friend': 1,
    'remark': 'RC22Peer',
  };

  test(
    'revoke projection refreshes cached unread from committed row',
    () async {
      await db.insert('contact', {
        'user_id': authorityTestUid,
        'peer_id': '995118',
        'nickname': '',
        'remark': 'RC22Peer',
        'account': '',
      });
      final row = await insertConversationFixture(
        peerId: 995118,
        type: 'C2C',
        lastTime: 1000,
      );
      final notifier = _FirstContact([friend(995118)]);
      final container = ProviderContainer(
        overrides: [conversationProvider.overrideWith(() => notifier)],
      );
      addTearDown(container.dispose);
      container.listen(conversationProvider, (_, _) {});
      notifier.setConversationRemindLocal(row.uk3, 1);
      await db.update(
        'conversation',
        {'unread_num': 0, 'last_msg_status': 30},
        where: 'id = ?',
        whereArgs: [row.id],
      );
      await notifier.applyConversationEvent(row.copyWith(unreadNum: 1));
      await Future<void>.delayed(const Duration(milliseconds: 200));
      final state = container.read(conversationProvider);
      expect(state.conversationMap[row.uk3]?.unreadNum, 0);
      expect(state.conversationRemind[row.uk3] ?? 0, 0);
    },
  );

  test('first inbound file displays private friend remark before contacts tab opens', () async {
    final notifier = _FirstContact([friend(995012)]);
    expect(await project(995012, notifier), 'RC22Peer');
    expect(notifier.calls, 1);
  });

  test('a local name needs no remote lookup', () async {
    final notifier = _FirstContact([]);
    expect(await project(995013, notifier, local: 'Local'), 'Local');
    expect(notifier.calls, 0);
  });

  test('unrelated and non-friend rows cannot provide a remark', () async {
    expect(
      await project(
        995014,
        _FirstContact([
          friend(995015),
          {...friend(995014), 'is_friend': 0},
        ]),
      ),
      '',
    );
  });

  test('a duplicate match is ambiguous', () async {
    expect(
      await project(995016, _FirstContact([friend(995016), friend(995016)])),
      '',
    );
  });

  test('account transition discards a delayed private remark', () async {
    addTearDown(() async {
      await StorageService.to.setString(Keys.currentUid, authorityTestUid);
    });
    final notifier = _FirstContact([friend(995017)], switchAccount: true);
    expect(await project(995017, notifier), isNull);
    expect(notifier.calls, 1);
    final row = await db.query(
      'conversation',
      columns: ['title'],
      where: 'peer_id = ?',
      whereArgs: ['995017'],
    );
    expect(row.single['title'], '');
  });
}

class _FirstContact extends ConversationNotifier {
  _FirstContact(this.rows, {this.switchAccount = false});
  final List<dynamic> rows;
  final bool switchAccount;
  int calls = 0;

  @override
  Future<List<dynamic>> loadTitleFriends(void Function() check) async {
    check();
    calls++;
    if (switchAccount) {
      await StorageService.to.setString(Keys.currentUid, '995018');
    }
    return rows;
  }
}
