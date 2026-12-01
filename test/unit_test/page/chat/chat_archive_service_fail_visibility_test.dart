/// BUG#119 修复单测：历史回填「失败」与「无数据」必须严格区分。
///
/// 旧实现 `fetchAndPersistHistoryPage` 在 API 失败（result == null）时
/// 返回 (fetched: 0, hasMore: false)，被上层当成「服务端确认无数据」——
/// 失败被完全静默，用户看到误导性的「暂无数据」且无重试入口
/// （真机证据：SharedPreferences 无任何 msg_history_seq_* 游标，回填从未成功）。
///
/// 修复后：API 失败抛 [HistoryFetchException]，由 syncHistoryBackfill 显式
/// 标记 ChatState.historySyncFailed（页面显示「历史记录加载失败，点击重试」）；
/// 「服务端确认无数据」仍返回 fetched: 0，不抛。
library;

import 'package:flutter_test/flutter_test.dart';

import 'package:imboy/page/chat/chat/services/chat_archive_service.dart';
import 'package:imboy/store/api/msg_api.dart';
import 'package:imboy/config/const.dart';
import 'package:imboy/service/sqlite.dart';
import 'package:imboy/service/storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_sqlcipher/sqflite.dart' show Database;

const _currentUid = '990001';
const _groupId = '1818608297223856128';

/// 群历史会先捕获本地会话身份；此单测只提供这项只读查询。
/// 未实现的数据库调用直接失败，不能以空结果或吞错掩盖意外落库。
class _ConversationDatabase implements Database {
  int groupLookups = 0;

  @override
  bool get isOpen => true;

  @override
  Future<List<Map<String, Object?>>> query(
    String table, {
    bool? distinct,
    List<String>? columns,
    String? where,
    List<Object?>? whereArgs,
    String? groupBy,
    String? having,
    String? orderBy,
    int? limit,
    int? offset,
  }) async {
    expect(table, 'conversation');
    expect(whereArgs, ['C2G', _currentUid, _groupId]);
    groupLookups++;
    return [
      {
        'id': 1,
        'peer_id': _groupId,
        'type': 'C2G',
        'payload': '{"member_generation_id":"synthetic-generation"}',
      },
    ];
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// 可控返回的 MsgApi 替身：不发起真实网络请求。
class _FakeMsgApi extends MsgApi {
  _FakeMsgApi({this.historyResult});

  /// history() 的返回值；null 模拟 API 失败（401/5xx/超时/解析失败）
  Map<String, dynamic>? historyResult;

  final historyRequests = <({String chatType, String peerId, int afterSeq})>[];
  int get historyCalls => historyRequests.length;
  int backfillCalls = 0;

  @override
  Future<Map<String, dynamic>?> history({
    required String chatType,
    required String peerId,
    int afterSeq = 0,
    int limit = 50,
    String did = '',
  }) async {
    historyRequests.add((
      chatType: chatType,
      peerId: peerId,
      afterSeq: afterSeq,
    ));
    return historyResult;
  }

  @override
  Future<Map<String, dynamic>?> historyBackfill({
    required String chatType,
    required String peerId,
    required int afterSeq,
    int limit = 50,
    String did = '',
  }) async {
    backfillCalls++;
    // 若 history 失败被误当成空页，syncHistory 可能继续 gap repair。
    // 不允许该后续请求的错误冒充最初应抛出的 HistoryFetchException。
    throw StateError('history failure must stop before gap repair');
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late _ConversationDatabase database;
  setUp(() async {
    SharedPreferences.setMockInitialValues({Keys.currentUid: _currentUid});
    await StorageService.init();
    database = _ConversationDatabase();
    SqliteService.setDbForTest(database);
  });
  tearDown(() => SqliteService.setDbForTest(null));
  group('BUG#119 fetchAndPersistHistoryPage 失败与无数据区分', () {
    test('API 失败（返回 null）抛 HistoryFetchException，不再伪装成无数据', () async {
      final api = _FakeMsgApi(historyResult: null);
      final service = ChatArchiveService(api: api);

      await expectLater(
        service.fetchAndPersistHistoryPage(
          chatType: 'c2c',
          peerId: '1825989847768576000',
          afterSeq: 0,
        ),
        throwsA(isA<HistoryFetchException>()),
        reason:
            '旧行为返回 (fetched:0, hasMore:false) 把失败当无数据，'
            '上游因此保存错误游标并永久静默失败',
      );
      expect(api.historyCalls, 1);
    });

    test('API 成功但无数据（空 messages）不抛，返回 fetched:0 —— 与失败严格区分', () async {
      final api = _FakeMsgApi(
        historyResult: <String, dynamic>{
          'messages': <dynamic>[],
          'next_seq': 0,
          'has_more': false,
          'conv_key': 'c2c:1:2',
        },
      );
      final service = ChatArchiveService(api: api);

      final result = await service.fetchAndPersistHistoryPage(
        chatType: 'c2c',
        peerId: '2',
        afterSeq: 0,
      );

      // 服务端确认无数据是合法结果：不抛、0 条、无更多，页面显示「暂无数据」
      expect(result.fetched, 0);
      expect(result.hasMore, isFalse);
      expect(result.nextSeq, 0);
    });

    test('群历史 API 失败向同步调用方抛错，持久化游标保持原值', () async {
      const convKey = 'C2G_${_currentUid}_$_groupId';
      const cursorKey = '${Keys.msgHistorySeqPrefix}$convKey';
      await StorageService.to.setInt(cursorKey, 7);
      final historyKeysBefore = StorageService.to
          .getKeys()
          .where((key) => key.startsWith(Keys.msgHistorySeqPrefix))
          .toSet();
      final api = _FakeMsgApi(historyResult: null);
      final service = ChatArchiveService(api: api);

      await expectLater(
        service.syncHistory(
          convKey: convKey,
          chatType: 'c2g',
          peerId: _groupId,
        ),
        throwsA(isA<HistoryFetchException>()),
      );

      expect(database.groupLookups, 1);
      expect(api.historyRequests, [
        (chatType: 'c2g', peerId: _groupId, afterSeq: 7),
      ]);
      expect(api.backfillCalls, 0);
      // 检查实际同步入口持久化的断点，不只断言 fetch 没返回 nextSeq。
      await StorageService.to.reload();
      expect(StorageService.to.getInt(cursorKey), 7);
      expect(
        StorageService.to
            .getKeys()
            .where((key) => key.startsWith(Keys.msgHistorySeqPrefix))
            .toSet(),
        historyKeysBefore,
        reason: '失败不得生成新的 repair/gap 断点',
      );
    });
    test('API 失败不推进游标语义：抛异常而非返回 nextSeq，防止保存错误游标', () async {
      final api = _FakeMsgApi(historyResult: null);
      final service = ChatArchiveService(api: api);

      Object? thrown;
      try {
        await service.fetchAndPersistHistoryPage(
          chatType: 'c2g',
          peerId: _groupId,
          afterSeq: 7,
        );
      } catch (e) {
        thrown = e;
      }

      // The main-branch conversation fake confirms the archive snapshot lookup
      // completed before the API failure contract is evaluated.
      expect(database.groupLookups, 1);
      expect(api.historyCalls, 1);
      expect(thrown, isA<HistoryFetchException>());
      // 若旧实现返回 (fetched:0, nextSeq:7)，调用方会把游标 0→7 且不落库，
      // 下次进会话跳过前 7 条永远看不到——这是 BUG#119 的静默失败形态。
    });
  });
}
