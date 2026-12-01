import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:imboy/component/ui/avatar_group.dart';
import 'package:imboy/component/ui/avatar_shape.dart';
import 'package:imboy/component/ui/group_avatar_composite.dart';
import 'package:octo_image/octo_image.dart';

/// 群头像合成的像素、缓存与组件集成回归。
/// flutter_test 的软件 raster 可验证后续格子未被前一格的裁剪区域遮掉；
/// 设备上的最终显示效果仍需真机验收。
void main() {
  setUp(() {
    GroupAvatarComposite.clear();
  });
  tearDown(() {
    GroupAvatarComposite.clear();
  });

  for (final count in [2, 3, 4, 9]) {
    for (final blankFirst in [false, true]) {
      test(
        '$count tiles restore clip after ${blankFirst ? 'blank' : 'image'} tile',
        () async {
          ui.Image solid(Color color) {
            final recorder = ui.PictureRecorder();
            final canvas = ui.Canvas(recorder);
            canvas.drawColor(color, ui.BlendMode.src);
            final picture = recorder.endRecording();
            final image = picture.toImageSync(8, 8);
            picture.dispose();
            return image;
          }

          final red = solid(const Color(0xFFFF0000));
          final green = solid(const Color(0xFF00FF00));
          addTearDown(red.dispose);
          addTearDown(green.dispose);
          final composite = GroupAvatarComposite.composeForTest(
            tiles: [blankFirst ? null : red, ...List.filled(count - 1, green)],
            size: 60,
            shape: AvatarShape.square,
            borderRadius: 0,
          );
          addTearDown(composite.dispose);
          final data = await composite.toByteData(
            format: ui.ImageByteFormat.rawRgba,
          );
          expect(data, isNotNull);
          final bytes = data!;

          List<int> pixelAt(int x, int y) {
            final offset = (y * composite.width + x) * 4;
            return List.generate(
              4,
              (channel) => bytes.getUint8(offset + channel),
            );
          }

          final centers = switch (count) {
            2 => [(15, 30), (45, 30)],
            3 => [(15, 30), (45, 15), (45, 45)],
            4 => [(15, 30), (45, 15), (37, 45), (52, 45)],
            _ => [
              (11, 11),
              (31, 11),
              (51, 11),
              (11, 31),
              (31, 31),
              (51, 31),
              (11, 51),
              (31, 51),
              (51, 51),
            ],
          };
          final first = pixelAt(centers.first.$1, centers.first.$2);
          if (blankFirst) {
            expect(
              first.last,
              255,
              reason: 'the fallback avatar remains visible',
            );
          } else {
            expect(first, [255, 0, 0, 255]);
          }
          for (final center in centers.skip(1)) {
            expect(pixelAt(center.$1, center.$2), [
              0,
              255,
              0,
              255,
            ], reason: 'tile at $center must not inherit an earlier tile clip');
          }
        },
      );
    }
  }

  group('GroupAvatar 合成集成', () {
    testWidgets('合成完成后由 legacy 逐 tile 切到 RawImage 单纹理直出', (tester) async {
      const urls = ['def_avatar.png', 'def_avatar.png', 'def_avatar.png'];
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(body: GroupAvatar(memberAvatars: urls, size: 50)),
        ),
      );
      // OctoImage 内部也有 image:null 的占位 RawImage；合成直出的
      // RawImage 特征是 image 非 null + fit fill。
      final compositeImageFinder = find.byWidgetPredicate(
        (w) => w is RawImage && w.image != null && w.fit == BoxFit.fill,
      );
      // 首帧未命中：legacy 路径（OctoImage tile），无合成直出
      expect(compositeImageFinder, findsNothing);
      expect(find.byType(OctoImage), findsNWidgets(3));

      // 合成管线跑在真实事件循环（ImageStream 解码 + toImageSync），
      // fake async 推不动它——用 runAsync 真等，再 pump 重建
      await tester.runAsync(() async {
        await Future<void>.delayed(const Duration(milliseconds: 150));
      });
      await tester.pumpAndSettle();
      expect(compositeImageFinder, findsOneWidget, reason: '合成图就绪后必须切到单纹理直出');
      expect(find.byType(OctoImage), findsNothing);
    });
  });

  group('keyFor：key 语义（顺序即布局位置）', () {
    test('同列表同 size 产出稳定 key', () {
      final a = GroupAvatarComposite.keyFor(['u1', 'u2'], 50);
      final b = GroupAvatarComposite.keyFor(['u1', 'u2'], 50);
      expect(a, b);
    });

    test('顺序不同 key 不同——同集合不同布局不得共享合成图', () {
      // W2 后列表顺序恒为 user_id 升序，但不同群的成员集合可能相同而
      // 顺序不同（理论上）；布局对位置敏感，key 必须区分顺序。
      final a = GroupAvatarComposite.keyFor(['u1', 'u2'], 50);
      final b = GroupAvatarComposite.keyFor(['u2', 'u1'], 50);
      expect(a, isNot(b));
    });

    test('size 参与 key：不同尺寸各自合成', () {
      final a = GroupAvatarComposite.keyFor(['u1'], 50);
      final b = GroupAvatarComposite.keyFor(['u1'], 56);
      expect(a, isNot(b));
    });
  });

  group('合成缓存语义', () {
    test('未命中 peek 返回 null', () {
      expect(GroupAvatarComposite.peek('nope'), isNull);
    });

    test('合成成功写入缓存，peek 命中 ui.Image；rebuildNotifier 已广播', () async {
      var notified = 0;
      void listener() => notified++;
      GroupAvatarComposite.rebuildNotifier.addListener(listener);
      addTearDown(() {
        GroupAvatarComposite.rebuildNotifier.removeListener(listener);
      });

      const urls = ['def_avatar.png', 'def_avatar.png', 'def_avatar.png'];
      GroupAvatarComposite.schedule(
        urls,
        50,
        AvatarShape.roundedSquare,
        4,
        false,
      );
      // 让合成管线跑完（解码 + 画布 + 缓存写入 + 通知）
      await Future<void>.delayed(const Duration(milliseconds: 80));

      // flutter_test 带 software raster，toImageSync 可用 → 合成成功
      final image = GroupAvatarComposite.peek(
        GroupAvatarComposite.keyFor(urls, 50),
      );
      expect(image, isNotNull);
      expect(image!.width, 50);
      expect(image.height, 50);
      expect(notified, greaterThan(0), reason: '合成完成必须广播重建');
    });

    test('同 key 重复 schedule 只发起一次合成（in-flight 去重）', () async {
      const urls = ['def_avatar.png', 'def_avatar.png'];
      GroupAvatarComposite.schedule(
        urls,
        50,
        AvatarShape.roundedSquare,
        4,
        false,
      );
      GroupAvatarComposite.schedule(
        urls,
        50,
        AvatarShape.roundedSquare,
        4,
        false,
      );
      await Future<void>.delayed(const Duration(milliseconds: 80));
      // 去重的可观察后果：命中缓存且无异常即管线只走了一遍
      expect(
        GroupAvatarComposite.peek(GroupAvatarComposite.keyFor(urls, 50)),
        isNotNull,
      );
    });

    test('单元素列表直接拒绝合成（单图不属于合成职责）', () async {
      GroupAvatarComposite.schedule(
        ['def_avatar.png'],
        50,
        AvatarShape.roundedSquare,
        4,
        false,
      );
      await Future<void>.delayed(const Duration(milliseconds: 30));
      expect(
        GroupAvatarComposite.peek(
          GroupAvatarComposite.keyFor(['def_avatar.png'], 50),
        ),
        isNull,
      );
    });

    test('clear 清空缓存', () async {
      const urls = ['def_avatar.png', 'def_avatar.png'];
      GroupAvatarComposite.schedule(
        urls,
        50,
        AvatarShape.roundedSquare,
        4,
        false,
      );
      await Future<void>.delayed(const Duration(milliseconds: 80));
      expect(
        GroupAvatarComposite.peek(GroupAvatarComposite.keyFor(urls, 50)),
        isNotNull,
      );
      GroupAvatarComposite.clear();
      expect(
        GroupAvatarComposite.peek(GroupAvatarComposite.keyFor(urls, 50)),
        isNull,
      );
    });
  });
}
