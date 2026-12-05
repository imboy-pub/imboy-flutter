import 'dart:convert';
import 'dart:math';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/config/init.dart' show deviceId;
import 'package:imboy/service/compliance_key_service.dart'
    show ComplianceKeyInfo, ComplianceKeyService;
import 'package:imboy/service/e2ee_key_service.dart';
import 'package:imboy/service/group_session_service.dart';
import 'package:imboy/service/olm_session_service.dart'
    show OlmAuthenticationException, kOlmSuite;
import 'package:imboy/service/storage_secure.dart';
import 'package:imboy/service/e2ee_service.dart';
import 'package:imboy/service/e2ee/policy_gate.dart';
import 'package:imboy/service/encryption_mode.dart';
import 'package:imboy/store/api/e2ee_api.dart' show E2EEGroupHistoryGrant;
import 'package:vodozemac/vodozemac.dart' as vod;

import '../vodozemac_native_lib.dart';

/// 生成本设备真实 E2EE 密钥对（生产同款入口，范式同 e2ee_service_test.dart）
Future<Map<String, dynamic>> _setupDeviceKey() async {
  final keyInfo = await E2EEKeyService.generateKeyPair();
  final publicKey = await StorageSecureService.to.getPublicKey();
  return {...keyInfo, 'public_key': publicKey};
}

/// spike 已构建的 vodozemac 宿主动态库（存在才跑 Megolm 全链路用例）

/// vod.init 全进程只能调一次（RustLib 重复初始化会抛错）
bool _vodInited = false;
Future<void> _ensureVod() async {
  if (_vodInited) return;
  await ensureVodozemac();
  GroupSessionService.debugMarkVodReady();
  _vodInited = true;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const storageChannel = MethodChannel(
    'plugins.it_nomads.com/flutter_secure_storage',
  );
  final store = <String, String?>{};

  setUpAll(() async {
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

  group('room key 包裹/解包（纯 Dart，不依赖原生库）', () {
    test(
      'buildRoomKeyPayload v3：设备条目 Olm-only（无 RSA ek）+ meta_version=3',
      () async {
        final keyInfo = await _setupDeviceKey();
        final did = keyInfo['device_id'] as String;
        final kid = keyInfo['key_id'] as String;
        final pem = keyInfo['public_key'] as String;

        final rnd = Random.secure();
        final exported = base64
            .encode(List<int>.generate(165, (_) => rnd.nextInt(256)))
            .replaceAll('=', '');

        final payload = GroupSessionService.buildRoomKeyPayload(
          gid: 'g100',
          sessionId: 'sess_abc',
          exportedKey: exported,
          didToPem: {did: pem, 'other_did': pem},
          didToKid: {did: kid},
        );

        expect(payload['msg_type'], 'e2ee_room_key');
        expect(payload['meta_version'], 3);
        expect(payload['gid'], 'g100');
        expect(payload['session_id'], 'sess_abc');
        expect((payload['keys'] as List).length, 2);

        final entry = GroupSessionService.pickMyKeyEntry(
          payload['keys'] as List,
          did,
        )!;
        expect(entry['kid'], kid);
        expect(entry.containsKey('ek'), isFalse, reason: 'v3 设备条目不含 RSA ek');
        expect(
          entry.containsKey('olm'),
          isFalse,
          reason: 'olm 由 attachOlmWraps 追加，build 阶段无',
        );
      },
    );

    test(
      'wrapSessionKey → unwrapSessionKey 逐字节往返（RSA 原语，供合规/历史 decrypt-only）',
      () async {
        final keyInfo = await _setupDeviceKey();
        final kid = keyInfo['key_id'] as String;
        final pem = keyInfo['public_key'] as String;
        final rnd = Random.secure();
        final exported = base64
            .encode(List<int>.generate(165, (_) => rnd.nextInt(256)))
            .replaceAll('=', '');
        final ek = GroupSessionService.wrapSessionKey(
          exportedKey: exported,
          publicKeyPem: pem,
        );
        final privateKeyPem = await StorageSecureService.to.getPrivateKeyByKid(
          kid,
        );
        final restored = GroupSessionService.unwrapSessionKey(
          ek: ek,
          privateKeyPem: privateKeyPem!,
        );
        expect(restored, exported, reason: '解包后必须与导出 key 逐字节一致（unpadded）');
      },
    );

    test('pickMyKeyEntry 对不在分发列表的设备返回 null', () {
      final entry = GroupSessionService.pickMyKeyEntry([
        {'did': 'a', 'ek': 'x'},
        {'did': 'b', 'ek': 'y'},
      ], 'not_exist');
      expect(entry, isNull);
    });
  });

  group('Megolm 全链路（需要 spike 动态库，缺失自动 skip）', () {
    final hasLib = hasVodozemacTestLib();

    test('encryptGroupMessage 真实发送编排：剔除本机并给远端设备包裹 room key', () async {
      if (!hasLib) {
        markTestSkipped('vodozemac 测试原生库缺失（修复指引见 vodozemac_native_lib.dart）');
        return;
      }
      await _ensureVod();

      const gid = 'g_encrypt_orchestration';
      const senderDid = 'sender_did';
      const peerDid = 'peer_did';
      deviceId = senderDid;
      GroupSessionService.to.clearMemory();
      E2EEService.setGroupDeviceKeyCacheForTest(gid, {
        senderDid: 'sender-pem',
        peerDid: 'peer-pem',
      });
      EncryptionModeService.debugSet(
        mode: EncryptionMode.plaintext,
        initialized: true,
      );
      // AC-17 C2G 套件门：注入设备能力查询（peerDid 有 Olm 身份 → 支持 Megolm）
      GroupSessionService.to.debugGroupSuiteDeviceListLoader = (uid) async => [
        {'device_id': uid == 'uid_peer_did' ? peerDid : senderDid},
      ];
      addTearDown(() {
        GroupSessionService.to.debugGroupSuiteDeviceListLoader = null;
      });

      Map<String, dynamic>? sentRoomKey;
      String? sentChatType;
      String? sentTo;
      GroupSessionService.to.debugRoomKeySender = (chatType, to, payload) {
        sentChatType = chatType;
        sentTo = to;
        sentRoomKey = payload;
      };
      GroupSessionService.to.debugOlmWrap = (did, exportedKey) async =>
          (type: 0, body: 'olm-for-$did');
      addTearDown(() {
        GroupSessionService.to.clearMemory();
        GroupSessionService.to.debugRoomKeySender = null;
        GroupSessionService.to.debugOlmWrap = null;
        E2EEService.clearKeyCacheForTest();
      });

      final encrypted = await GroupSessionService.to.encryptGroupMessage(
        gid: gid,
        plaintext: '群消息生产入口',
      );

      expect(sentChatType, 'C2G');
      expect(sentTo, gid);
      expect(sentRoomKey, isNotNull);
      final keys = sentRoomKey!['keys'] as List;
      expect(keys, hasLength(1));
      final peerEntry = (keys.single as Map).cast<String, dynamic>();
      expect(peerEntry['did'], peerDid);
      expect(peerEntry['olm'], {
        'v': kOlmSuite,
        'type': 0,
        'sid': senderDid,
        'body': 'olm-for-$peerDid',
      });
      expect(
        keys.any((entry) => (entry as Map)['did'] == senderDid),
        isFalse,
        reason: '发送端已经保存自己的 inbound，不应产生 self-to-self room key',
      );
      expect(sentRoomKey!['session_id'], encrypted.sessionId);
      expect(
        await GroupSessionService.to.decryptGroupMessage(
          gid: gid,
          sessionId: encrypted.sessionId,
          ciphertext: encrypted.ciphertext,
        ),
        '群消息生产入口',
      );
    });

    test(
      'failed membership refresh retains stale marker for next send',
      () async {
        if (!hasLib) {
          markTestSkipped('vodozemac test library unavailable');
          return;
        }
        await _ensureVod();
        const gid = 'g_failed_membership_refresh';
        GroupSessionService.to.clearMemory();
        var refreshes = 0;
        E2EEService.debugGroupMemberKeysLoader = (_) async {
          refreshes++;
          return [];
        };
        addTearDown(() {
          GroupSessionService.to.clearMemory();
          E2EEService.debugGroupMemberKeysLoader = null;
          E2EEService.clearKeyCacheForTest();
        });
        GroupSessionService.to.markGroupStale(gid);
        await expectLater(
          GroupSessionService.to.ensureOutboundSession(gid: gid),
          throwsA(isA<Exception>()),
        );
        expect(GroupSessionService.to.debugIsGroupStale(gid), isTrue);
        E2EEService.setGroupDeviceKeyCacheForTest(gid, {
          'old_member': 'old-pem',
        });
        await expectLater(
          GroupSessionService.to.ensureOutboundSession(gid: gid),
          throwsA(isA<Exception>()),
        );
        expect(
          refreshes,
          2,
          reason: 'retry must refresh despite a populated cache',
        );
        expect(GroupSessionService.to.debugIsGroupStale(gid), isTrue);
      },
    );

    test('ensureOutboundSession：建会话不加密不计数，encrypt 复用同一会话', () async {
      if (!hasLib) {
        markTestSkipped('vodozemac 测试原生库缺失（修复指引见 vodozemac_native_lib.dart）');
        return;
      }
      await _ensureVod();

      const gid = 'g_ensure_session';
      const senderDid = 'sender_did';
      const peerDid = 'peer_did';
      deviceId = senderDid;
      GroupSessionService.to.clearMemory();
      E2EEService.setGroupDeviceKeyCacheForTest(gid, {
        senderDid: 'sender-pem',
        peerDid: 'peer-pem',
      });
      EncryptionModeService.debugSet(
        mode: EncryptionMode.plaintext,
        initialized: true,
      );
      // AC-17 C2G 套件门：注入设备能力查询（peerDid 支持 Megolm）
      GroupSessionService.to.debugGroupSuiteDeviceListLoader = (uid) async => [
        {'device_id': uid == 'uid_peer_did' ? peerDid : senderDid},
      ];
      addTearDown(() {
        GroupSessionService.to.debugGroupSuiteDeviceListLoader = null;
      });

      var roomKeyCount = 0;
      GroupSessionService.to.debugRoomKeySender = (chatType, to, payload) =>
          roomKeyCount++;
      GroupSessionService.to.debugOlmWrap = (did, exportedKey) async =>
          (type: 0, body: 'olm-for-$did');
      addTearDown(() {
        GroupSessionService.to.clearMemory();
        GroupSessionService.to.debugRoomKeySender = null;
        GroupSessionService.to.debugOlmWrap = null;
        E2EEService.clearKeyCacheForTest();
      });

      // ensure：rotate 建会话 + 分发恰好一次 room key，全程不加密
      final sessionId = await GroupSessionService.to.ensureOutboundSession(
        gid: gid,
      );
      expect(sessionId, isNotEmpty);
      expect(roomKeyCount, 1, reason: '建会话分发恰好一次 room key');

      // 再次 ensure：会话新鲜 → 不 rotate、不再分发，返回同一 sessionId
      expect(
        await GroupSessionService.to.ensureOutboundSession(gid: gid),
        sessionId,
      );
      expect(roomKeyCount, 1);

      // encrypt 复用 ensure 的会话（双重加密修复的核心契约：
      // header session_ref 与实际加密 session 必须同源），且不触发新分发
      final encrypted = await GroupSessionService.to.encryptGroupMessage(
        gid: gid,
        plaintext: '一',
      );
      expect(encrypted.sessionId, sessionId, reason: 'encrypt 必须复用 ensure 的会话');
      expect(roomKeyCount, 1);

      final encrypted2 = await GroupSessionService.to.encryptGroupMessage(
        gid: gid,
        plaintext: '二',
      );
      expect(encrypted2.sessionId, sessionId);
      expect(roomKeyCount, 1);

      // inbound 在 rotate 时已自持，两条密文均可解
      expect(
        await GroupSessionService.to.decryptGroupMessage(
          gid: gid,
          sessionId: sessionId,
          ciphertext: encrypted.ciphertext,
        ),
        '一',
      );
      expect(
        await GroupSessionService.to.decryptGroupMessage(
          gid: gid,
          sessionId: sessionId,
          ciphertext: encrypted2.ciphertext,
        ),
        '二',
      );
    });

    test('建群会话 → 导出 → 包裹 → 解包 → import → 加解密往返', () async {
      if (!hasLib) {
        markTestSkipped('vodozemac 测试原生库缺失（修复指引见 vodozemac_native_lib.dart）');
        return;
      }
      await _ensureVod();

      final keyInfo = await _setupDeviceKey();
      final kid = keyInfo['key_id'] as String;
      final pem = keyInfo['public_key'] as String;

      // 发送端：建 outbound，encrypt 之前导出（棘轮语义）
      final outbound = vod.GroupSession();
      final sessionId = outbound.sessionId;
      final exported = outbound.toInbound().exportAt(0);
      expect(exported, isNotNull);

      // 接收端：解包 → import → 解密（以 RSA 原语往返模拟 Olm 分发得到同一 exported）
      final privateKeyPem = await StorageSecureService.to.getPrivateKeyByKid(
        kid,
      );
      final ek = GroupSessionService.wrapSessionKey(
        exportedKey: exported!,
        publicKeyPem: pem,
      );
      final restored = GroupSessionService.unwrapSessionKey(
        ek: ek,
        privateKeyPem: privateKeyPem!,
      );

      final inbound = vod.InboundGroupSession.import(restored);
      expect(inbound.sessionId, sessionId);

      final ct1 = outbound.encrypt('群消息一');
      final ct2 = outbound.encrypt('群消息二');
      expect(inbound.decrypt(ct1).plaintext, '群消息一');
      expect(inbound.decrypt(ct2).plaintext, '群消息二');

      // rotate 语义：新建 session 后旧 inbound 解不开新密文
      final rotated = vod.GroupSession();
      expect(rotated.sessionId, isNot(sessionId));
      final ct3 = rotated.encrypt('rotate 后的消息');
      expect(() => inbound.decrypt(ct3), throwsA(anything));
    });

    // H1 回归守护：收到 e2ee_room_key 只存 inbound 供解密，绝不翻转群策略旗标。
    // （e2ee_room_key 是任意成员可发的具名 action，据此翻旗标 = 越权 + 不可逆 DoS）
    test('handleRoomKeyMessage 存 inbound 可解密，但不翻转 e2ee 旗标', () async {
      if (!hasLib) {
        markTestSkipped('vodozemac 测试原生库缺失（修复指引见 vodozemac_native_lib.dart）');
        return;
      }
      await _ensureVod();

      final keyInfo = await _setupDeviceKey();
      final did = keyInfo['device_id'] as String;
      final kid = keyInfo['key_id'] as String;
      final pem = keyInfo['public_key'] as String;
      deviceId = did; // handleRoomKeyMessage 按全局 deviceId 找本设备条目

      // AC-18：群域 gid 用数字（生产 gid 为 TSID 数字串，授权区间锚定数字域）；
      // 注入权威 grant loader（handleRoomKeyMessage 群域强制 grant 验证）。
      const gid = '9101';
      final outbound = vod.GroupSession();
      final sessionId = outbound.sessionId;
      final exported = outbound.toInbound().exportAt(0)!;
      final payload = GroupSessionService.buildRoomKeyPayload(
        gid: gid,
        sessionId: sessionId,
        exportedKey: exported,
        didToPem: {did: pem},
        didToKid: {did: kid},
      );
      // E2EE-011：room-key v3 Olm-only。注入 olm 子对象 + 收端 Olm 解包器
      // （返回真实 exported 供 import）；不再依赖 RSA ek 传输。
      GroupSessionService.to.debugOlmUnwrap = (a, b, c, d) async => exported;
      addTearDown(() => GroupSessionService.to.debugOlmUnwrap = null);
      GroupSessionService.to.debugHistoryGrantLoader = (g, sid) async =>
          E2EEGroupHistoryGrant(
            gid: g,
            sessionId: sid,
            generationNo: 1,
            startSeq: 1,
            endSeq: 100,
          );
      addTearDown(() => GroupSessionService.to.debugHistoryGrantLoader = null);
      await GroupSessionService.attachOlmWraps(
        keys: payload['keys'] as List,
        exportedKey: exported,
        senderDeviceId: 'sender_dev',
        olmWrap: (dd, ek) async => (type: 0, body: 'OLM_CT'),
      );

      // 旗标处理前为 false
      expect(await GroupSessionService.to.isGroupE2EE(gid), isFalse);

      await GroupSessionService.to.handleRoomKeyMessage({
        'from': 'attacker_uid',
        'to': gid,
        'type': 'C2G',
        'payload': payload,
      });

      // 断言①：旗标未被非法翻转（H1）
      expect(
        await GroupSessionService.to.isGroupE2EE(gid),
        isFalse,
        reason: '收 room key 不得据此开启群 E2EE 强制加密（越权 + 不可逆）',
      );
      // 断言②：inbound 已正确存储，收到的群密文能解开
      final ct = outbound.encrypt('攻击者也能合法分发 key，但只能解密不能改策略');
      final plain = await GroupSessionService.to.decryptGroupMessage(
        gid: gid,
        sessionId: sessionId,
        ciphertext: ct,
      );
      expect(plain, '攻击者也能合法分发 key，但只能解密不能改策略');
    });
  });

  group('C2C 单聊 Megolm（发送路径全量新方案）', () {
    test(
      'buildRoomKeyPayload 无 gid → C2C 形态（scope=c2c）+ extraKeys 追加',
      () async {
        final keyInfo = await _setupDeviceKey();
        final did = keyInfo['device_id'] as String;
        final kid = keyInfo['key_id'] as String;
        final pem = keyInfo['public_key'] as String;

        final rnd = Random.secure();
        final exported = base64
            .encode(List<int>.generate(165, (_) => rnd.nextInt(256)))
            .replaceAll('=', '');

        final compliance = GroupSessionService.complianceEntryFor(
          exportedKey: exported,
          key: ComplianceKeyInfo(
            keyId: 'ck_v1',
            publicKey: pem, // 用设备公钥充当合规公钥，便于用配对私钥验证往返
            fetchedAt: DateTime.now(),
          ),
        );
        final payload = GroupSessionService.buildRoomKeyPayload(
          sessionId: 'sess_c2c',
          exportedKey: exported,
          didToPem: {did: pem},
          didToKid: {did: kid},
          extraKeys: [compliance],
        );

        expect(payload.containsKey('gid'), isFalse);
        expect(payload['scope'], 'c2c');
        expect((payload['keys'] as List).length, 2);

        // 合规条目可用合规私钥解包出同一 session key（审计侧可导入解密）
        final auditEntry = GroupSessionService.pickMyKeyEntry(
          payload['keys'] as List,
          'compliance-audit',
        );
        expect(auditEntry, isNotNull);
        expect(auditEntry!['kid'], 'ck_v1');
        final privateKeyPem = await StorageSecureService.to.getPrivateKeyByKid(
          kid,
        );
        final restored = GroupSessionService.unwrapSessionKey(
          ek: auditEntry['ek'] as String,
          privateKeyPem: privateKeyPem!,
        );
        expect(restored, exported);
      },
    );

    test(
      'C2C room key → handleRoomKeyMessage → decryptC2CMessage 全链路往返',
      () async {
        final hasLib = hasVodozemacTestLib();
        if (!hasLib) {
          markTestSkipped('vodozemac 测试原生库缺失（修复指引见 vodozemac_native_lib.dart）');
          return;
        }
        await _ensureVod();

        final keyInfo = await _setupDeviceKey();
        final did = keyInfo['device_id'] as String;
        final kid = keyInfo['key_id'] as String;
        final pem = keyInfo['public_key'] as String;
        deviceId = did;

        // 发送端（对端 uid=peer_1）：建二人会话，encrypt 前导出
        final outbound = vod.GroupSession();
        final sessionId = outbound.sessionId;
        final exported = outbound.toInbound().exportAt(0)!;
        final payload = GroupSessionService.buildRoomKeyPayload(
          sessionId: sessionId,
          exportedKey: exported,
          didToPem: {did: pem},
          didToKid: {did: kid},
        );
        // E2EE-011：C2C room-key v3 Olm-only。注入 olm + 收端 Olm 解包器。
        GroupSessionService.to.debugOlmUnwrap = (a, b, c, d) async => exported;
        addTearDown(() => GroupSessionService.to.debugOlmUnwrap = null);
        await GroupSessionService.attachOlmWraps(
          keys: payload['keys'] as List,
          exportedKey: exported,
          senderDeviceId: 'sender_dev',
          olmWrap: (dd, ek) async => (type: 0, body: 'OLM_CT'),
        );

        // 接收端：C2C 消息 data['to'] 是本端 uid，严禁被当作会话域
        await GroupSessionService.to.handleRoomKeyMessage({
          'from': 'peer_1',
          'to': 'my_uid_should_not_be_scope',
          'type': 'C2C',
          'payload': payload,
        });

        final ct = outbound.encrypt('单聊 Megolm 消息');
        final plain = await GroupSessionService.to.decryptC2CMessage(
          sessionId: sessionId,
          ciphertext: ct,
        );
        expect(plain, '单聊 Megolm 消息');

        // 域隔离：同 sessionId 的群域查不到（未污染群存储命名空间）
        await expectLater(
          GroupSessionService.to.decryptGroupMessage(
            gid: 'my_uid_should_not_be_scope',
            sessionId: sessionId,
            ciphertext: ct,
          ),
          throwsA(anything),
        );
      },
    );

    // 安全回归（发现1 HIGH）：域混淆注入必须被拒——攻击者以 type=C2G,to=群A
    // 发送，但 payload.gid=群B，不得写入群 B 的 Megolm 命名空间。
    test('域混淆：type/to 与 payload.gid 不一致的群 room key 被丢弃', () async {
      final hasLib = hasVodozemacTestLib();
      if (!hasLib) {
        markTestSkipped('vodozemac 测试原生库缺失（修复指引见 vodozemac_native_lib.dart）');
        return;
      }
      await _ensureVod();

      final keyInfo = await _setupDeviceKey();
      final did = keyInfo['device_id'] as String;
      final kid = keyInfo['key_id'] as String;
      final pem = keyInfo['public_key'] as String;
      deviceId = did;

      const victimGid = 'g_victim_B';
      final outbound = vod.GroupSession();
      final sessionId = outbound.sessionId;
      final exported = outbound.toInbound().exportAt(0)!;
      // payload 声明目标群 B，但传输层 to=群 A（攻击者有权限的群）
      final payload = GroupSessionService.buildRoomKeyPayload(
        gid: victimGid,
        sessionId: sessionId,
        exportedKey: exported,
        didToPem: {did: pem},
        didToKid: {did: kid},
      );

      await GroupSessionService.to.handleRoomKeyMessage({
        'from': 'attacker_uid',
        'to': 'g_attacker_A', // ≠ payload.gid
        'type': 'C2G',
        'payload': payload,
      });

      // 断言：群 B 命名空间未被写入伪造 session（解密应失败）
      final ct = outbound.encrypt('注入的伪造消息');
      await expectLater(
        GroupSessionService.to.decryptGroupMessage(
          gid: victimGid,
          sessionId: sessionId,
          ciphertext: ct,
        ),
        throwsA(anything),
        reason: '域不匹配的 room key 不得写入声明群的存储命名空间',
      );
    });

    // C2C key 若从 C2G 通道到达（通道混淆）必须被拒
    test('通道混淆：scope=c2c 的 room key 从 C2G 通道到达被丢弃', () async {
      final hasLib = hasVodozemacTestLib();
      if (!hasLib) {
        markTestSkipped('vodozemac 测试原生库缺失（修复指引见 vodozemac_native_lib.dart）');
        return;
      }
      await _ensureVod();

      final keyInfo = await _setupDeviceKey();
      final did = keyInfo['device_id'] as String;
      final kid = keyInfo['key_id'] as String;
      final pem = keyInfo['public_key'] as String;
      deviceId = did;

      final outbound = vod.GroupSession();
      final sessionId = outbound.sessionId;
      final exported = outbound.toInbound().exportAt(0)!;
      final payload = GroupSessionService.buildRoomKeyPayload(
        sessionId: sessionId, // 无 gid → scope=c2c
        exportedKey: exported,
        didToPem: {did: pem},
        didToKid: {did: kid},
      );

      await GroupSessionService.to.handleRoomKeyMessage({
        'from': 'attacker_uid',
        'to': 'some_group',
        'type': 'C2G', // c2c payload 走群通道 → 拒
        'payload': payload,
      });

      final ct = outbound.encrypt('通道混淆消息');
      await expectLater(
        GroupSessionService.to.decryptC2CMessage(
          sessionId: sessionId,
          ciphertext: ct,
        ),
        throwsA(anything),
        reason: 'c2c room key 只能从 C2C 通道到达',
      );
    });
  });

  // ADR 13 room-key-over-Olm 双包（fake 注入，纯 Dart wiring，不依赖真 Olm）。
  // 真 vodozemac Olm round-trip（T-13-04）见 test/integration/room_key_olm_roundtrip_test.dart。
  group('ADR13 room-key-over-Olm 双包（fake 注入 wiring）', () {
    // fake 发送侧 Olm 包裹器：no_olm_did 返回 null（模拟对端无 Olm 身份）
    Future<OlmWrapped?> fakeOlmWrap(String did, String key) async {
      if (did == 'no_olm_did') return null;
      return (type: 0, body: 'OLM_CT[$did]');
    }

    String randomExported() => base64
        .encode(List<int>.generate(165, (_) => Random.secure().nextInt(256)))
        .replaceAll('=', '');

    test('T-13-01/05/07 attachOlmWraps：双包 + 无 Olm 回退 + 合规保持 RSA', () async {
      final keyInfo = await _setupDeviceKey();
      final did = keyInfo['device_id'] as String;
      final kid = keyInfo['key_id'] as String;
      final pem = keyInfo['public_key'] as String;
      final exported = randomExported();
      final compliance = GroupSessionService.complianceEntryFor(
        exportedKey: exported,
        key: ComplianceKeyInfo(
          keyId: 'ck1',
          publicKey: pem,
          fetchedAt: DateTime.now(),
        ),
      );
      final payload = GroupSessionService.buildRoomKeyPayload(
        gid: 'g13',
        sessionId: 'sess13',
        exportedKey: exported,
        didToPem: {did: pem, 'no_olm_did': pem},
        didToKid: {did: kid},
        extraKeys: [compliance],
      );
      await GroupSessionService.attachOlmWraps(
        keys: payload['keys'] as List,
        exportedKey: exported,
        senderDeviceId: 'my_device_A',
        olmWrap: fakeOlmWrap,
      );
      final keys = (payload['keys'] as List).cast<Map<String, dynamic>>();
      final mine = keys.firstWhere((k) => k['did'] == did);
      final noOlm = keys.firstWhere((k) => k['did'] == 'no_olm_did');
      final audit = keys.firstWhere((k) => k['did'] == 'compliance-audit');

      // T-13-01：Olm-capable 条目 Olm-only（olm{v,type,sid,body}，无 RSA ek）
      expect(mine.containsKey('ek'), isFalse, reason: 'v3 Olm-only：无 RSA ek');
      final olm = mine['olm'] as Map;
      expect(olm['v'], 'OLM.V1');
      expect(olm['type'], 0);
      expect(olm['sid'], 'my_device_A');
      expect(olm['body'], 'OLM_CT[$did]');
      // T-13-05：对端无 Olm 身份 → 无 olm 无 ek（接收侧 v3 跳过，不回退 RSA）
      expect(noOlm.containsKey('olm'), isFalse);
      expect(noOlm.containsKey('ek'), isFalse, reason: '无 Olm 设备不再有 RSA ek 兜底');
      // T-13-07：合规审计条目恒 RSA（ADR 18，非降级回退），无 olm
      expect(audit['wrap_alg'], 'RSA-OAEP-256');
      expect(audit.containsKey('olm'), isFalse);
    });

    test('attachOlmWraps：senderDeviceId 为空 → 全部仅 RSA（无法填 sid）', () async {
      final keyInfo = await _setupDeviceKey();
      final did = keyInfo['device_id'] as String;
      final pem = keyInfo['public_key'] as String;
      final payload = GroupSessionService.buildRoomKeyPayload(
        gid: 'g13b',
        sessionId: 's',
        exportedKey: 'AAAA',
        didToPem: {did: pem},
        didToKid: {did: 'k'},
      );
      await GroupSessionService.attachOlmWraps(
        keys: payload['keys'] as List,
        exportedKey: 'AAAA',
        senderDeviceId: '',
        olmWrap: fakeOlmWrap,
      );
      expect(
        ((payload['keys'] as List).first as Map).containsKey('olm'),
        isFalse,
      );
    });

    test('严格模式：发送设备自身跳过 self-to-self Olm 包裹', () async {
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

      final keys = <Map<String, dynamic>>[
        {'did': 'sender_device', 'kid': 'sender_kid'},
        {'did': 'peer_device', 'kid': 'peer_kid'},
      ];
      final wrappedDids = <String>[];

      await GroupSessionService.attachOlmWraps(
        keys: keys,
        exportedKey: 'EXPORTED_ROOM_KEY',
        senderDeviceId: 'sender_device',
        olmWrap: (did, key) async {
          wrappedDids.add(did);
          return (type: 1, body: 'OLM[$did]');
        },
      );

      expect(wrappedDids, ['peer_device']);
      expect(keys[0].containsKey('olm'), isFalse);
      expect((keys[1]['olm'] as Map)['sid'], 'sender_device');
    });

    test('T-13-03 接收侧优先 Olm：olm 有效 → 用 Olm，不走 RSA', () async {
      var olmCalled = false;
      GroupSessionService.to.debugOlmUnwrap = (uid, sid, type, body) async {
        olmCalled = true;
        return 'EXPORTED_VIA_OLM';
      };
      addTearDown(() => GroupSessionService.to.debugOlmUnwrap = null);
      final entry = {
        'did': 'd',
        'kid': 'k',
        'wrap_alg': 'RSA-OAEP-256',
        'ek': 'RSA_EK',
        'olm': {'v': 'OLM.V1', 'type': 1, 'sid': 'sender_dev', 'body': 'CT'},
      };
      final r = await GroupSessionService.to.debugUnwrapEntry(
        entry,
        senderUid: 'peer',
      );
      expect(olmCalled, isTrue);
      expect(r, 'EXPORTED_VIA_OLM');
    });

    // E2EE-011：T-13-08 拆为「v3 Strict 拒绝」+「明确 legacy decrypt-only」两组。
    // v3（olmRequired=true，默认）下 5 类降级攻击的 RSA unwrap 调用次数必须为 0。
    test('E2EE-011 v3：删除 olm 子对象 → 拒绝，不回退 RSA（保留 ek 也不 RSA）', () async {
      final keyInfo = await _setupDeviceKey();
      final did = keyInfo['device_id'] as String;
      final kid = keyInfo['key_id'] as String;
      final pem = keyInfo['public_key'] as String;
      final ek = GroupSessionService.wrapSessionKey(
        exportedKey: randomExported(),
        publicKeyPem: pem,
      );
      // olm 被服务端剥离，只留 RSA ek（下游诱导 RSA 回退）。
      final entry = {
        'did': did,
        'kid': kid,
        'wrap_alg': 'RSA-OAEP-256',
        'ek': ek,
      };
      final r = await GroupSessionService.to.debugUnwrapEntry(
        entry,
        senderUid: 'peer',
      );
      expect(r, isNull, reason: 'v3 删除 olm 必须拒绝，即使 ek 可用也不 RSA');
    });

    test('E2EE-011 v3：olm 缺 sid → 拒绝，不尝试 Olm、不回退 RSA', () async {
      final keyInfo = await _setupDeviceKey();
      final did = keyInfo['device_id'] as String;
      final kid = keyInfo['key_id'] as String;
      final pem = keyInfo['public_key'] as String;
      final ek = GroupSessionService.wrapSessionKey(
        exportedKey: randomExported(),
        publicKeyPem: pem,
      );
      var olmCalled = false;
      GroupSessionService.to.debugOlmUnwrap = (a, b, c, d) async {
        olmCalled = true;
        return 'X';
      };
      addTearDown(() => GroupSessionService.to.debugOlmUnwrap = null);
      final entry = {
        'did': did,
        'kid': kid,
        'wrap_alg': 'RSA-OAEP-256',
        'ek': ek,
        'olm': {'v': 'OLM.V1', 'type': 0, 'body': 'CT'}, // 缺 sid
      };
      final r = await GroupSessionService.to.debugUnwrapEntry(
        entry,
        senderUid: 'peer',
      );
      expect(olmCalled, isFalse, reason: '缺 sid 不应尝试 Olm');
      expect(r, isNull, reason: 'v3 缺 sid 拒绝，不回退 RSA');
    });

    test('E2EE-011 v3：olm 伪造 sid（Olm 认证失败）→ 拒绝，不回退 RSA', () async {
      final keyInfo = await _setupDeviceKey();
      final did = keyInfo['device_id'] as String;
      final kid = keyInfo['key_id'] as String;
      final pem = keyInfo['public_key'] as String;
      final ek = GroupSessionService.wrapSessionKey(
        exportedKey: randomExported(),
        publicKeyPem: pem,
      );
      GroupSessionService.to.debugOlmUnwrap = (a, b, c, d) async =>
          throw OlmAuthenticationException('forged sid');
      addTearDown(() => GroupSessionService.to.debugOlmUnwrap = null);
      final entry = {
        'did': did,
        'kid': kid,
        'wrap_alg': 'RSA-OAEP-256',
        'ek': ek,
        'olm': {'v': 'OLM.V1', 'type': 1, 'sid': 'forged', 'body': 'CT'},
      };
      final r = await GroupSessionService.to.debugUnwrapEntry(
        entry,
        senderUid: 'peer',
      );
      expect(r, isNull, reason: 'v3 伪造 sid 认证失败拒绝，不回退 RSA');
    });

    test('E2EE-011 v3：Olm 会话不可用（普通异常）→ 拒绝，不回退 RSA', () async {
      final keyInfo = await _setupDeviceKey();
      final did = keyInfo['device_id'] as String;
      final kid = keyInfo['key_id'] as String;
      final pem = keyInfo['public_key'] as String;
      final ek = GroupSessionService.wrapSessionKey(
        exportedKey: randomExported(),
        publicKeyPem: pem,
      );
      GroupSessionService.to.debugOlmUnwrap = (a, b, c, d) async =>
          throw Exception('no session');
      addTearDown(() => GroupSessionService.to.debugOlmUnwrap = null);
      final entry = {
        'did': did,
        'kid': kid,
        'wrap_alg': 'RSA-OAEP-256',
        'ek': ek,
        'olm': {'v': 'OLM.V1', 'type': 0, 'sid': 'sender', 'body': 'CT'},
      };
      final r = await GroupSessionService.to.debugUnwrapEntry(
        entry,
        senderUid: 'peer',
      );
      expect(r, isNull, reason: 'v3 会话不可用拒绝，不回退 RSA');
    });

    test(
      'E2EE-011 legacy decrypt-only：明确 legacy 版本 olm 缺 sid → RSA 读历史',
      () async {
        final keyInfo = await _setupDeviceKey();
        final did = keyInfo['device_id'] as String;
        final kid = keyInfo['key_id'] as String;
        final pem = keyInfo['public_key'] as String;
        final exported = randomExported();
        final ek = GroupSessionService.wrapSessionKey(
          exportedKey: exported,
          publicKeyPem: pem,
        );
        final entry = {
          'did': did,
          'kid': kid,
          'wrap_alg': 'RSA-OAEP-256',
          'ek': ek,
          'olm': {'v': 'OLM.V1', 'type': 0, 'body': 'CT'}, // 缺 sid
        };
        final r = await GroupSessionService.to.debugUnwrapEntry(
          entry,
          senderUid: 'peer',
          olmRequired: false,
        );
        expect(r, exported, reason: 'legacy decrypt-only 缺 sid 回退 RSA 读历史密文');
      },
    );

    test('Olm 认证失败 → 拒绝，不降级 RSA（防 downgrade）', () async {
      final keyInfo = await _setupDeviceKey();
      final did = keyInfo['device_id'] as String;
      final kid = keyInfo['key_id'] as String;
      final pem = keyInfo['public_key'] as String;
      final exported = randomExported();
      final ek = GroupSessionService.wrapSessionKey(
        exportedKey: exported,
        publicKeyPem: pem,
      );
      GroupSessionService.to.debugOlmUnwrap = (a, b, c, d) async =>
          throw OlmAuthenticationException('mac fail');
      addTearDown(() => GroupSessionService.to.debugOlmUnwrap = null);
      final entry = {
        'did': did,
        'kid': kid,
        'wrap_alg': 'RSA-OAEP-256',
        'ek': ek,
        'olm': {'v': 'OLM.V1', 'type': 1, 'sid': 'sender', 'body': 'TAMPERED'},
      };
      final r = await GroupSessionService.to.debugUnwrapEntry(
        entry,
        senderUid: 'peer',
      );
      expect(r, isNull, reason: 'auth 失败必须拒绝，即使 ek 可用也不降级');
    });
  });

  group('Compliance E2EE Fail-Closed (HOTFIX-02)', () {
    test(
      'compliance_e2ee 模式：合规公钥获取失败/缺失 → fail-closed 强退并抛 E2eeSecurityException',
      () async {
        await _ensureVod();

        // 1. 设置加密模式为 compliance_e2ee
        EncryptionModeService.debugSet(
          mode: EncryptionMode.complianceE2ee,
          initialized: true,
        );
        addTearDown(() {
          EncryptionModeService.debugSet(
            mode: EncryptionMode.plaintext,
            initialized: false,
          );
        });

        // 2. 清除合规公钥缓存，且不注入任何合规公钥模拟，从而模拟获取失败/缺失
        ComplianceKeyService.instance.clearCache();

        // INT-02 身份守卫与本用例的合规 fail-closed 断言正交：按本文件
        // 既有模式注入 debugOlmWrap 跳过真实 Olm 身份/包装路径，让流程
        // 照常到达 compliance key 缺失爆点（_complianceKeyEntry）。
        GroupSessionService.to.debugOlmWrap = (did, exportedKey) async =>
            (type: 0, body: 'olm-for-$did');
        addTearDown(() => GroupSessionService.to.debugOlmWrap = null);

        // 3. 准备基本发送要素并注入本地公钥缓存，绕过 API 接口
        final keyInfo = await _setupDeviceKey();
        final did = keyInfo['device_id'] as String;
        final pem = keyInfo['public_key'] as String;
        deviceId = did;

        E2EEService.setGroupDeviceKeyCacheForTest('g_compliance_fail_closed', {
          did: pem,
        });
        addTearDown(() => E2EEService.clearKeyCacheForTest());

        // 4. 调用加密流程，应该直接 fail-closed 抛出 E2eeSecurityException，不退回明文或设备加密
        expect(
          () async {
            await GroupSessionService.to.encryptGroupMessage(
              gid: 'g_compliance_fail_closed',
              plaintext: 'secret message',
            );
          },
          throwsA(
            isA<E2eeSecurityException>().having(
              (e) => e.reason,
              'reason',
              'compliance_key_unavailable',
            ),
          ),
        );
      },
    );
  });

  group('Strict Olm-Wrap Fail-Closed (HOTFIX-03)', () {
    test('strictE2ee 模式：senderDeviceId 为空 → 抛 E2eeSecurityException(sender_device_id_missing)', () async {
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

      final payload = GroupSessionService.buildRoomKeyPayload(
        gid: 'g_strict_fail',
        sessionId: 'sess_strict',
        exportedKey: 'AAAA',
        didToPem: {'did1': 'pem1'},
        didToKid: {'did1': 'kid1'},
      );

      expect(
        () async {
          await GroupSessionService.attachOlmWraps(
            keys: payload['keys'] as List,
            exportedKey: 'AAAA',
            senderDeviceId: '',
            olmWrap: (did, key) async => null,
          );
        },
        throwsA(
          isA<E2eeSecurityException>().having(
            (e) => e.reason,
            'reason',
            'sender_device_id_missing',
          ),
        ),
      );
    });

    test(
      'strictE2ee 模式：olmWrap 异常 → 抛 E2eeSecurityException(olm_wrap_failed)',
      () async {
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

        final payload = GroupSessionService.buildRoomKeyPayload(
          gid: 'g_strict_fail2',
          sessionId: 'sess_strict2',
          exportedKey: 'AAAA',
          didToPem: {'did1': 'pem1'},
          didToKid: {'did1': 'kid1'},
        );

        expect(
          () async {
            await GroupSessionService.attachOlmWraps(
              keys: payload['keys'] as List,
              exportedKey: 'AAAA',
              senderDeviceId: 'my_device_id',
              olmWrap: (did, key) async {
                throw Exception('wrap error');
              },
            );
          },
          throwsA(
            isA<E2eeSecurityException>().having(
              (e) => e.reason,
              'reason',
              startsWith('olm_wrap_failed'),
            ),
          ),
        );
      },
    );

    test('strictE2ee 模式：olmWrap 返回 null → 抛 E2eeSecurityException(olm_wrap_failed)', () async {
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

      final payload = GroupSessionService.buildRoomKeyPayload(
        gid: 'g_strict_fail3',
        sessionId: 'sess_strict3',
        exportedKey: 'AAAA',
        didToPem: {'did1': 'pem1'},
        didToKid: {'did1': 'kid1'},
      );

      expect(
        () async {
          await GroupSessionService.attachOlmWraps(
            keys: payload['keys'] as List,
            exportedKey: 'AAAA',
            senderDeviceId: 'my_device_id',
            olmWrap: (did, key) async => null,
          );
        },
        throwsA(
          isA<E2eeSecurityException>().having(
            (e) => e.reason,
            'reason',
            startsWith('olm_wrap_failed'),
          ),
        ),
      );
    });
  });
}
