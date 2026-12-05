/// E2EE-061 Slice 4（接线刀）—— 上传路径的封装判定与绑定输入验收
///
/// 本刀把 Slice 2/3/4a/4b 的积木接进 `ChatAttachmentHandler`：
/// message_id 提前到上传之前生成、按闸门决定是否传 `seal`、descriptor 进
/// **加密** payload。
///
/// 上传动作本身依赖文件 IO 与静态 `AttachmentApi`，本文件用源码契约锁住八个
/// 生产入口的 anchor/final message ID 同值，再用纯函数与注入 seam 验证判定、
/// 绑定输入和 meta 哈希；真实网络、对象存储与设备文件生命周期仍需真机证据。
library;

import 'dart:io';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:flutter_chat_core/flutter_chat_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:imboy/component/http/http_response.dart';
import 'package:imboy/page/chat/chat/attachment_handler.dart';
import 'package:imboy/service/e2ee/ai_plaintext_gate.dart';
import 'package:imboy/service/e2ee/attachment_binding.dart';
import 'package:imboy/service/e2ee/attachment_seal_policy.dart';
import 'package:imboy/service/e2ee/policy_gate.dart';
import 'package:imboy/service/e2ee/outbound_encryption_policy.dart';
import 'package:imboy/service/encryption_mode.dart';
import 'package:imboy/service/sqlite.dart';
import 'package:imboy/store/api/attachment_api.dart';
import 'package:imboy/utils/conversation_uk3_generator.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:wechat_assets_picker/wechat_assets_picker.dart'
    show AssetEntity;

part 'attachment_seal_optional_group_cases.dart';

ChatAttachmentHandler _handler({
  required String type,
  required String peerId,
  required String selfUid,
  bool sealRollout = true,
}) => ChatAttachmentHandler(
  peerId: peerId,
  type: type,
  conversationUk3: ConversationUk3Generator.generateSmart(
    type: type,
    currentUserId: selfUid,
    peerId: peerId,
  ),
  currentUserOverride: User(id: selfUid, name: 'self'),
  sealRollout: sealRollout,
  onMessageCreated: (Message m) async => true,
);

AttachmentSealRequest? _build({
  bool rollout = true,
  bool encrypted = true,
  String messageId = 'msg-1',
  String conversationId = 'c2c:1:2',
  String senderUid = '1001',
  String attachmentId = 'image',
}) => ChatAttachmentHandler.buildSealRequest(
  rolloutEnabled: rollout,
  payloadWillBeEncrypted: encrypted,
  messageId: messageId,
  conversationId: conversationId,
  senderUid: senderUid,
  attachmentId: attachmentId,
);

void main() {
  _registerOptionalGroupAttachmentTests();

  test('群聊上传的 8 个生产入口复用同一 messageId 作为 anchor 与最终消息 ID', () {
    final source = File('lib/page/chat/chat/attachment_handler.dart')
        .readAsStringSync();

    expect(
      RegExp(r'anchorMsgId:\s*messageId,').allMatches(source),
      hasLength(9),
      reason: '文件、图片、视频/缩略图、语音、位置上传都必须携带 anchor_msg_id',
    );

    final flows = <RegExp>[
      RegExp(
        r'uploadFile\(.*?anchorMsgId:\s*messageId,.*?FileMessage\(.*?id:\s*messageId,',
        dotAll: true,
      ),
      RegExp(
        r'uploadCameraAsset\(.*?uploadImageEntityViaPresign\(.*?anchorMsgId:\s*messageId,.*?handleImageUploadPresign\(.*?messageId:\s*messageId,',
        dotAll: true,
      ),
      RegExp(
        r"uploadCameraAsset\(.*?final thumbSeal = await _sealFor\(messageId,\s*'video_thumb'\);"
        r'.*?uploadVideoViaPresign\(.*?anchorMsgId:\s*messageId,'
        r'.*?thumbSeal:\s*thumbSeal,.*?handleVideoUpload\(.*?messageId:\s*messageId,',
        dotAll: true,
      ),
      RegExp(
        r'_uploadImageBytes\(.*?anchorMsgId:\s*messageId,.*?ImageMessage\(.*?id:\s*messageId,',
        dotAll: true,
      ),
      RegExp(
        r"uploadCameraFile\(.*?final thumbSeal = await _sealFor\(messageId,\s*'video_thumb'\);"
        r'.*?uploadVideoFileViaPresign\(.*?anchorMsgId:\s*messageId,'
        r'.*?thumbSeal:\s*thumbSeal,.*?handleVideoUpload\(.*?messageId:\s*messageId,',
        dotAll: true,
      ),
      RegExp(
        r'uploadSelectedAsset\(.*?uploadImageEntityViaPresign\(.*?anchorMsgId:\s*messageId,.*?handleImageUploadPresign\(.*?messageId:\s*messageId,',
        dotAll: true,
      ),
      RegExp(
        r"uploadSelectedAsset\(.*?final thumbSeal = await _sealFor\(messageId,\s*'video_thumb'\);"
        r'.*?uploadVideoViaPresign\(.*?anchorMsgId:\s*messageId,'
        r'.*?thumbSeal:\s*thumbSeal,.*?handleSelectedVideoUpload\(.*?messageId:\s*messageId,',
        dotAll: true,
      ),
      RegExp(
        r'handleVoiceSelection\(.*?anchorMsgId:\s*messageId,.*?AudioMessage\(.*?id:\s*messageId,',
        dotAll: true,
      ),
      RegExp(
        r'handleLocationSelection\(.*?CustomMessage\(.*?id:\s*messageId,.*?anchorMsgId:\s*messageId,',
        dotAll: true,
      ),
    ];

    for (final flow in flows) {
      expect(source, matches(flow));
    }
  });

  group('1. buildSealRequest：正向可用性（防「恒 null 也满分」）', () {
    test('全部就绪时确实封装，且绑定值就是方案甲的那个值', () {
      final req = _build();
      expect(req, isNotNull);
      expect(
        req!.bindingHash,
        equals(
          AttachmentBinding.compute(
            messageId: 'msg-1',
            conversationId: 'c2c:1:2',
            senderUid: '1001',
          ),
        ),
      );
      expect(req.attachmentId, equals('image'));
      expect(req.chunkSize, equals(1024 * 1024)); // 拍板 ③
    });

    test('message_id 不同 → 绑定值不同（ATT-01 的锚点确实穿过来了）', () {
      final a = _build(messageId: 'msg-a')!.bindingHash;
      final b = _build(messageId: 'msg-b')!.bindingHash;
      expect(a, isNot(equals(b)));
    });
  });

  group('2. buildSealRequest：fail-closed 矩阵', () {
    test('⚠️ payload 不会被加密 → 绝不封装（content key 会明文出网）', () {
      expect(_build(encrypted: false), isNull);
    });

    test('推出开关关闭 → 不封装（Slice 6 未接线前的默认态）', () {
      expect(_build(rollout: false), isNull);
    });

    test('message_id 为空 → 不封装', () {
      expect(_build(messageId: ''), isNull);
    });

    test('conversation_id 为空 → 不封装', () {
      expect(_build(conversationId: ''), isNull);
    });

    test('sender_uid 为空 → 不封装', () {
      expect(_build(senderUid: ''), isNull);
    });
  });

  group('3. 绑定用的 conversation_id 必须两端一致', () {
    test('⚠️⚠️ C2G 不得用 conversationUk3——它含本机 uid，逐用户不同', () {
      final sender = _handler(type: 'C2G', peerId: 'g-9', selfUid: '1001');
      final receiver = _handler(type: 'C2G', peerId: 'g-9', selfUid: '2002');

      // uk3 两端不同：直接拿它当绑定输入，群附件除发送者外无人能开
      expect(sender.conversationUk3, isNot(equals(receiver.conversationUk3)));
      // 实际用的值两端一致
      expect(sender.sealConversationId, equals('g-9'));
      expect(receiver.sealConversationId, equals('g-9'));
    });

    test('C2C：两端算出同一个 conv_key（整数归一化）', () {
      final a = _handler(type: 'C2C', peerId: '2002', selfUid: '1001');
      final b = _handler(type: 'C2C', peerId: '1001', selfUid: '2002');
      expect(a.sealConversationId, equals('c2c:1001:2002'));
      expect(b.sealConversationId, equals(a.sealConversationId));
    });

    test('非聊天面（private）→ 空串 → 闸门判 missingBinding 不封装', () {
      final h = _handler(type: 'C2S', peerId: 'sys', selfUid: '1001');
      expect(h.sealConversationId, equals(''));
      expect(_build(conversationId: h.sealConversationId), isNull);
    });
  });

  group('4. meta 的 file_hash256 必须与服务端同值', () {
    final plain = Uint8List.fromList(
      List<int>.generate(100, (i) => (i * 31 + 7) & 0xFF),
    );

    Future<Map<String, dynamic>> upload({AttachmentSealRequest? seal}) {
      Map<String, dynamic>? confirmBody;
      return AttachmentApi.uploadBytesViaPresignMeta(
        plain,
        'a.bin',
        'application/octet-stream',
        seal: seal,
        presignFn: (f, m) async => IMBoyHttpResponse.success(<String, dynamic>{
          'put_url': 'https://example.invalid/put',
          'object_key': 'u1001/2026/07/a.bin',
        }),
        putFn: (url, b, mime, process) async {},
        confirmFn: (body) async {
          confirmBody = body;
          return IMBoyHttpResponse.success(<String, dynamic>{});
        },
      ).then((meta) {
        // 把 confirm 实参并进返回值，便于比对「消息体 == 服务端」
        return <String, dynamic>{...meta, '_confirm': confirmBody};
      });
    }

    test('未封装：仍是明文哈希（旧行为零破坏）', () async {
      final meta = await upload();
      expect(meta['file_hash256'], equals(sha256.convert(plain).toString()));
      expect(
        meta['file_hash256'],
        equals((meta['_confirm'] as Map)['file_hash256']),
      );
    });

    test('⚠️ 封装后：消息体带的是密文哈希，与 confirm 同值', () async {
      final seal = AttachmentSealRequest(
        bindingHash: AttachmentBinding.compute(
          messageId: 'msg-1',
          conversationId: 'c2c:1:2',
          senderUid: '1001',
        ),
        attachmentId: 'file',
        chunkSize: 32,
      );
      final meta = await upload(seal: seal);
      expect(
        meta['file_hash256'],
        isNot(equals(sha256.convert(plain).toString())),
        reason: '明文哈希不得出现在消息体与 confirm 里（拍板 ①）',
      );
      expect(
        meta['file_hash256'],
        equals((meta['_confirm'] as Map)['file_hash256']),
        reason: '与服务端 attachment.file_hash256 不同值会断掉收藏引用计数',
      );
      // size 仍是明文大小：它进的是加密 payload，给 UI 用
      expect(meta['size'], equals(100));
    });
  });

  group('5. carriesContentKey：明文出网闸门的判据', () {
    test('带 descriptor → true', () {
      expect(
        AttachmentSealPolicy.carriesContentKey(<String, dynamic>{
          AttachmentSealPolicy.descriptorPayloadKey: <String, dynamic>{
            'attachment_id': 'x',
          },
        }),
        isTrue,
      );
    });

    test('⚠️ 库里读出的 Map<dynamic, dynamic> 也必须认得（否则静默放行）', () {
      final fromDb = <dynamic, dynamic>{
        AttachmentSealPolicy.descriptorPayloadKey: <dynamic, dynamic>{
          'attachment_id': 'x',
        },
      };
      expect(AttachmentSealPolicy.carriesContentKey(fromDb), isTrue);
    });

    test('普通 payload / null → false', () {
      expect(
        AttachmentSealPolicy.carriesContentKey(<String, dynamic>{'text': 'hi'}),
        isFalse,
      );
      expect(AttachmentSealPolicy.carriesContentKey(null), isFalse);
    });
  });

  group('6. 发布开关（P0 启用回归门）', () {
    test('kAttachmentSealRolloutEnabled 生产默认必须为 true', () {
      // E2EE-061 P0：开关是附件 E2EE 的唯一功能性闸门。读取侧 Slice 6
      // （AttachmentOpenRegistry.materialize）与后端 cipher 列均已就绪，
      // 该常量被改回 false 即附件明文回归，必须在此被钉住。
      expect(
        kAttachmentSealRolloutEnabled,
        isTrue,
        reason: '附件 E2EE 发布开关被关回 false——见审计 P0 附件明文',
      );
    });

    test('handler 生产默认实例化路径（不传 sealRollout）恒走发布开关值', () {
      final h = ChatAttachmentHandler(
        peerId: 'peer-1',
        conversationUk3: ConversationUk3Generator.generateSmart(
          type: 'C2C',
          currentUserId: '1001',
          peerId: 'peer-1',
        ),
        currentUserOverride: User(id: '1001', name: 'self'),
        onMessageCreated: (Message m) async => true,
      );
      expect(
        h.sealRollout,
        equals(kAttachmentSealRolloutEnabled),
        reason:
            '生产唯一实例化点（chat_page.dart）不传 sealRollout，'
            '若默认参数与常量脱钩，翻开关将不生效',
      );
    });
  });

  test('策略未初始化时上传前 fail-closed，不退回明文附件', () async {
    EncryptionModeService.debugFetcher = () async =>
        throw StateError('offline');
    EncryptionModeService.debugSet(
      mode: EncryptionMode.plaintext,
      initialized: false,
    );
    addTearDown(() {
      EncryptionModeService.debugFetcher = null;
      EncryptionModeService.debugSet(
        mode: EncryptionMode.plaintext,
        initialized: false,
      );
    });

    final handler = _handler(type: 'C2C', peerId: '2002', selfUid: '1001');
    await expectLater(
      handler.payloadWillBeEncryptedForTest(),
      throwsA(
        isA<E2eeSecurityException>().having(
          (e) => e.reason,
          'reason',
          'policy_not_initialized',
        ),
      ),
    );
  });

  // ────────────────────────────────────────────────────────────────────────
  // 7. required E2EE 绑定缺失必须上传前失败（ATT-01 上传侧 fail-closed 重开刀）
  //
  // 旧行为：绑定输入缺失 → seal=null → 明文附件**先**上传成功、消息稍后被
  // sendWsMsg 拒绝——附件已明文躺在对象存储里。本组钉住：上传动作开始之前
  // 必须以 typed 异常中止（= 上传 seam 零调用的可验证形态：异常先于一切 IO）。
  // ────────────────────────────────────────────────────────────────────────
  group('7. required E2EE + 绑定缺失 → 上传前失败，绝不静默明文上传', () {
    void setStrict() {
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
    }

    test(
      '⚠️ required + senderUid 缺失（登出半态）→ 抛 attachment_binding_missing',
      () async {
        setStrict();
        // c2cKey('', '2002') 回退字符串序得 'c2c::2002'（非空），因此
        // missingBinding 精确来自 senderUid 为空——真实缺口形态。
        final h = _handler(type: 'C2C', peerId: '2002', selfUid: '');
        await expectLater(
          h.sealRequestForTest('msg-1', 'image'),
          throwsA(
            isA<E2eeSecurityException>().having(
              (e) => e.reason,
              'reason',
              'attachment_binding_missing:image',
            ),
          ),
        );
      },
    );

    test('⚠️ required + messageId 缺失 → 同样上传前失败', () async {
      setStrict();
      final h = _handler(type: 'C2C', peerId: '2002', selfUid: '1001');
      await expectLater(
        h.sealRequestForTest('', 'file'),
        throwsA(
          isA<E2eeSecurityException>().having(
            (e) => e.reason,
            'reason',
            'attachment_binding_missing:file',
          ),
        ),
      );
    });

    test('明文部署（PlaintextAllowed）+ 绑定缺失 → 合法：不封装也不失败', () async {
      EncryptionModeService.debugSet(
        mode: EncryptionMode.plaintext,
        initialized: true,
      );
      addTearDown(() {
        EncryptionModeService.debugSet(
          mode: EncryptionMode.plaintext,
          initialized: false,
        );
      });
      final h = _handler(type: 'C2C', peerId: '2002', selfUid: '');
      expect(await h.sealRequestForTest('msg-1', 'image'), isNull);
    });

    test('推出开关关闭 + required → 合法：维持已知明文行为，不失败', () async {
      setStrict();
      final h = _handler(
        type: 'C2C',
        peerId: '2002',
        selfUid: '',
        sealRollout: false,
      );
      expect(await h.sealRequestForTest('msg-1', 'image'), isNull);
    });

    test('required + 全部就绪 → 实例链路确实给出封装请求（防恒抛回归）', () async {
      setStrict();
      final h = _handler(type: 'C2C', peerId: '2002', selfUid: '1001');
      final seal = await h.sealRequestForTest('msg-1', 'image');
      expect(seal, isNotNull);
      expect(
        seal!.bindingHash,
        equals(
          AttachmentBinding.compute(
            messageId: 'msg-1',
            conversationId: 'c2c:1001:2002',
            senderUid: '1001',
          ),
        ),
      );
    });
  });

  group('8. 视频 partial seal → 上传前失败（先于一切 IO，上传 seam 零调用）', () {
    test('⚠️ 只封本体不封缩略图 → 抛 attachment_partial_seal', () async {
      final seal = AttachmentSealRequest(
        bindingHash: AttachmentBinding.compute(
          messageId: 'msg-1',
          conversationId: 'c2c:1:2',
          senderUid: '1001',
        ),
        attachmentId: 'video',
      );
      // AssetEntity 为纯字段实体，VM 可实例化；闸门位于 entity.file 之前，
      // 抛出即证明未触达任何 presign/PUT/confirm（缩略图/视频均未上传）。
      await expectLater(
        AttachmentApi.uploadVideoViaPresign(
          AssetEntity(id: '0', typeInt: 2, width: 1, height: 1),
          videoSeal: seal,
          thumbSeal: null,
        ),
        throwsA(
          isA<E2eeSecurityException>().having(
            (e) => e.reason,
            'reason',
            'attachment_partial_seal',
          ),
        ),
      );
    });

    test('⚠️ 反向：只封缩略图不封本体 → 同样上传前失败', () async {
      final seal = AttachmentSealRequest(
        bindingHash: AttachmentBinding.compute(
          messageId: 'msg-1',
          conversationId: 'c2c:1:2',
          senderUid: '1001',
        ),
        attachmentId: 'video_thumb',
      );
      await expectLater(
        AttachmentApi.uploadVideoViaPresign(
          AssetEntity(id: '0', typeInt: 2, width: 1, height: 1),
          videoSeal: null,
          thumbSeal: seal,
        ),
        throwsA(
          isA<E2eeSecurityException>().having(
            (e) => e.reason,
            'reason',
            'attachment_partial_seal',
          ),
        ),
      );
    });

    test('⚠️ File 版同款：只封本体不封缩略图 → 上传前失败（桌面拍摄路径）', () async {
      final seal = AttachmentSealRequest(
        bindingHash: AttachmentBinding.compute(
          messageId: 'msg-1',
          conversationId: 'c2c:1:2',
          senderUid: '1001',
        ),
        attachmentId: 'video',
      );
      // 闸门先于一切 IO：File 路径无所谓存在与否，抛出即证明未触达
      // presign/PUT/confirm（缩略图/视频均未上传）。
      await expectLater(
        AttachmentApi.uploadVideoFileViaPresign(
          File('/tmp/imboy-wiring-test-missing.mp4'),
          durationMs: 3000,
          width: 640,
          height: 480,
          videoSeal: seal,
          thumbSeal: null,
        ),
        throwsA(
          isA<E2eeSecurityException>().having(
            (e) => e.reason,
            'reason',
            'attachment_partial_seal',
          ),
        ),
      );
    });

    test('⚠️ File 版反向：只封缩略图不封本体 → 同样上传前失败', () async {
      final seal = AttachmentSealRequest(
        bindingHash: AttachmentBinding.compute(
          messageId: 'msg-1',
          conversationId: 'c2c:1:2',
          senderUid: '1001',
        ),
        attachmentId: 'video_thumb',
      );
      await expectLater(
        AttachmentApi.uploadVideoFileViaPresign(
          File('/tmp/imboy-wiring-test-missing.mp4'),
          durationMs: 3000,
          width: 640,
          height: 480,
          videoSeal: null,
          thumbSeal: seal,
        ),
        throwsA(
          isA<E2eeSecurityException>().having(
            (e) => e.reason,
            'reason',
            'attachment_partial_seal',
          ),
        ),
      );
    });
  });

  group('9. LT02-SEC-01：AI 明文通道封装判定经共享身份门（AI-ID=B）', () {
    const contactDdl = '''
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
        account_type INTEGER,
        last_seen_at INTEGER,
        updated_at INTEGER
      )
    ''';
    const agentPeer = 2002;

    late Database db;

    setUpAll(() async {
      sqfliteFfiInit();
      databaseFactory = databaseFactoryFfi;
      db = await databaseFactoryFfi.openDatabase(inMemoryDatabasePath);
      await db.execute(contactDdl);
      // 本地污染面：contact 行被写 account_type=1（user/show 伪造响应或本地
      // 直写都可到达此态）。徽章数据源在位，但**授权**只能来自 AiPlaintextGate
      // 的用户确认记录（五元组持久化）。
      await db.insert('contact', {
        'user_id': '',
        'peer_id': agentPeer,
        'nickname': 'ai-peer',
        'avatar': '',
        'account': 'acc$agentPeer',
        'status': 1,
        'is_friend': 1,
        'account_type': 1,
        'updated_at': 1751850000000,
      });
      SqliteService.setDbForTest(db);
    });

    tearDownAll(() async {
      SqliteService.setDbForTest(null);
      await db.close();
    });

    void setStrict() {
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
    }

    test(
      '⚠️ required + 本地徽章 account_type=1 + 无有效确认 → 附件必须封装（fail-closed）',
      () async {
        setStrict();
        // 旧短路：badge=1 → 不加密 → seal=null → 原文件明文直传对象存储（漏洞）。
        // AI-ID=B：无用户确认 → 仍按加密判定 → 附件先封装再上传。
        final h = _handler(type: 'C2C', peerId: '$agentPeer', selfUid: '1001');
        expect(await h.payloadWillBeEncryptedForTest(), isTrue);
        expect(await h.sealRequestForTest('msg-1', 'image'), isNotNull);
      },
    );

    test('required + 有效用户确认（五元组在位）→ 明文会话 seal=null 合法路径', () async {
      setStrict();
      // 预置与生产同源的确认记录：五元组 = (deployment, owner, target, 指纹, version)。
      AiPlaintextGate.currentUserIdResolver = () => '1001';
      addTearDown(AiPlaintextGate.debugReset);
      final binding = await AiPlaintextGate.debugCurrentBinding('$agentPeer');
      final store = SqliteAiPlaintextConfirmationStore();
      await store.ensureSchema();
      await store.save(
        AiPlaintextConfirmation(
          deploymentId: binding.deploymentId,
          ownerUid: binding.ownerUid,
          targetUid: '$agentPeer',
          peerIdentityFingerprint: binding.fingerprint,
          identityVersion: binding.version,
          confirmedAt: 1751850000000,
        ),
      );
      final h = _handler(type: 'C2C', peerId: '$agentPeer', selfUid: '1001');
      expect(await h.payloadWillBeEncryptedForTest(), isFalse);
      expect(await h.sealRequestForTest('msg-1', 'image'), isNull);
    });
  });
}
