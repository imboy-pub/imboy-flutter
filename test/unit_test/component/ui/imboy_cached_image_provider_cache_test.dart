import 'dart:async';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';

import 'package:imboy/component/extension/imboy_cache_manager.dart';
import 'package:imboy/component/ui/imboy_cached_image_provider.dart';
import 'package:imboy/config/const.dart';
import 'package:imboy/service/asset_url_resolver.dart';
import 'package:imboy/service/storage.dart';

class _ImagePaths extends PathProviderPlatform {
  _ImagePaths(this.root);
  final Directory root;

  @override
  Future<String?> getApplicationCachePath() async => '${root.path}/cache';

  @override
  Future<String?> getTemporaryPath() async => '${root.path}/temporary';
}

/// A valid image that can remain pending while an unrelated load fails.
class _CachedFrame {
  _CachedFrame(this.image) {
    stream = OneFrameImageStreamCompleter(_frame.future);
    _keepAlive = stream.keepAlive();
  }

  final ui.Image image;
  final _frame = Completer<ImageInfo>();
  late final ImageStreamCompleter stream;
  late final ImageStreamCompleterHandle _keepAlive;

  Future<void> complete() async {
    if (!_frame.isCompleted) {
      _frame.complete(ImageInfo(image: image.clone()));
    }
    await Future<void>.delayed(Duration.zero);
  }

  Future<void> dispose() async {
    await complete();
    _keepAlive.dispose();
  }
}

Future<Object> _resolveFailure(ImageProvider<Object> provider) async {
  final failure = Completer<Object>();
  final stream = provider.resolve(ImageConfiguration.empty);
  final listener = ImageStreamListener((image, _) {
    image.dispose();
    failure.completeError(StateError('Expected an unauthorized image'));
  }, onError: (Object error, StackTrace? stack) => failure.complete(error));
  stream.addListener(listener);
  try {
    return await failure.future;
  } finally {
    stream.removeListener(listener);
  }
}

Future<void> _expectCachedFrame(
  IMBoyCachedImageProvider provider,
  _CachedFrame cached,
) async {
  final displayed = Completer<void>();
  final stream = provider.resolve(ImageConfiguration.empty);
  final listener = ImageStreamListener((image, _) {
    image.dispose();
    displayed.complete();
  }, onError: displayed.completeError);
  stream.addListener(listener);
  try {
    expect(stream.completer, same(cached.stream));
    await cached.complete();
    await displayed.future;
  } finally {
    stream.removeListener(listener);
  }
}

void main() {
  late ui.Image image;
  late String previousUid;
  late bool previousDebugLog;
  late Directory root;
  late PathProviderPlatform previousPaths;
  final resolver = AssetUrlResolver.instance;

  setUpAll(() async {
    image = await createTestImage(cache: false);
  });
  tearDownAll(() => image.dispose());
  setUp(() async {
    previousUid = StorageService.to.getString(Keys.currentUid);
    previousDebugLog = IMBoyCacheManager.debugLogEnabled;
    IMBoyCacheManager.debugLogEnabled = false;
    await StorageService.to.setString(Keys.currentUid, 'peer');
    root = await Directory.systemTemp.createTemp('imboy-image-cache-');
    previousPaths = PathProviderPlatform.instance;
    PathProviderPlatform.instance = _ImagePaths(root);
    resolver.clear();
  });
  tearDown(() async {
    resolver.fetcherOverride = null;
    resolver.clear();
    PaintingBinding.instance.imageCache.clear();
    PaintingBinding.instance.imageCache.clearLiveImages();
    await StorageService.to.setString(Keys.currentUid, previousUid);
    IMBoyCacheManager.debugLogEnabled = previousDebugLog;
    PathProviderPlatform.instance = previousPaths;
    await root.delete(recursive: true);
  });

  for (final completed in [false, true]) {
    final state = completed ? 'completed' : 'pending';

    test('failed thumbnail preserves the $state original image', () async {
      var grants = 0;
      resolver.fetcherOverride = (_) async {
        grants++;
        throw Exception('attachment grant failed: 403');
      };
      final provider = IMBoyCachedImageProvider(
        'u101/group/thumbnail-$state.png',
        const {},
      );
      final cached = _CachedFrame(image);
      addTearDown(cached.dispose);
      final cache = PaintingBinding.instance.imageCache;
      cache.putIfAbsent(provider, () => cached.stream);
      if (completed) await cached.complete();

      // ResizeImage loads its own stream under a distinct cache key, while
      // calling the same production provider's loadImage for authorization.
      final thumbnail = ResizeImage(provider, width: 96);
      expect(await _resolveFailure(thumbnail), isA<ImageNotFoundException>());
      expect(cache.statusForKey(provider).pending, !completed);
      expect(cache.statusForKey(provider).keepAlive, completed);
      await _expectCachedFrame(provider, cached);
      expect(grants, 1);
    });

    test('late original failure preserves its $state replacement', () async {
      final requested = Completer<void>();
      final grant = Completer<String>();
      var grants = 0;
      resolver.fetcherOverride = (_) {
        grants++;
        if (!requested.isCompleted) requested.complete();
        return grant.future;
      };
      final provider = IMBoyCachedImageProvider(
        'u101/group/replaced-$state.png',
        const {},
      );
      final failed = _resolveFailure(provider);
      await requested.future;
      final cache = PaintingBinding.instance.imageCache;
      expect(cache.statusForKey(provider).pending, isTrue);

      // Another request has replaced this exact source while the original
      // authorization remains in flight. Its late error owns no new stream.
      expect(cache.evict(provider), isTrue);
      final replacement = IMBoyCachedImageProvider(provider.url, const {});
      expect(replacement, provider);
      final cached = _CachedFrame(image);
      addTearDown(cached.dispose);
      cache.putIfAbsent(replacement, () => cached.stream);
      if (completed) await cached.complete();
      grant.completeError(Exception('attachment grant failed: 403'));

      expect(await failed, isA<ImageNotFoundException>());
      expect(cache.statusForKey(replacement).pending, !completed);
      expect(cache.statusForKey(replacement).keepAlive, completed);
      await _expectCachedFrame(replacement, cached);
      expect(grants, 1);
    });
  }
}
