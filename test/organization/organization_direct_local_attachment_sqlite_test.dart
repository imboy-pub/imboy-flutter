// Real live-row write/read boundary before projecting attachment authority.
import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/config/const.dart';
import 'package:imboy/modules/organization/domain/organization_direct_conversation.dart';
import 'package:imboy/modules/organization/infrastructure/organization_direct_message_service.dart';
import 'package:imboy/service/sqlite.dart';
import 'package:imboy/service/storage.dart';
import 'package:imboy/store/model/message_model.dart';
import 'package:imboy/store/repository/message_repo_sqlite.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../fixtures/sqlite_migration/sqlite_migration_fixtures.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const org = '900';
  const conv = '901';
  const uid = '7266418340025468932';
  const peer = '7266418340025468931';
  final uk3 = organizationDirectUk3(org, conv);
  late Database db;
  late MessageRepo repo;
  const service = OrganizationDirectMessageService();

  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await StorageService.init();
    await StorageService.to.setString(Keys.currentUid, uid);
    db = await openFixtureDatabaseAtVersion(version: 45);
    SqliteService.setDbForTest(db);
    repo = MessageRepo(tableName: MessageRepo.c2cTable);
  });
  tearDown(() async {
    await repo.waitForFtsReindexForTest();
    SqliteService.setDbForTest(null);
    await db.close();
  });

  MessageModel incoming(String id, String type, int? seq, {String? key}) =>
      MessageModel(
        id,
        autoId: 0,
        type: 'C2C',
        status: IMBoyMessageStatus.delivered,
        fromId: peer,
        toId: uid,
        payload: {
          'name': 'sample.bin',
          'uri': 'file_1700000000000_abcd/sample.bin',
        },
        isAuthor: 0,
        conversationUk3: key ?? uk3,
        createdAt: 1700000001000,
        msgType: type,
        convSeq: seq,
      );

  OrganizationDirectHistoryMessage? project(MessageModel row) =>
      OrganizationDirectMessageService.localPlainAttachmentHistory(
        row,
        uid: uid,
        organizationId: org,
        conversationId: conv,
      );

  test(
    'real SQLite live file and image retain authority without refresh',
    () async {
      await repo.insert(incoming('file-live', 'file', 1));
      await repo.insert(incoming('image-live', 'image', 2));
      final stored = await db.query('msg_c2c', orderBy: 'auto_id');
      expect(stored.map((r) => r['conv_seq']), [1, 2]);
      final messages = await service.localMessages(uk3);
      expect(messages.map((r) => r.convSeq), [1, 2]);
      expect(messages.map((r) => project(r)?.msgId), [
        'file-live',
        'image-live',
      ]);
      final defaultPage = await repo.pageForConversation(uk3, 0, 200);
      expect(defaultPage.map((r) => r.convSeq), [null, null]);
      final older = await repo.pageForConversation(
        uk3,
        messages.last.autoId,
        1,
        includeConversationSequence: true,
      );
      expect(older.single.convSeq, 1);
    },
  );

  test(
    'legacy and invalid sequence remain null; other scope stays separate',
    () async {
      await repo.insert(incoming('legacy', 'file', null));
      await repo.insert(incoming('invalid', 'image', 0));
      await repo.insert(incoming('negative', 'file', -1));
      await repo.insert(incoming('foreign', 'file', 4, key: 'ORG_DM:998:999'));
      final messages = await service.localMessages(uk3);
      expect(messages.map((r) => r.id), ['legacy', 'invalid', 'negative']);
      expect(messages.map((r) => r.convSeq), [null, null, null]);
      expect(messages.map(project), [null, null, null]);
    },
  );
  test(
    'ordinary legacy v34 pagination does not select unavailable sequence',
    () async {
      await db.close();
      db = await openFixtureDatabaseAtVersion(version: 34);
      SqliteService.setDbForTest(db);
      repo = MessageRepo(tableName: MessageRepo.c2cTable);
      final columns = await db.rawQuery('PRAGMA table_info(msg_c2c)');
      expect(columns.map((r) => r['name']), isNot(contains('conv_seq')));
      await repo.insert(incoming('old', 'file', null));
      final page = await repo.pageForConversation(uk3, 0, 200);
      expect(page.single.id, 'old');
      expect(page.single.convSeq, isNull);
    },
  );
}
