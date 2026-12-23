@TestOn('vm')
library;

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:dio/dio.dart';
import 'package:flutter_chat_core/flutter_chat_core.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flyer_chat_image_message/flyer_chat_image_message.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:photo_view/photo_view_gallery.dart';
import 'package:provider/provider.dart' as flutter_provider;

import 'package:imboy/component/chat/chat_ui_image_message.dart';
import 'package:imboy/component/extension/imboy_cache_manager.dart';
import 'package:imboy/component/http/http_client.dart' as app_http;
import 'package:imboy/component/image_gallery/image_gallery.dart';
import 'package:imboy/config/const.dart';
import 'package:imboy/config/init.dart' show serviceContainer;
import 'package:imboy/service/account_local_task_registry.dart';
import 'package:imboy/service/asset_url_resolver.dart';
import 'package:imboy/service/e2ee/attachment_encryptor.dart';
import 'package:imboy/service/e2ee/attachment_open_registry.dart';
import 'package:imboy/service/e2ee/attachment_opener.dart';
import 'package:imboy/service/storage.dart';

const _objectKey = 'u101/group/authorization-recovery.png';
const _messageId = 'group-authorization-recovery';
const _openGallery = ValueKey('open-group-image');
// Synthetic JWT fixture; no real account or backend is contacted.
const _token = 'eyJhbGciOiJIUzI1NiJ9.eyJleHAiOjQxMDI0NDQ4MDB9.c3ludGhldGlj';

class _ImagePaths extends PathProviderPlatform {
  _ImagePaths(this.root);
  final Directory root;

  @override
  Future<String?> getApplicationCachePath() async => '${root.path}/cache';

  @override
  Future<String?> getTemporaryPath() async => '${root.path}/temporary';
}

/// Use the existing real-loopback pattern, allowing only this fixture's port.
class _LoopbackImages extends HttpOverrides {
  _LoopbackImages(this.port);
  final int port;
  final _clients = <HttpClient>[];

  @override
  HttpClient createHttpClient(SecurityContext? context) {
    final client = super.createHttpClient(context);
    client.findProxy = (Uri _) => 'DIRECT';
    client.connectionFactory = (Uri uri, String? proxyHost, int? proxyPort) {
      if (uri.scheme != 'http' ||
          uri.host != '127.0.0.1' ||
          uri.port != port ||
          proxyHost != null ||
          proxyPort != null) {
        throw StateError('Only the loopback image fixture is allowed');
      }
      return Socket.startConnect(InternetAddress.loopbackIPv4, port);
    };
    _clients.add(client);
    return client;
  }

  void close() {
    for (final client in _clients) {
      client.close(force: true);
    }
  }
}

class _ImageBackend {
  _ImageBackend(this.server, this.ciphertext) {
    server.listen(_respond);
  }

  final HttpServer server;
  final Uint8List ciphertext;
  bool anchored = false;
  int grants = 0;
  int deniedGrants = 0;
  int downloads = 0;
  final unexpected = <String>[];

  String get baseUrl => 'http://127.0.0.1:${server.port}';

  Future<void> _respond(HttpRequest request) async {
    if (request.method == 'GET' &&
        request.uri.path == API.attachmentViewUrl &&
        request.uri.queryParameters['object_key'] == _objectKey &&
        request.headers.value(Keys.tokenKey) == _token) {
      grants++;
      request.response.headers.contentType = ContentType.json;
      if (!anchored) {
        deniedGrants++;
        // attach_handler:view_url + elib_response:error use HTTP 200 with
        // business code 400 until the group message anchor is committed.
        request.response.write(
          jsonEncode({
            'code': 400,
            'msg': '无权访问该附件',
            'payload': <String, Object?>{},
          }),
        );
      } else {
        request.response.write(
          jsonEncode({
            'code': 0,
            'payload': {
              'url': '$baseUrl/cipher.png?X-Amz-Signature=synthetic',
              'method': 'GET',
            },
          }),
        );
      }
    } else if (request.method == 'GET' &&
        request.uri.path == '/cipher.png' &&
        request.uri.queryParameters['X-Amz-Signature'] == 'synthetic' &&
        request.headers.value(Keys.tokenKey) == null &&
        anchored) {
      downloads++;
      request.response.headers.contentType = ContentType.binary;
      request.response.add(ciphertext);
    } else {
      unexpected.add('${request.method} ${request.uri.path}');
      request.response.statusCode = HttpStatus.forbidden;
    }
    await request.response.close();
  }
}

Widget _host(ValueNotifier<ImageMessage> message, ChatController controller) =>
    flutter_provider.MultiProvider(
      providers: [
        flutter_provider.Provider<ChatController>.value(value: controller),
        flutter_provider.Provider<UserID>.value(value: '101'),
        flutter_provider.Provider<ChatTheme>.value(value: ChatTheme.light()),
        flutter_provider.Provider<DateFormat>.value(value: DateFormat('HH:mm')),
      ],
      child: MaterialApp(
        home: Scaffold(
          body: Center(
            child: SizedBox(
              width: 240,
              child: ValueListenableBuilder<ImageMessage>(
                valueListenable: message,
                builder: (context, value, _) => GestureDetector(
                  key: _openGallery,
                  onTap: () => unawaited(
                    zoomInPhotoViewGalleryWithInitialPage(context, [
                      value.source,
                    ], 0),
                  ),
                  child: ChatUiImageMessage(message: value, index: 0),
                ),
              ),
            ),
          ),
        ),
      ),
    );

Future<void> _pumpUntil(
  WidgetTester tester,
  bool Function() complete,
  String reason, {
  String Function()? diagnostics,
}) async {
  // Advance provider retry timers while allowing real socket/file/codec work.
  // A broken production path must fail an image assertion, never hang forever.
  // 300 rounds: the decode pipeline (auth confirm → decrypt → PNG → render)
  // needs a bigger ceiling under full-suite CPU load (macOS worker run
  // 51195153850 exhausted the 150-round/30s window; #159, 2026-12-23).
  for (var i = 0; i < 300 && !complete(); i++) {
    await tester.runAsync(() async {
      await Future<void>.delayed(const Duration(milliseconds: 20));
    });
    await tester.pump(const Duration(milliseconds: 50));
  }
  expect(
    complete(),
    isTrue,
    reason: diagnostics == null
        ? reason
        : '$reason; diagnostics: ${diagnostics()}',
  );
}

bool _hasDecodedImage(WidgetTester tester, Finder scope) => tester
    .widgetList<RawImage>(
      find.descendant(of: scope, matching: find.byType(RawImage)),
    )
    .any((widget) => widget.image?.width == 2 && widget.image?.height == 3);

void main() {
  late Directory root;
  late PathProviderPlatform previousPaths;
  late HttpOverrides? previousHttp;
  late String previousUid;
  late bool previousDebugLog;
  late _ImageBackend backend;
  late _LoopbackImages network;
  late app_http.HttpClient client;
  app_http.HttpClient? previousClient;
  final resolver = AssetUrlResolver.instance;

  setUp(() async {
    previousUid = StorageService.to.getString(Keys.currentUid);
    await StorageService.to.setString(Keys.currentUid, '101');
    FlutterSecureStorage.setMockInitialValues({'secure_token': _token});
    previousDebugLog = IMBoyCacheManager.debugLogEnabled;
    IMBoyCacheManager.debugLogEnabled = false;
    previousPaths = PathProviderPlatform.instance;
    root = await Directory.systemTemp.createTemp('group-image-http-');
    PathProviderPlatform.instance = _ImagePaths(root);
    resolver.clear();
    AttachmentOpenRegistry.clear();
    // A valid 2x3 PNG with checked chunk CRCs; no pre-decoded ui.Image seam.
    final plain = base64Decode(
      'iVBORw0KGgoAAAANSUhEUgAAAAIAAAADCAIAAAA2iEnWAAAAFElEQVR4nGNUbA9hYGBgYmBgQFAAEtUBApb8HlAAAAAASUVORK5CYII=',
    );
    final sealed = AttachmentEncryptor.seal(
      plaintext: plain,
      bindingHash: AttachmentOpener.bindingFor(
        messageId: _messageId,
        chatType: 'C2G',
        fromUid: '101',
        toUid: '555',
      ),
      attachmentId: 'image',
      objectKey: _objectKey,
      mime: 'image/png',
      name: 'photo.png',
      contentKey: AttachmentEncryptor.randomContentKey(),
      baseNonce: AttachmentEncryptor.randomBaseNonce(),
      chunkSize: 32,
    );
    expect(
      AttachmentOpenRegistry.registerFromMessage(
        payload: {'attachment_descriptor': sealed.descriptor.toMap()},
        messageId: _messageId,
        chatType: 'C2G',
        fromUid: '101',
        toUid: '555',
      ),
      isTrue,
    );
    backend = _ImageBackend(
      await HttpServer.bind(InternetAddress.loopbackIPv4, 0),
      sealed.ciphertext,
    );
    previousHttp = HttpOverrides.current;
    network = _LoopbackImages(backend.server.port);
    HttpOverrides.global = network;
    previousClient = serviceContainer.isRegistered<app_http.HttpClient>()
        ? serviceContainer.get<app_http.HttpClient>()
        : null;
    client = app_http.HttpClient(
      options: BaseOptions(baseUrl: backend.baseUrl),
      retryEnabled: false,
    );
    serviceContainer.put<app_http.HttpClient>(client);
  });

  tearDown(() async {
    client.dio.close(force: true);
    network.close();
    await backend.server.close(force: true);
    HttpOverrides.global = previousHttp;
    if (previousClient != null) {
      serviceContainer.put<app_http.HttpClient>(previousClient!);
    } else {
      serviceContainer.clear();
    }
    PaintingBinding.instance.imageCache.clear();
    PaintingBinding.instance.imageCache.clearLiveImages();
    resolver.clear();
    AttachmentOpenRegistry.clear();
    FlutterSecureStorage.setMockInitialValues({});
    await StorageService.to.setString(Keys.currentUid, previousUid);
    IMBoyCacheManager.debugLogEnabled = previousDebugLog;
    PathProviderPlatform.instance = previousPaths;
    await root.delete(recursive: true);
  });

  testWidgets(
    'group grant denial then confirmation decodes encrypted image and gallery',
    (tester) async {
      const sending = ImageMessage(
        id: _messageId,
        authorId: '101',
        source: _objectKey,
        width: 2,
        height: 3,
        status: MessageStatus.sending,
        metadata: {'conversation_uk3': 'C2G_101_555'},
      );
      final message = ValueNotifier<ImageMessage>(sending);
      final controller = InMemoryChatController(messages: [sending]);
      try {
        await tester.pumpWidget(_host(message, controller));
        await _pumpUntil(
          tester,
          () => find.byIcon(CupertinoIcons.photo).evaluate().isNotEmpty,
          'The real group grant rejection must reach the image placeholder',
        );
        expect(backend.deniedGrants, 3);
        expect(backend.downloads, 0);
        expect(backend.unexpected, isEmpty);

        // The server anchor and trusted ACK status are synthetic inputs here.
        // Their persistence/event validation has separate existing coverage.
        backend.anchored = true;
        message.value = sending.copyWith(status: MessageStatus.sent);
        await _pumpUntil(
          tester,
          () => _hasDecodedImage(tester, find.byType(ChatUiImageMessage)),
          'Confirmation must replace the gray bubble with decoded PNG pixels',
        );
        expect(find.byIcon(CupertinoIcons.photo), findsNothing);
        expect(backend.grants, 4);
        expect(backend.downloads, 1);
        final recoveredState = tester.state<State>(
          find.byType(FlyerChatImageMessage),
        );
        for (final status in [MessageStatus.delivered, MessageStatus.seen]) {
          message.value = sending.copyWith(status: status);
          await tester.pump();
          expect(
            tester.state<State>(find.byType(FlyerChatImageMessage)),
            same(recoveredState),
          );
          expect(backend.grants, 4);
          expect(backend.downloads, 1);
        }

        // Remove this resource's cache, keeping the account/generation intact,
        // so opening the real gallery must authorize/download/decode again.
        final thumbnailProvider = chatUiDefaultImageProviderFactory(sending);
        final thumbnailContext = tester.element(
          find.byType(ChatUiImageMessage),
        );
        final thumbnailKey = await thumbnailProvider.obtainKey(
          createLocalImageConfiguration(thumbnailContext),
        );
        var evictedLiveImage = false;
        await tester.runAsync(() async {
          // ImageProvider.evict() does not remove a still-listened live image
          // by default. The thumbnail remains mounted behind the gallery, so
          // explicitly evict the live stream to make this a genuine cold-cache
          // recovery test rather than silently reusing decoded in-memory pixels.
          evictedLiveImage = PaintingBinding.instance.imageCache.evict(
            thumbnailKey,
            includeLive: true,
          );
          await IMBoyCacheManager().removeResource(
            _objectKey,
            owner: AccountLocalTaskOwner.capture(),
          );
          resolver.invalidate(_objectKey);
        });
        final galleryProvider = chatUiDefaultImageProviderFactory(sending);
        await tester.tap(find.byKey(_openGallery));
        await _pumpUntil(
          tester,
          () => _hasDecodedImage(tester, find.byType(PhotoViewGallery)),
          'Opening the existing gallery must render the decrypted full image',
          diagnostics: () {
            final status = PaintingBinding.instance.imageCache.statusForKey(
              galleryProvider,
            );
            final registered = AttachmentOpenRegistry.lookup(_objectKey);
            return 'grants=${backend.grants}, deniedGrants=${backend.deniedGrants}, '
                'downloads=${backend.downloads}, unexpected=${backend.unexpected}, '
                'registryPresent=${registered != null}, '
                'evictedLiveImage=$evictedLiveImage, '
                'postEvictStatus=${PaintingBinding.instance.imageCache.statusForKey(thumbnailKey)}, '
                'galleryProviderStatus=${status.toString()}, '
                'galleryRawImages=${find.descendant(of: find.byType(PhotoViewGallery), matching: find.byType(RawImage)).evaluate().length}';
          },
        );
        expect(find.byType(PhotoViewGallery), findsOneWidget);
        expect(backend.grants, 5);
        expect(backend.downloads, 2);
        expect(backend.unexpected, isEmpty);
        expect(tester.takeException(), isNull);
      } finally {
        await tester.pumpWidget(const SizedBox.shrink());
        // postTest checks fake timers before tearDown closes idle HTTP clients.
        client.dio.close(force: true);
        network.close();
        message.dispose();
        controller.dispose();
        await tester.pump();
      }
    },
  );
}
