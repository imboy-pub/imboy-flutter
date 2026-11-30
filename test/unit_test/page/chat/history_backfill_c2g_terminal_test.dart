import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/config/const.dart';
import 'package:imboy/page/chat/chat/services/chat_archive_service.dart';
import 'package:imboy/service/migrations/upgrade_edges_v40.dart';
import 'package:imboy/service/sqlite.dart';
import 'package:imboy/service/storage.dart';
import 'package:imboy/store/api/msg_api.dart';
import 'package:imboy/store/model/message_model.dart';
import 'package:imboy/store/repository/message_repo_sqlite.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'history_backfill_persist_support.dart';

const _messageId = '1817128709888509000';
const _sequence = 41;
const _createdAt = 1750000000000;
const _acceptedAt = 1750000000010;
const _revokedAt = 1750000000042;
const _searchTerm = 'archivecanary';

class _GroupHistoryApi extends MsgApi {
  late List<Map<String, dynamic>> rows;
  set row(Map<String, dynamic> value) => rows = [value];

  @override
  Future<Map<String, dynamic>?> history({
    required String chatType,
    required String peerId,
    int afterSeq = 0,
    int limit = 50,
    String did = '',
  }) async {
    expect(chatType, 'c2g');
    expect(peerId, backfillGroupId);
    return {
      'messages': rows,
      'next_seq': rows.last['conv_seq'],
      'has_more': false,
    };
  }
}

Map<String, dynamic> _historyRow(String sender, {required bool revoked}) => {
  'msg_id': _messageId,
  'chat_type': 'c2g',
  'conv_seq': _sequence,
  'from': sender,
  'group_id': backfillGroupId,
  'msg_type': revoked ? 'custom' : 'text',
  'created_at': _createdAt,
  'accepted_at': _acceptedAt,
  'e2ee': null,
  if (revoked) ...{
    'history_action': 'revoke',
    'payload': {
      'id': _messageId,
      'type': 'C2G',
      'action': 'message_revoke_ack',
      'payload': {
        'original_msg_id': _messageId,
        'content': '',
        'revoked_at': _revokedAt,
      },
    },
  } else
    'payload': {'text': '计划已确认 $_searchTerm'},
};

Map<String, dynamic> _replyRow(String id, int sequence) => {
  ..._historyRow(backfillCurrentUid, revoked: false),
  'msg_id': id,
  'conv_seq': sequence,
  'msg_type': 'quote',
  'created_at': _createdAt + (sequence - _sequence) * 10,
  'accepted_at': _acceptedAt + (sequence - _sequence) * 10,
  'payload': {
    'quote_text': '我会按计划跟进',
    'quote_msg_author_name': '归档测试账号',
    'quote_msg': {'id': _messageId, 'text': '计划已确认 $_searchTerm'},
  },
};

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Database db;
  late MessageRepo repo;
  late _GroupHistoryApi api;
  late ChatArchiveService archive;
  late ProviderContainer container;

  setUpAll(sqfliteFfiInit);

  setUp(() async {
    SharedPreferences.setMockInitialValues({
      Keys.currentUid: backfillCurrentUid,
    });
    await StorageService.init();
    db = await databaseFactoryFfi.openDatabase(inMemoryDatabasePath);
    for (final ddl in [
      backfillMsgC2gDDL,
      backfillConversationDDL,
      backfillGroupDDL,
    ]) {
      await db.execute(ddl);
    }
    await db.execute(messageFtsCreateTableSql(MessageRepo.c2gTable));
    await db.setVersion(40);
    SqliteService.setDbForTest(db);
    container = ProviderContainer();
    MessageRepo.setProviderContainer(container);
    repo = MessageRepo(tableName: MessageRepo.c2gTable);
    api = _GroupHistoryApi();
    archive = ChatArchiveService(api: api, repository: repo);
  });

  tearDown(() async {
    await repo.waitForFtsReindexForTest();
    container.dispose();
    SqliteService.setDbForTest(null);
    await db.close();
  });

  Future<void> importPage() async {
    final page = await archive.fetchAndPersistHistoryPage(
      chatType: 'c2g',
      peerId: backfillGroupId,
      afterSeq: 0,
    );
    expect(page.fetched, api.rows.length);
    expect(page.nextSeq, api.rows.last['conv_seq']);
  }

  Future<Map<String, Object?>> stored() async =>
      (await db.query(MessageRepo.c2gTable)).single;

  void expectTerminal(Map<String, Object?> row, String sender, int status) {
    expect(row['id'].toString(), _messageId);
    expect(row['from_id'].toString(), sender);
    expect(row['to_id'].toString(), backfillGroupId);
    expect(row['conv_seq'], _sequence);
    expect(row['created_at'], _createdAt);
    expect(row['accepted_at'], _acceptedAt);
    expect(row['status'], status);
    expect(row['e2ee'], isNull);
    expect(jsonDecode(row['payload']! as String), {
      'text': '',
      'revoke_time': _revokedAt,
      'revoke_user': sender,
    });
  }

  test('首次导入已撤回群消息生成可见会话，保留身份且无未读', () async {
    api.row = _historyRow(backfillPeerUid, revoked: true);
    await importPage();
    final row = await stored();
    expectTerminal(row, backfillPeerUid, IMBoyMessageStatus.peerRevoked);
    final conversation = (await db.query('conversation')).single;
    expect(conversation['last_msg_id'].toString(), _messageId);
    expect(conversation['last_msg_status'], IMBoyMessageStatus.peerRevoked);
    expect(conversation['is_show'], 1);
    expect(conversation['unread_num'], 0);
    expect(conversation['mention_unread'], 0);
    expect(conversation['subtitle'], isNotEmpty);
    expect(jsonDecode(conversation['payload']! as String), isEmpty);

    await importPage();
    expect(await stored(), row);
    expect((await db.query('conversation')).single, conversation);
  });

  test('群历史混合页按消息时间选会话头，撤回占位不增加提醒', () async {
    const earlierId = '1817128709888508999';
    api.rows = [
      {
        ..._historyRow(backfillCurrentUid, revoked: false),
        'msg_id': earlierId,
        'conv_seq': _sequence - 1,
        'created_at': _createdAt - 1,
      },
      _historyRow(backfillPeerUid, revoked: true),
    ];
    await importPage();
    final rows = await db.query(MessageRepo.c2gTable, orderBy: 'auto_id');
    expect(rows.map((row) => row['id'].toString()), [earlierId, _messageId]);
    expect(rows.map((row) => row['conv_seq']), [_sequence - 1, _sequence]);
    final conversation = (await db.query('conversation')).single;
    expect(conversation['last_msg_id'].toString(), _messageId);
    expect(conversation['last_msg_status'], IMBoyMessageStatus.peerRevoked);
    expect(conversation['unread_num'], 0);
    expect(conversation['mention_unread'], 0);
  });

  test('已存群消息随正常历史同步更新撤回状态和会话预览', () async {
    api.row = _historyRow(backfillPeerUid, revoked: false);
    await importPage();
    final original = await stored();
    await repo.waitForFtsReindexForTest();
    Future<List<Map<String, Object?>>> searchIndex() => db.rawQuery(
      'SELECT rowid FROM msg_c2g_fts WHERE msg_c2g_fts MATCH ?',
      [_searchTerm],
    );
    expect((await searchIndex()).single['rowid'], original['auto_id']);

    await db.update('conversation', {
      'unread_num': 2,
      'mention_unread': 1,
      'payload': jsonEncode({
        'member_generation_id': '7',
        'last_read_auto_id': 1,
        'text': '计划已确认',
      }),
    });

    api.row = _historyRow(backfillPeerUid, revoked: true);
    await importPage();

    final terminal = await stored();
    expectTerminal(terminal, backfillPeerUid, IMBoyMessageStatus.peerRevoked);
    expect(terminal['auto_id'], original['auto_id']);
    expect(terminal['action'], original['action']);
    expect(terminal['msg_type'], original['msg_type']);
    await repo.waitForFtsReindexForTest();
    expect(await searchIndex(), isEmpty);
    final conversation = (await db.query('conversation')).single;
    expect(conversation['last_msg_id'].toString(), _messageId);
    expect(conversation['last_msg_status'], IMBoyMessageStatus.peerRevoked);
    expect(conversation['subtitle'], isNot(contains('计划已确认')));
    expect(conversation['unread_num'], 2);
    expect(conversation['mention_unread'], 1);
    expect(jsonDecode(conversation['payload']! as String), {
      'member_generation_id': '7',
      'last_read_auto_id': 1,
    });
  });

  test('群归档动作页按动作序号推进，净化占位不写消息或撤回事实', () async {
    const actionId = '1817128709888509003';
    const skippedId = '1817128709888509004';
    const convKey = 'c2g:$backfillGroupId';
    const cursorKey = '${Keys.msgHistorySeqPrefix}$convKey';
    Future<bool> syncPage() => archive.syncHistory(
      convKey: convKey,
      chatType: 'c2g',
      peerId: backfillGroupId,
    );

    api.row = _historyRow(backfillPeerUid, revoked: false);
    expect(await syncPage(), isTrue);
    expect(StorageService.to.getInt(cursorKey), _sequence);

    api.row = {
      ..._historyRow(backfillPeerUid, revoked: true),
      'msg_id': actionId,
      'conv_seq': _sequence + 1,
      'history_action': 'group_revoke_action',
      'payload': {
        'id': actionId,
        'type': 'C2G',
        'action': 'message_revoke_ack',
        'payload': {
          'original_msg_id': _messageId,
          'content': '',
          'revoked_at': _revokedAt,
        },
      },
    };
    expect(await syncPage(), isTrue);
    expect(StorageService.to.getInt(cursorKey), _sequence + 1);
    final terminal = await stored();
    expectTerminal(terminal, backfillPeerUid, IMBoyMessageStatus.peerRevoked);
    final facts = await db.query('local_group_revoke_fact');
    expect(facts.single['action_id'], actionId);

    api.row = {
      'msg_id': skippedId,
      'chat_type': 'c2g',
      'group_id': backfillGroupId,
      'conv_seq': _sequence + 2,
      'msg_type': 'custom',
      'history_action': 'group_revoke_skipped',
      'payload': <String, dynamic>{},
    };
    expect(await syncPage(), isTrue);
    expect(StorageService.to.getInt(cursorKey), _sequence + 2);
    expect(await stored(), terminal);
    expect(await db.query('local_group_revoke_fact'), facts);
  });

  test('群历史撤回清理已存和随后入库的引用快照，保留回复正文', () async {
    const firstReply = '1817128709888509001';
    const secondReply = '1817128709888509002';
    Future<Object?> replyPayload(String id) async {
      final rows = await db.query(
        MessageRepo.c2gTable,
        where: 'id = ?',
        whereArgs: [id],
      );
      return jsonDecode(rows.single['payload']! as String);
    }

    api.row = _historyRow(backfillCurrentUid, revoked: false);
    await importPage();
    api.row = _replyRow(firstReply, _sequence + 1);
    await importPage();
    expect(await replyPayload(firstReply), contains('quote_msg'));

    api.row = _historyRow(backfillCurrentUid, revoked: true);
    await importPage();
    final source = await repo.find(_messageId);
    expect(source?.status, IMBoyMessageStatus.myRevoked);
    expect(await replyPayload(firstReply), {'quote_text': '我会按计划跟进'});

    final receipt = archiveRowToOfflineShape(
      _replyRow(secondReply, _sequence + 2),
    );
    expect(await repo.batchInsertOfflineMessages([receipt]), [secondReply]);
    expect(await replyPayload(secondReply), {'quote_text': '我会按计划跟进'});
  });
}
