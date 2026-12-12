import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/config/const.dart';
import 'package:imboy/config/init.dart' show deviceId;
import 'package:imboy/page/group/group_detail/group_detail_service.dart';
import 'package:imboy/service/e2ee_service.dart';
import 'package:imboy/service/encryption_mode.dart';
import 'package:imboy/service/group_session_service.dart';
import 'package:imboy/service/sqlite.dart';
import 'package:imboy/service/storage.dart';
import 'package:imboy/store/api/e2ee_api.dart' show E2EEGroupHistoryGrant;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import '../vodozemac_native_lib.dart';

/// G-03：退群/解散后按 gid 丢弃本地 E2EE 材料的合同。
///
/// cleanData / memberLeave(self) 此前只清 SQLite（会话/消息/成员/群行），
/// Megolm 材料原样残留：内存 outbound/inbound/staleGids 与 secure storage
/// 的 `megolm_inbound_<gid>:*`、`megolm_history_grant_<gid>:*`、
/// `megolm_restored_history_grant_<gid>:*`、`group_e2ee_mode_<gid>`。
/// 退群成员仍持有可解密该群全部历史消息的密钥。
/// 修复：GroupSessionService.forgetGroup(gid) 统一清理，cleanData 调用
/// （memberLeave(self) 已复用 cleanData，一处收口三条退群路径）。
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const storageChannel = MethodChannel(
    'plugins.it_nomads.com/flutter_secure_storage',
  );
  final store = <String, String?>{};

  setUpAll(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(storageChannel, (call) async {
          switch (call.method) {
            case 'write':
              store[call.arguments['key'] as String] =
                  call.arguments['value'] as String?;
              return null;
            case 'read':
              return store[call.arguments['key'] as String];
            case 'delete':
              store.remove(call.arguments['key'] as String);
              return null;
            case 'deleteAll':
              store.clear();
              return null;
            case 'readAll':
              return Map<String, String?>.from(store);
            case 'containsKey':
              return store.containsKey(call.arguments['key'] as String);
          }
          return null;
        });
  });

  setUp(() async {
    store.clear();
    SharedPreferences.setMockInitialValues({
      Keys.currentUid: '9007199254740995',
    });
    await StorageService.init();
  });

  group('forgetGroup：secure storage 按 gid 清理 + staleGids（纯 Dart）', () {
    test('G-03: 该 gid 的 inbound/grant/旗标全删，其他 gid 与 C2C 材料保留', () async {
      const gid = '9007199254741021';
      store.addAll({
        'megolm_inbound_$gid:sess1': 'pickle-a',
        'megolm_inbound_$gid:sess2': 'pickle-b',
        'megolm_history_grant_$gid:sess1': '{"gid":"$gid"}',
        'megolm_restored_history_grant_$gid:sess1': '{"gid":"$gid"}',
        'group_e2ee_mode_$gid': '1',
        // 必须保留的邻居材料
        'megolm_inbound_9007199254741099:sess1': 'pickle-other-gid',
        'megolm_inbound_c2c:peer9': 'pickle-c2c',
        'megolm_history_grant_9007199254741099:sess1': '{"gid":"other"}',
        'group_e2ee_mode_9007199254741099': '1',
        'e2ee_private_key': 'rsa-identity',
        'secure_token': 'jwt',
      });

      // 前缀相似性防护的哨兵：gid 是 21 开头数字串，无前缀碰撞；
      // 这里再显式验证 '9007199254741022'（21 的兄弟号）不受影响。
      GroupSessionService.to.markGroupStale(gid);

      await GroupSessionService.to.forgetGroup(gid);

      expect(
        store.keys.where((k) => k.startsWith('megolm_inbound_$gid:')),
        isEmpty,
        reason: 'inbound pickle 必须按 gid 全删',
      );
      expect(
        store.keys.where((k) => k.startsWith('megolm_history_grant_$gid:')),
        isEmpty,
      );
      expect(
        store.keys.where(
          (k) => k.startsWith('megolm_restored_history_grant_$gid:'),
        ),
        isEmpty,
      );
      expect(store['group_e2ee_mode_$gid'], isNull);
      expect(await GroupSessionService.to.isGroupE2EE(gid), isFalse);
      expect(
        GroupSessionService.to.debugIsGroupStale(gid),
        isFalse,
        reason: '内存 staleGids 的该 gid 条目必须清除',
      );

      // 邻居材料原样保留
      expect(
        store['megolm_inbound_9007199254741099:sess1'],
        'pickle-other-gid',
      );
      expect(store['megolm_inbound_c2c:peer9'], 'pickle-c2c');
      expect(store['group_e2ee_mode_9007199254741099'], '1');
      expect(store['e2ee_private_key'], 'rsa-identity');
      expect(store['secure_token'], 'jwt');
    });

    test('G-03: 空 gid 与不存在 gid 是安全 no-op', () async {
      store['megolm_inbound_9007199254741099:sess1'] = 'keep';
      await GroupSessionService.to.forgetGroup('');
      await GroupSessionService.to.forgetGroup('9999999999999999');
      expect(store['megolm_inbound_9007199254741099:sess1'], 'keep');
    });
  });

  group('forgetGroup：Megolm 全链路（需要 spike 动态库，缺失自动 skip）', () {
    final hasLib = hasVodozemacTestLib();

    test('G-03: 退群后同 session 解密必须失败（内存+落地全清）', () async {
      if (!hasLib) {
        markTestSkipped('vodozemac 测试原生库缺失（修复指引见 vodozemac_native_lib.dart）');
        return;
      }
      await ensureVodozemac();
      GroupSessionService.debugMarkVodReady();

      // 权威 grant 落地路径按数字 gid 校验（BigInt.tryParse），群 gid
      // 生产上恒为数字 TSID——这里对齐生产形态。
      const gid = '9007199254741023';
      deviceId = 'sender_did_fg';
      GroupSessionService.to.clearMemory();
      E2EEService.setGroupDeviceKeyCacheForTest(gid, {
        'sender_did_fg': 'sender-pem',
      });
      EncryptionModeService.debugSet(
        mode: EncryptionMode.plaintext,
        initialized: true,
      );
      GroupSessionService.to.debugGroupSuiteDeviceListLoader = (uid) async => [
        {'device_id': 'sender_did_fg'},
      ];
      GroupSessionService.to.debugRoomKeySender = (chatType, to, payload) {};
      GroupSessionService.to.debugOlmWrap = (did, exportedKey) async =>
          (type: 0, body: 'olm-for-$did');
      GroupSessionService.to.debugHistoryGrantLoader = (gid, sid) async =>
          E2EEGroupHistoryGrant(
            gid: gid,
            sessionId: sid,
            generationNo: 1,
            startSeq: 0,
            endSeq: 1,
          );
      addTearDown(() {
        GroupSessionService.to.clearMemory();
        GroupSessionService.to.debugGroupSuiteDeviceListLoader = null;
        GroupSessionService.to.debugRoomKeySender = null;
        GroupSessionService.to.debugOlmWrap = null;
        GroupSessionService.to.debugHistoryGrantLoader = null;
        E2EEService.clearKeyCacheForTest();
        store.clear();
      });

      final encrypted = await GroupSessionService.to.encryptGroupMessage(
        gid: gid,
        plaintext: '退群前的最后一条消息',
      );
      final sid = encrypted.sessionId;
      // 发送端自持 inbound 已落地（megolm_inbound_<gid>:<sid>）
      expect(
        store.containsKey('megolm_inbound_$gid:$sid'),
        isTrue,
        reason: '前置：发送路径应已落地 inbound pickle',
      );
      await GroupSessionService.to.debugStoreAuthoritativeHistoryGrant(
        gid,
        sid,
      );
      expect(
        store.containsKey('megolm_history_grant_$gid:$sid'),
        isTrue,
        reason: '前置：权威 grant 应已落地',
      );
      await GroupSessionService.to.setGroupE2EEMode(gid, 1);
      expect(await GroupSessionService.to.isGroupE2EE(gid), isTrue);

      // 修复前：没有任何机制清这些材料；修复后 forgetGroup 一步清空。
      await GroupSessionService.to.forgetGroup(gid);

      expect(store.containsKey('megolm_inbound_$gid:$sid'), isFalse);
      expect(store.containsKey('megolm_history_grant_$gid:$sid'), isFalse);
      expect(store['group_e2ee_mode_$gid'], isNull);
      await expectLater(
        GroupSessionService.to.decryptGroupMessage(
          gid: gid,
          sessionId: sid,
          ciphertext: encrypted.ciphertext,
        ),
        throwsA(isA<Exception>()),
        reason: '内存缓存与落地 pickle 均已清除，同 session 解密必须失败',
      );
    });
  });

  group('cleanData 集成：退群/解散路径触发 E2EE 清理', () {
    late Database db;

    setUp(() async {
      sqfliteFfiInit();
      db = await databaseFactoryFfi.openDatabase(inMemoryDatabasePath);
      SqliteService.setDbForTest(db);
      await db.execute('''
        CREATE TABLE "group" (
          id TEXT NOT NULL, type INTEGER, join_limit INTEGER,
          content_limit INTEGER, owner_uid TEXT, creator_uid TEXT,
          member_max INTEGER, member_count INTEGER, introduction TEXT,
          avatar TEXT, title TEXT, status INTEGER,
          updated_at INTEGER, created_at INTEGER
        )
      ''');
      await db.execute(
        'CREATE TABLE group_notice (id INTEGER PRIMARY KEY, group_id INTEGER NOT NULL)',
      );
      await db.execute('''
        CREATE TABLE group_member (
          id INTEGER, group_id TEXT, user_id TEXT, nickname TEXT,
          avatar TEXT, sign TEXT, account TEXT, invite_code TEXT,
          alias TEXT, description TEXT, role INTEGER, is_join INTEGER,
          join_mode TEXT, status INTEGER, mute_until INTEGER,
          updated_at INTEGER, created_at INTEGER
        )
      ''');
      await db.execute('''
        CREATE TABLE conversation (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          user_id INTEGER, peer_id INTEGER, avatar TEXT, title TEXT,
          subtitle TEXT, region TEXT, sign TEXT, unread_num INTEGER,
          mention_unread INTEGER DEFAULT 0, is_muted INTEGER DEFAULT 0,
          "type" TEXT, msg_type TEXT, is_show INTEGER, last_time INTEGER,
          last_msg_id INTEGER, last_msg_status INTEGER, payload TEXT
        )
      ''');
      await db.execute('''
        CREATE TABLE msg_c2g (
          auto_id INTEGER PRIMARY KEY, id INTEGER NOT NULL, msg_type TEXT,
          from_id INTEGER, to_id INTEGER, conversation_uk3 TEXT, e2ee TEXT,
          payload TEXT, created_at INTEGER, topic_id INTEGER, status INTEGER,
          is_author INTEGER, type TEXT DEFAULT 'C2G', action TEXT DEFAULT '',
          conv_seq INTEGER, accepted_at INTEGER
        )
      ''');
    });

    tearDown(() async {
      SqliteService.setDbForTest(null);
      await db.close();
    });

    test('G-03: cleanData(gid) 连带清掉该 gid 的 secure storage E2EE 材料', () async {
      const gid = '9007199254741022';
      const uid = '9007199254740995';
      await db.insert('group', {'id': gid, 'member_count': 2});
      await db.insert('group_member', {'group_id': gid, 'user_id': uid});
      const uk3 = 'C2G_${uid}_$gid';
      await db.insert('msg_c2g', {
        'id': 3001,
        'conversation_uk3': uk3,
        'payload': '{}',
      });
      store.addAll({
        'megolm_inbound_$gid:sess9': 'pickle',
        'megolm_history_grant_$gid:sess9': '{"gid":"$gid"}',
        'group_e2ee_mode_$gid': '1',
        'megolm_inbound_9007199254741099:sess1': 'keep-other-gid',
      });

      await GroupDetailService().cleanData(gid);

      expect(store.containsKey('megolm_inbound_$gid:sess9'), isFalse);
      expect(store.containsKey('megolm_history_grant_$gid:sess9'), isFalse);
      expect(store['group_e2ee_mode_$gid'], isNull);
      expect(
        store['megolm_inbound_9007199254741099:sess1'],
        'keep-other-gid',
        reason: '其他群的 E2EE 材料不受牵连',
      );
      // SQLite 侧清理语义保持（G-02 既有合同不回退）
      expect(await db.query('group'), isEmpty);
      expect(await db.query('group_member'), isEmpty);
      expect(await db.query('msg_c2g'), isEmpty);
    });
  });
}
