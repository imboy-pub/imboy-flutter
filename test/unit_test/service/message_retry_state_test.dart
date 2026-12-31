// 出站消息确认状态机（机制B=MessageRetry 升级为唯一状态机）迁移测试
//
// 持久状态 = DB status（真值），易失驻留 = _retryQueue[msgId:Xid]。
// 超时/退避/上限单一来源 RetryPolicy；单一清除入口
// RemoveFromRetryQueueRequestedEvent。
//
// 覆盖验收④的全部迁移：
//   sending → 确认信号 → 出队（不再重投）
//   sending → 间隔到期重投 → retryCount 递增 → 上限 → error 出队（放弃）
//   已 sent/终态 → 幂等（不重投、不覆盖状态）
//   间隔未到 → 不重投；重复入队 → 不重置 count
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:imboy/config/const.dart';
import 'package:imboy/service/storage.dart';

import 'dart:convert';

import 'package:imboy/store/api/msg_api.dart';
import 'package:imboy/store/repository/user_repo_local.dart';
import 'package:imboy/service/encryption_mode.dart';
import 'package:imboy/service/events/events.dart';
import 'package:imboy/service/message_retry.dart';
import 'package:imboy/service/retry_policy.dart';
import 'package:imboy/service/sqlite.dart';
import 'package:imboy/service/websocket.dart';
import 'package:imboy/store/model/message_model.dart';
import 'package:imboy/store/repository/message_repo_sqlite.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

/// msg_c2c 最小 DDL：列集合 = MessageRepo.defaultColumns。
/// id 用 INTEGER 列以复现生产的 type affinity 行为
/// （Xid base32hex 字符串按 TEXT 落库，见 message_model.dart:193 注释）。
const String _msgC2cDdl = '''
  CREATE TABLE msg_c2c (
    auto_id INTEGER PRIMARY KEY AUTOINCREMENT,
    id INTEGER,
    type TEXT,
    from_id INTEGER,
    to_id INTEGER,
    payload TEXT,
    created_at INTEGER,
    is_author INTEGER,
    status INTEGER,
    conversation_uk3 TEXT,
    topic_id INTEGER,
    msg_type TEXT,
    action TEXT,
    e2ee TEXT,
    sender_did TEXT
  )
''';

/// toTypeMessage 的作者信息查询依赖 contact 表（空表即可，查不到走默认）。
const String _contactDdl = '''
  CREATE TABLE contact (
    user_id INTEGER,
    peer_id INTEGER,
    nickname TEXT,
    avatar TEXT,
    account TEXT,
    status INTEGER,
    remark TEXT,
    tag TEXT,
    region TEXT,
    sign TEXT,
    source TEXT,
    gender INTEGER,
    is_friend INTEGER,
    is_from INTEGER,
    category_id INTEGER,
    account_type TEXT,
    last_seen_at INTEGER,
    updated_at INTEGER
  )
''';

/// MessageRepo.insert 会尽力维护本地 FTS 索引；状态机测试不验证搜索，
/// 但提供最小表可避免无关的索引异常污染重试日志。
const String _msgC2cFtsDdl = '''
  CREATE TABLE msg_c2c_fts (
    id TEXT,
    conversation_uk3 TEXT,
    text_content TEXT
  )
''';

const String _cryptoOutboxDdl = '''
  CREATE TABLE crypto_outbox (
    id TEXT PRIMARY KEY,
    payload TEXT NOT NULL,
    status TEXT NOT NULL DEFAULT 'pending',
    created_at INTEGER NOT NULL,
    sent_at INTEGER
  )
''';

Future<MessageModel> _insertMsg(String id, {required int status}) async {
  final repo = MessageRepo(tableName: MessageRepo.c2cTable);
  return repo.insert(
    MessageModel(
      id,
      autoId: 0,
      type: 'C2C',
      status: status,
      fromId: 1001,
      toId: 2002,
      payload: {'msg_type': 'text', 'text': 'hi'},
      isAuthor: 1,
      conversationUk3: 'C2C_1001_2002',
      msgType: 'text',
      createdAt: 1751850000000,
    ),
  );
}

Future<int?> _statusOf(String id) async {
  final repo = MessageRepo(tableName: MessageRepo.c2cTable);
  return (await repo.find(id))?.status;
}

/// 把队列中该消息的 lastRetryTime 拨回过去，使当前 retryCount 档位的
/// 退避间隔视为已到期（间隔真值源 = RetryPolicy）。
void _makeDue(MessageRetry retry, String id) {
  final info = retry.getRetryInfo(id);
  if (info == null) return;
  info.lastRetryTime -=
      RetryPolicy.messageSendIntervalAt(info.retryCount) + 1000;
}

class _CommitResult extends MsgApi {
  _CommitResult(this.committed);
  final bool committed;
  int queries = 0;
  @override
  Future<bool> isCommitted({
    required String chatType,
    required String peerId,
    required String messageId,
  }) async {
    queries++;
    expect(chatType, 'c2c');
    expect(peerId, '2002');
    return committed;
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late MessageRetry retry;
  final List<WebSocketMessageSendRequestEvent> sendRequests = [];

  setUpAll(() async {
    SharedPreferences.setMockInitialValues({
      Keys.currentUid: '1001',
      Keys.currentUser: jsonEncode({'id': '1001'}),
    });
    await StorageService.init();
    // 生产的 sqflite_sqlcipher 在宿主机无插件实现，注入 ffi 内存库。
    sqfliteFfiInit();
    final db = await databaseFactoryFfi.openDatabase(inMemoryDatabasePath);
    await db.execute(_msgC2cDdl);
    await db.execute(_contactDdl);
    await db.execute(_msgC2cFtsDdl);
    await db.execute(_cryptoOutboxDdl);
    await db.execute(
      'CREATE TABLE attachment_upload_task ('
      'id TEXT PRIMARY KEY, user_id TEXT, anchor_msg_id TEXT, business_intent TEXT,'
      'scope TEXT, scope_ref TEXT, file_name TEXT, mime TEXT, plain_size INTEGER,'
      'plain_sha256 TEXT, object_key TEXT, stage TEXT, cipher TEXT, binding_hash TEXT,'
      'key_ref TEXT, ciphertext_sha256 TEXT, last_error TEXT, created_at INTEGER,'
      'updated_at INTEGER, upload_path TEXT)',
    );
    // 播种联系人：toTypeMessage 的作者查询本地命中，避免走 HTTP 拉取
    // （测试环境该请求失败会级联登出/关库，污染后续用例）。
    for (final peerId in [1001, 2002]) {
      await db.insert('contact', {
        'user_id': '',
        'peer_id': peerId,
        'nickname': 'peer$peerId',
        'avatar': '',
        'account': 'acc$peerId',
        'status': 1,
        'remark': '',
        'tag': '',
        'region': '',
        'sign': '',
        'source': '',
        'gender': 1,
        'is_friend': 1,
        'is_from': 0,
        'category_id': 0,
        'updated_at': 1751850000000,
      });
    }
    SqliteService.setDbForTest(db);
    expect(await SqliteService.to.db, isNotNull);
    retry = MessageRetry.instance;
    // 实例创建触发 unawaited(_scanAndRetryFailedMessages())；
    // 等它在空表上跑完，避免与各 test 的插行/重投并发交错。
    await pumpEventQueue(times: 200);
    AppEventBus.on<WebSocketMessageSendRequestEvent>().listen(sendRequests.add);
  });

  setUp(() {
    // E2EE-062：本文件的被测对象是**重试状态机**，其前置条件是「这些消息本来就
    // 允许以明文重发」。该前提此前是隐式的——`EncryptionModeService` 未初始化时
    // `PolicyGate.requireReadyForSend` 对 C2C 抛异常，而重试路径从不查询策略，
    // 于是无论部署是不是 E2EE，明文行都会被原样重发。
    //
    // `MessageRetry._isPlaintextRetryBlocked` 补上该查询后（见
    // `evidence/E2EE-062-retry-plaintext-guard.md`），前提必须显式声明，
    // 否则这些用例实际测的是「策略未就绪 → 一律拦下」，与其标题不符。
    // 断言本身一字未改。
    EncryptionModeService.debugSet(
      mode: EncryptionMode.plaintext,
      initialized: true,
    );
    retry.clearRetryQueue();
    sendRequests.clear();
  });

  tearDownAll(() {
    retry.dispose();
    SqliteService.setDbForTest(null);
  });

  group('出站确认状态机（机制B 唯一化）', () {
    test('sending → 确认信号(Remove事件) → 出队且不再重投', () async {
      const id = 'sm00000000000000t001';
      await _insertMsg(id, status: IMBoyMessageStatus.sending);
      retry.addToRetryQueue(id, 'C2C');
      expect(retry.getRetryInfo(id), isNotNull);

      // 单一清除入口：SERVER_ACK / action-ACK 都汇聚到该事件
      AppEventBus.fire(
        RemoveFromRetryQueueRequestedEvent(
          messageId: id,
          messageType: 'C2C',
          reason: 'server_ack',
        ),
      );
      await pumpEventQueue();
      expect(retry.getRetryInfo(id), isNull);

      // 已出队：即便间隔到期扫描，也不再重投
      await retry.retryFailedMessages();
      expect(sendRequests.where((e) => e.messageId == id), isEmpty);
    });

    test('sending → 间隔到期 → 重投且 retryCount 递增；间隔未到不重投', () async {
      const id = 'sm00000000000000t002';
      await _insertMsg(id, status: IMBoyMessageStatus.sending);
      retry.addToRetryQueue(id, 'C2C');

      // 间隔未到：不重投
      await retry.retryFailedMessages();
      expect(sendRequests.where((e) => e.messageId == id), isEmpty);

      // 间隔到期：重投一次，count 0→1
      _makeDue(retry, id);
      await retry.retryFailedMessages();
      expect(sendRequests.where((e) => e.messageId == id).length, 1);
      expect(retry.getRetryInfo(id)!.retryCount, 1);
      // 重投路径将 DB 置回 sending（CAS）
      expect(await _statusOf(id), IMBoyMessageStatus.sending);
    });

    test('重投达上限 → error 出队（放弃），不再重投', () async {
      const id = 'sm00000000000000t003';
      await _insertMsg(id, status: IMBoyMessageStatus.sending);
      retry.addToRetryQueue(id, 'C2C');

      for (var i = 0; i < RetryPolicy.maxRetryAttempts; i++) {
        _makeDue(retry, id);
        await retry.retryFailedMessages();
      }
      expect(
        sendRequests.where((e) => e.messageId == id).length,
        RetryPolicy.maxRetryAttempts,
      );

      // 第 5 次扫描：达上限 → 标 error 并出队
      _makeDue(retry, id);
      await retry.retryFailedMessages();
      expect(retry.getRetryInfo(id), isNull);
      expect(await _statusOf(id), IMBoyMessageStatus.error);

      // 放弃后不再产生任何重投
      await retry.retryFailedMessages();
      expect(
        sendRequests.where((e) => e.messageId == id).length,
        RetryPolicy.maxRetryAttempts,
      );
    });

    test('幂等：已 sent 的消息即便在队/被扫描，也不重投且状态不回退', () async {
      const id = 'sm00000000000000t004';
      await _insertMsg(id, status: IMBoyMessageStatus.sent);
      retry.addToRetryQueue(id, 'C2C');
      await pumpEventQueue(); // 等 _markPendingRetryStatus 异步守卫跑完

      // 终态守卫：不被回退成 pendingRetry
      expect(await _statusOf(id), IMBoyMessageStatus.sent);

      _makeDue(retry, id);
      await retry.retryFailedMessages();
      expect(retry.getRetryInfo(id), isNull); // 扫描发现已成功 → 出队
      expect(sendRequests.where((e) => e.messageId == id), isEmpty);
      expect(await _statusOf(id), IMBoyMessageStatus.sent);
    });

    test('重复入队幂等：不重置 retryCount', () async {
      const id = 'sm00000000000000t005';
      await _insertMsg(id, status: IMBoyMessageStatus.sending);
      retry.addToRetryQueue(id, 'C2C');
      _makeDue(retry, id);
      await retry.retryFailedMessages();
      expect(retry.getRetryInfo(id)!.retryCount, 1);

      retry.addToRetryQueue(id, 'C2C'); // 重复入队
      expect(retry.getRetryInfo(id)!.retryCount, 1); // count 保留
    });

    test('error → 手动重试 → 重新进入 sending 并入队等待确认', () async {
      const id = 'sm00000000000000t006';
      await _insertMsg(id, status: IMBoyMessageStatus.error);

      final ok = await retry.retryMessage(id, 'C2C');
      expect(ok, isTrue);
      // 提交后为 loading 族中间态：sending（已提交）或 pendingRetry
      //（addToRetryQueue 的异步守卫随后标记，两者都表示等待确认）
      expect(
        await _statusOf(id),
        isIn([IMBoyMessageStatus.sending, IMBoyMessageStatus.pendingRetry]),
      );
      expect(retry.getRetryInfo(id), isNotNull);
      expect(sendRequests.where((e) => e.messageId == id).length, 1);
    });

    test('并发扫描互斥：同一到期消息只重投一次', () async {
      const id = 'sm00000000000000t009';
      await _insertMsg(id, status: IMBoyMessageStatus.sending);
      retry.addToRetryQueue(id, 'C2C');
      _makeDue(retry, id);

      // 模拟网络恢复事件与定时 tick 并发触发：无互斥时两次扫描都会
      // 在 lastRetryTime 更新前通过间隔检查 → 双发
      await Future.wait([
        retry.retryFailedMessages(),
        retry.retryFailedMessages(),
      ]);

      expect(sendRequests.where((e) => e.messageId == id).length, 1);
      expect(retry.getRetryInfo(id)!.retryCount, 1);
    });

    test('B×D 去重：被状态机跟踪的消息不入离线队列', () async {
      const id = 'sm00000000000000t008';
      await _insertMsg(id, status: IMBoyMessageStatus.sending);
      final ws = WebSocketService.to;

      // 未被跟踪 / 无 id：允许入离线队列（兜底）
      expect(ws.shouldEnqueueOffline(id), isTrue);
      expect(ws.shouldEnqueueOffline(null), isTrue);
      expect(ws.shouldEnqueueOffline(''), isTrue);

      // 已被状态机跟踪：跳过离线队列，重连后由状态机按退避重投
      retry.addToRetryQueue(id, 'C2C');
      expect(ws.shouldEnqueueOffline(id), isFalse);
    });

    test('手动重试区分缺失、已提交和已确认', () async {
      const id = 'sm00000000000000t775';
      expect(await retry.retryWithResult(id, 'C2C'), ManualRetryResult.failed);
      await _insertMsg(id, status: IMBoyMessageStatus.error);
      expect(
        await retry.retryWithResult(id, 'C2C'),
        ManualRetryResult.submitted,
      );
    });

    test('手动重试幂等：已 sent 的消息拒绝重试', () async {
      const id = 'sm00000000000000t007';
      await _insertMsg(id, status: IMBoyMessageStatus.sent);

      expect(
        await retry.retryWithResult(id, 'C2C'),
        ManualRetryResult.confirmed,
      );
      final ok = await retry.retryMessage(id, 'C2C');
      expect(ok, isFalse);
      expect(sendRequests.where((e) => e.messageId == id), isEmpty);
      expect(await _statusOf(id), IMBoyMessageStatus.sent);
    });
  });

  group('LT02-SEC-01（AI-ID=B）：agent 徽章对端的明文重试闸门', () {
    test('⚠️ strict + 对端 account_type=1（无有效用户确认）→ 明文行不得重发，'
        '落终态 error', () async {
      // 旧短路：badge=1 → 豁免先于策略 → 库中明文行原样重发 WS（漏洞面）。
      // AI-ID=B：无用户确认 → 共享门 fail-closed → encryptionRequired=true
      // → 明文行被闸门拦下，落终态 error 并出队。
      EncryptionModeService.debugSet(
        mode: EncryptionMode.strictE2ee,
        initialized: true,
      );
      addTearDown(() {
        EncryptionModeService.debugSet(
          mode: EncryptionMode.plaintext,
          initialized: false,
        );
      });

      // 把 2002 的联系人行置为 AI 助手徽章（本地污染面：user/show 伪造
      // 响应即可到达此态）。徽章只进 UI，不授权明文重发。
      final db = (await SqliteService.to.db)!;
      await db.update(
        'contact',
        {'account_type': 1},
        where: 'peer_id = ?',
        whereArgs: [2002],
      );
      addTearDown(() async {
        await db.update(
          'contact',
          {'account_type': 0},
          where: 'peer_id = ?',
          whereArgs: [2002],
        );
      });

      const id = 'sm00000000000000t010';
      final msg = await _insertMsg(id, status: IMBoyMessageStatus.pendingRetry);
      // 该行是明文（e2ee 为空），策略却要求加密 → 正是「该加密却是明文」。
      expect(msg.e2ee, isNull);
      retry.addToRetryQueue(id, 'C2C');
      _makeDue(retry, id);
      await retry.retryFailedMessages();

      // 不重发明文：零 WS 发送 + 落终态 error + 出队
      expect(sendRequests.where((e) => e.messageId == id), isEmpty);
      expect(await _statusOf(id), IMBoyMessageStatus.error);
      expect(retry.getRetryInfo(id), isNull);
    });
  });
  Future<MessageModel> dispatchedFile(String id) async {
    final db = (await SqliteService.to.db)!;
    await _insertMsg(id, status: IMBoyMessageStatus.sending);
    await db.update(
      'msg_c2c',
      {'msg_type': 'file'},
      where: 'id = ?',
      whereArgs: [id],
    );
    await db.insert('attachment_upload_task', {
      'id': 'upload-retry-guard-$id',
      'user_id': UserRepoLocal.to.currentUid,
      'anchor_msg_id': id,
      'business_intent': jsonEncode({
        'state': 'dispatch_intent',
        'author_id': UserRepoLocal.to.currentUid,
        'chat_type': 'c2c',
      }),
      'scope': 'private',
      'file_name': 'file.bin',
      'mime': 'application/octet-stream',
      'plain_size': 1,
      'plain_sha256': 'hash',
      'stage': 'confirmed',
      'created_at': 1,
      'updated_at': 1,
    });
    return (await MessageRepo(tableName: MessageRepo.c2cTable).find(id))!;
  }

  for (final status in [
    IMBoyMessageStatus.sent,
    IMBoyMessageStatus.delivered,
    IMBoyMessageStatus.seen,
    IMBoyMessageStatus.peerRevoked,
    IMBoyMessageStatus.myRevoked,
  ]) {
    test('附件查询结果未知不能覆盖并发写入的状态 $status', () async {
      final attachmentId = 'sm00000000000000t1$status';
      final stale = await dispatchedFile(attachmentId);
      final db = (await SqliteService.to.db)!;
      await db.update(
        'msg_c2c',
        {'status': status},
        where: 'id = ?',
        whereArgs: [attachmentId],
      );
      final unknown = _CommitResult(false);
      expect(
        await retry.debugAttachmentRetryResult(stale, unknown),
        status == IMBoyMessageStatus.peerRevoked ||
                status == IMBoyMessageStatus.myRevoked
            ? ManualRetryResult.failed
            : ManualRetryResult.confirmed,
      );
      expect(unknown.queries, 1);
      expect(await _statusOf(attachmentId), status);
      final task = (await db.query(
        'attachment_upload_task',
        where: 'anchor_msg_id = ?',
        whereArgs: [attachmentId],
      )).single;
      expect(
        jsonDecode(task['business_intent'] as String)['state'],
        'dispatch_intent',
      );
    });
  }

  test('附件未知提交不重投，服务端正证才调和', () async {
    const id = 'sm00000000000000t099';
    final db = (await SqliteService.to.db)!;
    final msg = await dispatchedFile(id);
    final unknown = _CommitResult(false);
    expect(
      await retry.debugAttachmentRetryResult(msg, unknown),
      ManualRetryResult.unconfirmed,
    );
    expect(unknown.queries, 1);
    expect(await _statusOf(id), IMBoyMessageStatus.error);
    final row = (await db.query(
      'attachment_upload_task',
      where: 'id = ?',
      whereArgs: ['upload-retry-guard-$id'],
    )).single;
    expect(
      jsonDecode(row['business_intent'] as String)['state'],
      'commit_unknown',
    );
    expect(sendRequests.where((e) => e.messageId == id), isEmpty);
    expect(
      await retry.debugAttachmentRetryResult(msg, _CommitResult(true)),
      ManualRetryResult.confirmed,
    );
    expect(await _statusOf(id), IMBoyMessageStatus.sent);
    expect(sendRequests.where((e) => e.messageId == id), isEmpty);
  });
}
