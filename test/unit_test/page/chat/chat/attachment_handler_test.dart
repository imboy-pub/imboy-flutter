/// ChatAttachmentHandler 消息构建单元测试
///
/// 测试目标（用 currentUserOverride 脱离 UserRepoLocal/StorageService 单例，
/// 用 capturing onMessageCreated 收集生成的 Message 做断言）：
/// 1. handleVideoUpload / handleSelectedVideoUpload：source 存 object_key（不拼 &width、
///    非完整 URL），thumb 进 metadata，duration_ms 正确，回调一次。
/// 2. handleImageUploadPresign（mock AssetEntity）：source 存 object_key，md5/尺寸正确。
/// 3. 阅后即焚元数据注入。
///
/// 跳过（依赖文件 IO + 静态 AttachmentApi，建议设备端 integration_test 覆盖）：
/// uploadFile、handleVoiceSelection。
library;

import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:flutter_chat_core/flutter_chat_core.dart';
import 'package:wechat_assets_picker/wechat_assets_picker.dart';

import 'package:imboy/page/chat/chat/attachment_handler.dart';
import 'package:imboy/store/model/entity_image.dart';
import 'package:imboy/store/model/entity_video.dart';
import 'package:imboy/service/e2ee/attachment_binding.dart';
import 'package:imboy/service/e2ee/attachment_encryptor.dart';
import 'package:imboy/service/e2ee/attachment_open_registry.dart';
import 'package:imboy/service/e2ee/attachment_seal_policy.dart';

class _MockAssetEntity extends Mock implements AssetEntity {}

void main() {
  const String peerId = 'peer-1';

  // capturing 回调收集生成的 Message
  late List<Message> captured;

  ChatAttachmentHandler buildHandler({
    bool burnEnabled = false,
    int burnAfterMs = 0,
  }) {
    return ChatAttachmentHandler(
      peerId: peerId,
      conversationUk3: 'uk3-xxx',
      burnEnabled: burnEnabled,
      burnAfterMs: burnAfterMs,
      currentUserOverride: const User(id: 'u-self', name: 'Self'),
      onMessageCreated: (Message m) async {
        captured.add(m);
        return true;
      },
    );
  }

  test('all_attachment_templates_round_trip_without_upload_secrets', () {
    final handler = buildHandler();
    for (final kind in ['file', 'image', 'video', 'voice', 'location']) {
      final intent = handler.pendingMessageIntent(
        'stable-$kind',
        kind,
        name: '原文件名',
        size: 123,
        width: 640,
        height: 480,
        duration: const Duration(milliseconds: 3154),
        waveform: [0.1, 0.5],
        extra: {'title': '位置', 'latitude': '23', 'longitude': '113'},
      );
      final template = intent['message_template'] as Map<String, dynamic>;
      final message = ChatAttachmentHandler.messageFromPendingTemplate(
        template,
      );
      expect(message.id, 'stable-$kind');
      expect(message.authorId, 'u-self');
      expect(template.toString(), isNot(contains('attachment_descriptor')));
      expect(intent['expected_objects'], kind == 'video' ? 2 : 1);
      if (message is AudioMessage) {
        expect(message.duration.inMilliseconds, 3154);
        expect(message.waveform, [0.1, 0.5]);
      }
    }
  });

  EntityImage buildThumb() => EntityImage(
    fileHash256: 'thumb-md5',
    name: 't.jpg',
    uri: 'u1/file_1_a/t.jpg',
    size: 100,
    width: 80,
    height: 60,
  );

  EntityVideo buildVideo() => EntityVideo(
    fileHash256: 'video-md5',
    name: 'v.mp4',
    uri: 'u1/file_2_b/v.mp4',
    size: 2048,
    width: 640,
    height: 480,
    // MediaInfo.duration 的单位是**毫秒**（真机实证：3154 → 气泡 00:03）。
    // 此前 fixture 按"秒"写并断言 ×1000，把 BUG#67 钉成了"预期行为"。
    duration: 12000.0,
  );

  setUp(() {
    captured = <Message>[];
    AttachmentOpenRegistry.resetForTest();
  });

  tearDown(AttachmentOpenRegistry.resetForTest);

  test(
    'registers a sealed outgoing image before the UI callback runs',
    () async {
      const messageId = 'sealed-image-1';
      const objectKey = 'u1/group/photo.jpg';
      final plaintext = Uint8List.fromList([1, 2, 3, 4, 5, 6]);
      final sealed = AttachmentEncryptor.seal(
        plaintext: plaintext,
        bindingHash: AttachmentBinding.compute(
          messageId: messageId,
          conversationId: peerId,
          senderUid: 'u-self',
        ),
        attachmentId: 'image',
        objectKey: objectKey,
        mime: 'image/jpeg',
        name: 'photo.jpg',
        contentKey: AttachmentEncryptor.randomContentKey(),
        baseNonce: AttachmentEncryptor.randomBaseNonce(),
        chunkSize: 32,
      );
      final message = ImageMessage(
        id: messageId,
        authorId: 'u-self',
        source: objectKey,
        width: 1,
        height: 1,
        size: sealed.ciphertext.length,
        metadata: {
          'peer_id': peerId,
          AttachmentSealPolicy.descriptorPayloadKey: sealed.descriptor.toMap(),
        },
      );

      final handler = ChatAttachmentHandler(
        peerId: peerId,
        type: 'C2G',
        conversationUk3: 'C2G_u-self_peer-1',
        currentUserOverride: const User(id: 'u-self', name: 'Self'),
        onMessageCreated: (created) async {
          expect(AttachmentOpenRegistry.lookup(objectKey), isNotNull);
          expect(
            AttachmentOpenRegistry.materialize(objectKey, sealed.ciphertext),
            orderedEquals(plaintext),
          );
          captured.add(created);
          return true;
        },
      );

      expect(await handler.completeUploadedMessageForTest(message), isTrue);
      expect(captured.single, same(message));
    },
  );

  group('handleVideoUpload', () {
    test(
      'source 存 object_key（非 URL、不拼 &width），thumb/md5/duration 进 metadata',
      () async {
        final EntityImage thumb = buildThumb();
        final EntityVideo video = buildVideo();
        await buildHandler().handleVideoUpload(<String, dynamic>{
          'thumb': thumb,
          'video': video,
        });

        expect(captured.length, 1);
        final Message msg = captured.single;
        expect(msg, isA<VideoMessage>());
        final VideoMessage vm = msg as VideoMessage;

        // source == object_key（无 http 前缀、无 &width 拼接）
        expect(vm.source, 'u1/file_2_b/v.mp4');
        expect(vm.source.contains('http'), isFalse);
        expect(vm.source.contains('&width'), isFalse);

        expect(vm.name, 'v.mp4');
        expect(vm.size, 2048);
        expect(vm.width, 640.0);
        expect(vm.height, 480.0);

        final Map<String, dynamic>? md = vm.metadata;
        expect(md?['peer_id'], peerId);
        expect(md?['file_hash256'], 'video-md5');
        expect(md?['thumb'], thumb.toJson());
        expect(md?['duration_ms'], 12000);
      },
    );

    test('无 burn 时 metadata 不含 burn 字段', () async {
      await buildHandler().handleVideoUpload(<String, dynamic>{
        'thumb': buildThumb(),
        'video': buildVideo(),
      });
      final Map<String, dynamic>? md =
          (captured.single as VideoMessage).metadata;
      expect(md?.containsKey('burn'), isFalse);
      expect(md?.containsKey('burn_after_ms'), isFalse);
    });

    test('burnEnabled 时注入 burn 元数据', () async {
      await buildHandler(
        burnEnabled: true,
        burnAfterMs: 5000,
      ).handleVideoUpload(<String, dynamic>{
        'thumb': buildThumb(),
        'video': buildVideo(),
      });
      final Map<String, dynamic>? md =
          (captured.single as VideoMessage).metadata;
      expect(md?['burn'], true);
      expect(md?['burn_after_ms'], 5000);
    });
  });

  group('handleSelectedVideoUpload', () {
    test('与 handleVideoUpload 一致：source 存 object_key，回调一次', () async {
      final EntityVideo video = buildVideo();
      await buildHandler().handleSelectedVideoUpload(<String, dynamic>{
        'thumb': buildThumb(),
        'video': video,
      });
      expect(captured.length, 1);
      final VideoMessage vm = captured.single as VideoMessage;
      expect(vm.source, video.uri);
      expect(vm.source.contains('http'), isFalse);
      expect(vm.metadata?['file_hash256'], 'video-md5');
    });
  });

  group('handleImageUploadPresign（mock AssetEntity）', () {
    test('source 存 object_key（不拼 &width），尺寸/md5 正确，回调一次', () async {
      final _MockAssetEntity entity = _MockAssetEntity();
      when(() => entity.width).thenReturn(800);
      when(() => entity.height).thenReturn(600);
      when(() => entity.titleAsync).thenAnswer((_) async => 'photo.jpg');

      final Map<String, dynamic> meta = <String, dynamic>{
        'object_key': 'u1/file_3_c/p.jpg',
        'size': 4096,
        'file_hash256': 'image-md5',
        'width': 800,
        'height': 600,
      };
      await buildHandler().handleImageUploadPresign(meta, entity);

      expect(captured.length, 1);
      final Message msg = captured.single;
      expect(msg, isA<ImageMessage>());
      final ImageMessage im = msg as ImageMessage;

      expect(im.source, 'u1/file_3_c/p.jpg');
      expect(im.source.contains('http'), isFalse);
      expect(im.source.contains('&width'), isFalse);
      expect(im.size, 4096);
      expect(im.width, 800.0);
      expect(im.height, 600.0);
      expect(im.text, 'photo.jpg');
      expect(im.metadata?['peer_id'], peerId);
      expect(im.metadata?['file_hash256'], 'image-md5');
    });
  });

  group('视频上传扁平形状（明文会话，seal=null 是合法路径）', () {
    // 扁平形状仅出自 uploadVideoFileViaPresign 的 seal=null 分支（桌面拍摄
    // 所用）。此前 handleVideoUpload 对它强转 EntityImage 直接 _TypeError
    // （macOS 冒烟实证）。AssetEntity 版 uploadVideoViaPresign 恒返回
    // {thumb, video} 实体形状，图库路径不受此崩溃影响。
    final Map<String, dynamic> flatResp = <String, dynamic>{
      'video_uri': 'u9/file_3_c/db457a8q98qfvv675a3g.mp4',
      'thumb_uri': 'u9/file_3_d/db457a0q98qfvv675a30.jpg',
      'size': 4096,
      'duration': 2500,
      'width': 1080,
      'height': 1920,
    };

    test('handleVideoUpload：扁平形状构造消息，字段来自扁平键', () async {
      await buildHandler().handleVideoUpload(flatResp);

      expect(captured.length, 1);
      final VideoMessage vm = captured.single as VideoMessage;
      expect(vm.source, 'u9/file_3_c/db457a8q98qfvv675a3g.mp4');
      expect(vm.name, 'db457a8q98qfvv675a3g.mp4');
      expect(vm.text, vm.name);
      expect(vm.size, 4096);
      expect(vm.width, 1080.0);
      expect(vm.height, 1920.0);

      final Map<String, dynamic>? md = vm.metadata;
      expect(md?['peer_id'], peerId);
      // 气泡端 message_video_builder 只读 thumb['uri']
      expect(md?['thumb'], <String, dynamic>{
        'uri': 'u9/file_3_d/db457a0q98qfvv675a30.jpg',
      });
      // 扁平形状 duration 单位毫秒，与封装路径 duration_ms 同单位
      expect(md?['duration_ms'], 2500);
      expect(
        md?.containsKey('file_hash256'),
        isFalse,
        reason: '明文上传无封装，无密文哈希元数据',
      );
      expect(md?.containsKey('burn'), isFalse);
    });

    test('handleSelectedVideoUpload：同一扁平形状不再崩溃', () async {
      await buildHandler().handleSelectedVideoUpload(flatResp);

      expect(captured.length, 1);
      final VideoMessage vm = captured.single as VideoMessage;
      expect(vm.source, flatResp['video_uri']);
      expect(vm.metadata?['duration_ms'], 2500);
    });

    test('形状不符（无 thumb 又无 video_uri）→ 抛异常且不产消息', () async {
      await expectLater(
        buildHandler().handleVideoUpload(<String, dynamic>{}),
        throwsException,
      );
      expect(captured, isEmpty);
    });
  });
}
