import 'dart:async';
import 'dart:convert';

import 'package:go_router/go_router.dart';
import 'package:imboy/config/local_oa_fixture.dart';
import 'package:imboy/app_core/routing/organization_invite_link.dart';
import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoPageRoute;
import 'package:flutter/foundation.dart' show defaultTargetPlatform;
import 'package:material_ui/material_ui.dart';
import 'package:geolocator/geolocator.dart';
import 'package:imboy/component/helper/func.dart' show iPrint;
import 'package:imboy/component/ui/async_state_view.dart';
import 'package:imboy/component/ui/common_bar.dart';
import 'package:imboy/page/chat/chat/chat_page.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:webview_flutter_android/webview_flutter_android.dart';
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/theme/default/app_colors.dart';
import 'package:imboy/theme/default/app_sizes.dart';
import 'package:imboy/theme/default/app_spacing.dart';

/// `getAuthCode` 注入实现的协议面结果（OA 免登按需取码）。
///
/// 放在 component 层供 WebViewPage 的注入回调使用：桥只认识协议字段，
/// OA 应用选择、签发与错误映射由注入方（modules/enterprise_oa）完成，
/// 避免 component 反向依赖业务模块。
class ImboyBridgeAuthCode {
  const ImboyBridgeAuthCode.success({
    required this.code,
    required this.state,
    required this.expiresInSeconds,
    required this.redirectUri,
    required this.applicationKey,
  }) : errorCode = null;

  const ImboyBridgeAuthCode.failure(this.errorCode)
    : code = null,
      state = null,
      expiresInSeconds = null,
      redirectUri = null,
      applicationKey = null;

  /// 一次性 opaque code（`oa_sso_` 前缀；60s 有效期，不持久化）。
  final String? code;

  /// 签发 nonce 原值（即 OA 侧 state；exchange 绑定校验必需回传）。
  final String? state;

  /// 恒 60（服务端合同钉死）。
  final int? expiresInSeconds;

  /// 服务端回显的登记 redirect_uri（exact）。
  final String? redirectUri;

  /// 实际使用的 OA 应用标识（公开值，等同 OAuth client_id）。
  final String? applicationKey;

  /// 失败稳定码（busy / oa_not_available / network / …，见桥协议文档）。
  final String? errorCode;

  bool get ok => errorCode == null;
}

/// `imboyJSBridge` 的双向消息协议。
///
/// H5 → 原生：`imboyJSBridge.postMessage(JSON.stringify({id?, type, data?}))`
/// 原生 → H5：页面 `window` 上派发 `imboyBridgeMessage` MessageEvent，
/// `event.data = {id?, type, ok, data?, error?}`。
///
/// 方法白名单制：通道挂在所有 `imboy.pub` 页面上（通道名公开可知），
/// 因此每个新方法都必须先单独评审再添加（企业 OA 计划 §3.3 的约束）。
/// 当前方法：
/// - `ping` / `echo`：无副作用，供 OA 联调页（test_oa.html 等）验证通道；
/// - `openChat`：H5 传 `{to: '<纯数字 uid>'}`，原生打开与该用户的聊天页，
///   由用户亲手输入发送——不代发、不透传内容，无消息面副作用；
/// - `getAuthCode`：H5 按需申请 OA 免登一次性 code（不预取、不缓存）。
///   动作由 [onGetAuthCode] 注入（null = 本容器无 OA 免登能力，回
///   `oa_not_available`）；H5 可选传 `application_key` 选择应用，用户/
///   企业身份由 App 当前登录态与后端校验决定，H5 不能指定。同一桥实例
///   （= 同一 WebView 容器）同一时刻只允许一个取码在途，并发第二请求
///   立即回 `busy`——code 一次性且单一消费者（H5 侧另行防重复整条
///   登录流程）。
/// - `getLocation`：返回 App 当前经纬度（geolocator，与「附近的人」同
///   权限面），只读不外传。macOS 嵌入式 WKWebView 无 WebKit 定位 provider，
///   `navigator.geolocation` 不弹授权框直接 PERMISSION_DENIED，此桥是 H5
///   在该平台拿定位的唯一通路；暴露面与 App 自身定位功能一致，无新增敏感面。
/// 未知方法回 `unsupported` 错误回执，便于 H5 侧联调定位；
/// 坏 JSON 无法构造回执，静默忽略。
class ImboyJsBridge {
  ImboyJsBridge({
    required this.onOpenChat,
    this.onGetAuthCode,
    this.onGetLocation,
  });

  /// `openChat` 的导航动作（WebViewPage 注入）；返回 true = 已发起导航。
  final Future<bool> Function(String peerId) onOpenChat;

  /// `getAuthCode` 的取码动作（WebViewPage 注入）。入参为 H5 可选指定的
  /// `application_key`（null = 未指定，由注入方按配置裁决）。
  final Future<ImboyBridgeAuthCode> Function(String? applicationKey)?
  onGetAuthCode;

  /// `getLocation` 的取位动作（WebViewPage 注入）；成功返回
  /// {latitude, longitude, accuracy, timestamp}，失败抛错误码 String
  /// （location_service_disabled / location_permission_denied /
  /// location_timeout），由本类转成错误回执。null = 本容器无定位能力。
  final Future<Map<String, dynamic>> Function()? onGetLocation;

  /// C2C peerId 形态：纯数字 uid（EntityId 数字字符串）。
  static final RegExp _peerIdPattern = RegExp(r'^\d{1,18}$');

  /// getAuthCode 单飞标志（每桥实例 = 每容器；异常/完成后由 finally 复位）。
  bool _authCodeInFlight = false;

  /// application_key 合法形态（A5 合同 8..128 可打印非空白）。
  static bool isValidApplicationKey(String value) {
    if (value.length < 8 || value.length > 128) return false;
    return !value.contains(RegExp(r'\s'));
  }

  /// 本实例实际支持的方法（ping 回执 `methods` 声明用；getAuthCode /
  /// getLocation 仅在注入对应动作时声明，避免无能力容器误导 H5）。
  List<String> get supportedMethods => List.unmodifiable([
    'ping',
    'echo',
    'openChat',
    if (onGetAuthCode != null) 'getAuthCode',
    if (onGetLocation != null) 'getLocation',
  ]);

  /// 处理一条 H5 → 原生消息，返回应回推给页面的 JavaScript 语句；
  /// 无需回推（坏 JSON）时返回 null。
  Future<String?> handle(String raw) async {
    final Object? decoded;
    try {
      decoded = jsonDecode(raw);
    } catch (_) {
      return null;
    }
    if (decoded is! Map<String, dynamic>) return null;
    if (decoded['type'] == 'openChat') {
      return _handleOpenChat(decoded);
    }
    if (decoded['type'] == 'getAuthCode') {
      return _handleGetAuthCode(decoded);
    }
    if (decoded['type'] == 'getLocation') {
      return _handleGetLocation(decoded);
    }
    return buildReply(raw, supportedMethods: supportedMethods);
  }

  Future<String?> _handleGetAuthCode(Map<String, dynamic> decoded) async {
    final payload = _basePayload(decoded, decoded['type']);
    final handler = onGetAuthCode;
    if (handler == null) {
      payload['error'] = 'oa_not_available';
      return _replyJs(payload);
    }
    if (_authCodeInFlight) {
      payload['error'] = 'busy';
      return _replyJs(payload);
    }
    final data = decoded['data'];
    final String? key = data is Map<String, dynamic>
        ? data['application_key']?.toString()
        : null;
    if (key != null && !isValidApplicationKey(key)) {
      payload['error'] = 'badRequest';
      return _replyJs(payload);
    }
    _authCodeInFlight = true;
    try {
      final outcome = await handler(key);
      if (outcome.ok) {
        payload
          ..['ok'] = true
          ..['data'] = {
            'code': outcome.code,
            'state': outcome.state,
            'expires_in': outcome.expiresInSeconds,
            'redirect_uri': outcome.redirectUri,
            'application_key': outcome.applicationKey,
          };
      } else {
        payload['error'] = outcome.errorCode ?? 'unknown';
      }
    } catch (e) {
      iPrint('[ImboyJsBridge] getAuthCode failed: ${e.runtimeType}');
      payload['error'] = 'unknown';
    } finally {
      _authCodeInFlight = false;
    }
    return _replyJs(payload);
  }

  /// `getLocation`：错误码由注入方以 String 抛出并透传；非 String 异常
  /// 统一归为 location_failed，不把内部异常细节回推给页面。
  Future<String?> _handleGetLocation(Map<String, dynamic> decoded) async {
    final payload = _basePayload(decoded, decoded['type']);
    try {
      final data = await onGetLocation!();
      payload
        ..['ok'] = true
        ..['data'] = data;
    } catch (e) {
      payload['error'] = e is String ? e : 'location_failed';
    }
    return _replyJs(payload);
  }

  Future<String?> _handleOpenChat(Map<String, dynamic> decoded) async {
    final payload = _basePayload(decoded, decoded['type']);
    final data = decoded['data'];
    final String to = data is Map<String, dynamic>
        ? (data['to']?.toString() ?? '')
        : '';
    if (!_peerIdPattern.hasMatch(to)) {
      payload['error'] = 'invalid_to';
      return _replyJs(payload);
    }
    try {
      final opened = await onOpenChat(to);
      payload
        ..['ok'] = opened
        ..['data'] = {'to': to};
      if (!opened) payload['error'] = 'not_mounted';
    } catch (e) {
      payload['error'] = 'navigate_failed';
      iPrint('[ImboyJsBridge] openChat navigate failed: ${e.runtimeType}');
    }
    return _replyJs(payload);
  }

  /// 处理同步协议方法（ping/echo/未知），返回回推 JS；坏 JSON 返回 null。
  /// 公开保留：纯函数便于单测，异步分发入口 [handle] 对非 openChat /
  /// getAuthCode 消息委托到这里。
  ///
  /// [supportedMethods] 非空时 ping 回执附带 `methods` 声明（H5 能力
  /// 检测用，不发码、不登录）；缺省不带字段（旧调用方/旧测试兼容）。
  static String? buildReply(String raw, {List<String>? supportedMethods}) {
    final Object? decoded;
    try {
      decoded = jsonDecode(raw);
    } catch (_) {
      return null;
    }
    if (decoded is! Map<String, dynamic>) return null;
    final type = decoded['type'] is String ? decoded['type'] : '';
    final payload = _basePayload(decoded, type);
    switch (type) {
      case 'ping':
        payload
          ..['ok'] = true
          ..['data'] = {
            'pong': true,
            'ts': DateTime.now().millisecondsSinceEpoch,
            if (supportedMethods != null)
              'methods': List<String>.unmodifiable(supportedMethods),
          };
      case 'echo':
        payload
          ..['ok'] = true
          ..['data'] = decoded['data'];
      default:
        payload['error'] = 'unsupported';
    }
    return _replyJs(payload);
  }

  static Map<String, dynamic> _basePayload(
    Map<String, dynamic> decoded,
    Object? type,
  ) {
    return <String, dynamic>{
      if (decoded['id'] != null) 'id': decoded['id'],
      'type': type is String ? type : '',
      'ok': false,
    };
  }

  static String _replyJs(Map<String, dynamic> payload) {
    return "window.dispatchEvent(new MessageEvent('imboyBridgeMessage', "
        '{data: ${jsonEncode(payload)}}));';
  }
}

class WebViewPage extends StatefulWidget {
  final String url;
  final String title;
  final void Function(String url)? errorCallback;
  final bool allowOaDevicePermissions;

  /// OA 免登按需取码动作（可选；工作台等持有 OA 上下文的调用方注入）。
  /// null = 本容器无 OA 免登能力（getAuthCode 回 `oa_not_available`）。
  /// 签名与 [ImboyJsBridge.onGetAuthCode] 一致；实现不得向 H5 返回
  /// IMBoy Token/JWT/刷新凭证（只回一次性 code 信封）。
  final Future<ImboyBridgeAuthCode> Function(String? applicationKey)?
  oaAuthCodeHandler;

  const WebViewPage(
    this.url,
    this.title, {
    super.key,
    this.errorCallback,
    this.oaAuthCodeHandler,
    this.allowOaDevicePermissions = false,
  });

  @override
  State<StatefulWidget> createState() => WebViewPageState();
}

class WebViewPageState extends State<WebViewPage> {
  /// H5 桥（openChat 导航 / getLocation 取位动作由本 State 提供 context）。
  /// getAuthCode 的并发单飞（busy）由桥实例内部保证（每桥 = 每容器）。
  late final bool _localOa =
      widget.oaAuthCodeHandler != null &&
      widget.url == LocalOaFixture.url &&
      LocalOaFixture.enabled;
  bool _allowsBridge(String url) =>
      _localOa ? url == LocalOaFixture.url : isJsBridgeHost(url);

  late final ImboyJsBridge _bridge = ImboyJsBridge(
    onOpenChat: _localOa ? (_) async => false : _openNativeChat,
    onGetAuthCode: widget.oaAuthCodeHandler,
    onGetLocation: _localOa ? null : _getLocation,
  );

  /// controller/title 归 State 持有：上层 rebuild 会向路由页传入新的
  /// widget 实例，若可变状态挂 widget 上，新实例字段为空会导致 build
  /// 期空断言崩溃（openChat 打开聊天 → 未读徽标更新 → 触发过一次）。
  WebViewController? _controller;
  late String title = widget.title;
  late String _currentUrl = widget.url;
  bool _loading = true;
  bool _failed = false;
  bool _httpWarning = false;
  int _progress = 0;
  int _loadGeneration = 0;

  /// 仅允许的 URL scheme。
  ///
  /// 这里刻意**不做域名白名单**：扫码后打开第三方链接是正常功能
  /// （`scanner_result_page` 先展示文本、用户显式点「在浏览器打开」才进来），
  /// 域名白名单会直接废掉它。真正的提权面是 scheme：
  ///   - `file:` + unrestricted JS = 读应用私有目录再外传
  ///   - `javascript:` = 在当前页上下文执行任意脚本
  ///   - `intent:` / `content:` = 跨应用组件调用
  /// 而 `isUrl()`（`helper/func.dart:61`）放行 ftp/rtsp/mms，且其 scheme 组是
  /// 可选的（`://evil` 也能匹配），指望调用方过滤不成立 —— 守卫放在这里，
  /// 两个调用点一并覆盖。
  static const Set<String> allowedSchemes = {'http', 'https'};

  /// 允许挂 JS 通道的域名后缀（自家 H5）
  static const List<String> jsBridgeHostSuffixes = ['imboy.pub'];

  static bool isSchemeAllowed(String url) {
    final Uri? uri = Uri.tryParse(url);
    if (uri == null || uri.host.isEmpty) return false;
    return allowedSchemes.contains(uri.scheme.toLowerCase());
  }

  static bool isJsBridgeHost(String url) {
    final Uri? uri = Uri.tryParse(url);
    if (uri == null || !allowedSchemes.contains(uri.scheme.toLowerCase())) {
      return false;
    }
    final String host = uri.host.toLowerCase();
    return jsBridgeHostSuffixes.any((s) => host == s || host.endsWith('.$s'));
  }

  /// 只有明确的 OA 入口可申请设备能力；不将子域或跳转页面扩展为可信源。
  static bool allowsOaDevicePermissions({
    required bool enabled,
    required String initialUrl,
    required String? currentUrl,
    String? requestOrigin,
  }) {
    bool trusted(String? value) {
      final uri = value == null ? null : Uri.tryParse(value);
      return uri != null &&
          uri.scheme == 'https' &&
          uri.host == 'imboy.pub' &&
          uri.port == 443 &&
          uri.userInfo.isEmpty;
    }

    return enabled &&
        trusted(initialUrl) &&
        trusted(currentUrl) &&
        (requestOrigin == null || trusted(requestOrigin));
  }

  @override
  void initState() {
    super.initState();

    _controller =
        WebViewController(
            onPermissionRequest: (request) =>
                unawaited(_handleDeviceRequest(request)),
          )
          ..setJavaScriptMode(JavaScriptMode.unrestricted)
          // 注意：JavaScriptMode.unrestricted 是 JS bridge（javascriptChannel）
          // 正常工作的必要条件。第三方 HTTP(S) 页面同样在应用内显示，
          // 但不会获得自家 H5 桥接能力；桥消息另按当前 origin 复核权限。
          ..setNavigationDelegate(
            NavigationDelegate(
              onProgress: (progress) {
                if (mounted && _loading && !_failed) {
                  setState(() => _progress = progress.clamp(0, 100));
                }
              },
              onPageStarted: (url) {
                if (!mounted || !isSchemeAllowed(url)) return;
                setState(() {
                  _currentUrl = url;
                  _loading = true;
                  _failed = false;
                  _httpWarning = false;
                  _progress = 0;
                });
                if (widget.url.contains("weixin.qq.com/r/") ||
                    widget.url.contains("weixin.qq.com/x/")) {
                  widget.errorCallback?.call(widget.url);
                }
              },
              onPageFinished: (url) => unawaited(_finishPage(url)),
              onWebResourceError: (error) {
                if (error.isForMainFrame == false) return;
                if (error.url != null && error.url != _currentUrl) return;
                if (error.isForMainFrame == true || error.url == _currentUrl) {
                  _failPage();
                }
              },
              onHttpError: (error) {
                // 插件未暴露主框架标记；Android 在 request 中提供请求 URL。
                // 子资源的 HTTP 失败不应改变整页状态；未知 URL 保留原警告。
                final uri = error.request?.uri ?? error.response?.uri;
                if (uri != null &&
                    uri.removeFragment() !=
                        Uri.parse(_currentUrl).removeFragment()) {
                  return;
                }
                if (!mounted ||
                    _failed ||
                    (error.response?.statusCode ?? 0) < 400) {
                  return;
                }
                setState(() {
                  _httpWarning = true;
                  _loading = false;
                });
              },
              onNavigationRequest: (NavigationRequest request) {
                if (_localOa && !LocalOaFixture.allowsNavigation(request.url)) {
                  return NavigationDecision.prevent;
                }
                final invite = organizationInviteLocation(request.url);
                if (request.isMainFrame && invite != null) {
                  final router = GoRouter.maybeOf(context);
                  if (router != null && mounted) {
                    setState(() => _loading = false);
                    unawaited(router.push<void>(invite));
                  }
                  return NavigationDecision.prevent;
                }
                // 原为一段被注释掉的判断，且逻辑是反的（拦自家域名、放行其余）。
                // 页内跳转同样必须过 scheme 闸：首屏是 https，但页面可以把用户
                // 导航到 file:/javascript:/intent: 完成提权。
                if (!isSchemeAllowed(request.url)) {
                  return NavigationDecision.prevent;
                }
                return NavigationDecision.navigate;
              },
            ),
          );

    // 正式入口沿用域名规则，隔离 QA 页仅允许固定回环地址调用桥。
    if (_allowsBridge(widget.url)) {
      _controller!.addJavaScriptChannel(
        'imboyJSBridge', // 与h5 端的一致 不然收不到消息
        onMessageReceived: (JavaScriptMessage message) {
          unawaited(_handleBridgeMessage(message.message));
        },
      );
    }

    // 首屏加载不一定经过 onNavigationRequest（各平台实现不一致），单独把闸。
    if (isSchemeAllowed(widget.url)) {
      unawaited(_loadPage(clearCache: true));
    } else {
      _loading = false;
      _failed = true;
      widget.errorCallback?.call(widget.url);
    }

    // H5 设备能力（定位/相机）授权接线。iOS 的 WKWebView 无回调时默认
    // prompt 系统权限弹窗（Info.plist 描述已备）。macOS 使用 WKWebView，
    // 不走 Android 的平台回调；不向任意网页增添敏感桥方法。
    final platform = _controller!.platform;
    if (platform is AndroidWebViewController) {
      unawaited(_wireAndroidDevicePermissions(platform));
    }

    // setBackgroundColor is not supported on macOS
    if (defaultTargetPlatform != TargetPlatform.macOS) {
      _controller!.setBackgroundColor(AppColors.transparent);
    }
  }

  Future<void> _loadPage({bool clearCache = false}) async {
    final controller = _controller;
    final url = _currentUrl;
    if (controller == null || !isSchemeAllowed(url)) return;
    if (_loading && !clearCache) return;
    final generation = ++_loadGeneration;
    setState(() {
      _loading = true;
      _failed = false;
      _httpWarning = false;
      _progress = 0;
    });
    try {
      if (clearCache && _allowsBridge(url)) await controller.clearCache();
      if (!mounted || generation != _loadGeneration) return;
      await controller.loadRequest(Uri.parse(url));
    } catch (_) {
      if (mounted && generation == _loadGeneration) _failPage();
    }
  }

  void _failPage() {
    if (!mounted || _failed) return;
    setState(() {
      _loading = false;
      _failed = true;
      _httpWarning = false;
    });
    widget.errorCallback?.call(t.common.cannotOpenWebpage);
  }

  Future<void> _finishPage(String url) async {
    if (!mounted || _failed || url != _currentUrl) return;
    setState(() => _loading = false);
    if (title.isNotEmpty) return;
    try {
      final fetched = await _controller?.getTitle();
      if (mounted &&
          url == _currentUrl &&
          fetched != null &&
          fetched.isNotEmpty) {
        setState(() => title = fetched);
      }
    } catch (_) {
      // 页面标题不可用时保留原标题，不影响正文。
    }
  }

  /// 桥消息入口：分发并异步回推。
  ///
  /// 通道跨导航常驻。收发时都要按当前页复核，QA 回调页无桥权限。
  ///
  /// 慢方法（getAuthCode 含网络请求，秒级）在途期间页面可能已离开
  /// imboy.pub：回执投递前**再次**复核当前页 URL，fail-closed 丢弃，
  /// 不把取码结果交给已导航走的页面。
  Future<void> _handleBridgeMessage(String raw) async {
    try {
      final String? current = await _controller?.currentUrl();
      if (current == null || !_allowsBridge(current)) return;
      final String? reply = await _bridge.handle(raw);
      if (reply == null) return;
      final String? atReply = await _controller?.currentUrl();
      if (atReply == null || !_allowsBridge(atReply)) return;
      await _controller?.runJavaScript(reply);
    } catch (_) {}
  }

  /// `openChat` 桥动作：打开与该用户的原生聊天页，由用户亲手输入发送。
  /// peerTitle/avatar 传空——ChatPage 内部自行解析 peer 信息。
  /// 回执语义是「已发起导航」：push 后立即返回，不等聊天页关闭——
  /// 否则 H5 侧的回执超时（5s）必先到期。
  Future<bool> _openNativeChat(String peerId) async {
    if (!mounted) return false;
    unawaited(
      Navigator.of(context).push(
        CupertinoPageRoute<dynamic>(
          builder: (_) => ChatPage(
            peerId: peerId,
            type: 'C2C',
            peerTitle: '',
            peerAvatar: '',
            peerSign: '',
          ),
        ),
      ),
    );
    return true;
  }

  /// `getLocation` 桥动作：走 App 自身定位（geolocator，与「附近的人」
  /// 同通道同权限面）。macOS 嵌入式 WKWebView 无 WebKit 定位 provider，
  /// H5 标准 `navigator.geolocation` 直接 PERMISSION_DENIED 且不弹授权
  /// 框，此桥是该平台 H5 取位唯一通路。
  ///
  /// requestPermission 刻意不加 timeout：macOS 首次定位会弹系统授权框，
  /// 由用户点击节奏决定耗时；总时长上限由 H5 侧回执超时兜底。
  /// 失败抛错误码 String：location_service_disabled /
  /// location_permission_denied / location_timeout。
  Future<Map<String, dynamic>> _getLocation() async {
    const checkTimeout = Duration(seconds: 5);
    try {
      if (!await Geolocator.isLocationServiceEnabled().timeout(checkTimeout)) {
        throw 'location_service_disabled';
      }
      var permission = await Geolocator.checkPermission().timeout(checkTimeout);
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        throw 'location_permission_denied';
      }
      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 15),
        ),
      );
      return {
        'latitude': position.latitude,
        'longitude': position.longitude,
        'accuracy': position.accuracy,
        'timestamp': position.timestamp.millisecondsSinceEpoch,
      };
    } on TimeoutException {
      throw 'location_timeout';
    }
  }

  /// Android WebView 的定位与相机授权（如 test_oa.html 的 Web 标准定位/
  /// getUserMedia）。普通浏览拒绝设备能力；明确 OA 入口复验当前来源，
  /// 仅相机和定位走系统权限流程，其他资源拒绝。
  Future<void> _wireAndroidDevicePermissions(
    AndroidWebViewController controller,
  ) async {
    await controller.setGeolocationEnabled(true);
    await controller.setGeolocationPermissionsPromptCallbacks(
      onShowPrompt: (request) async {
        if (!await _allowsDeviceRequest(request.origin)) {
          return const GeolocationPermissionsResponse(
            allow: false,
            retain: false,
          );
        }
        final status = await Permission.locationWhenInUse.request();
        return GeolocationPermissionsResponse(
          allow: status.isGranted && await _allowsDeviceRequest(request.origin),
          retain: false,
        );
      },
    );
  }

  Future<bool> _allowsDeviceRequest([String? requestOrigin]) async {
    if (!mounted || !widget.allowOaDevicePermissions) return false;
    try {
      final current = await _controller?.currentUrl();
      return mounted &&
          allowsOaDevicePermissions(
            enabled: widget.allowOaDevicePermissions,
            initialUrl: widget.url,
            currentUrl: current,
            requestOrigin: requestOrigin,
          );
    } catch (_) {
      return false;
    }
  }

  Future<void> _handleDeviceRequest(WebViewPermissionRequest request) async {
    if (request.types.length == 1 &&
        request.types.contains(WebViewPermissionResourceType.camera) &&
        await _allowsDeviceRequest()) {
      final status = await Permission.camera.request();
      if (status.isGranted && await _allowsDeviceRequest()) {
        await request.grant();
        return;
      }
    }
    await request.deny();
  }

  @override
  void dispose() {
    _loadGeneration++;
    // 通道现在是按域名条件注册的，移除也必须同条件，否则移除未注册的通道
    if (_allowsBridge(widget.url)) {
      _controller!.removeJavaScriptChannel('imboyJSBridge');
    }
    // dispose 不能 await：捕获异步错误，避免污染 zone。
    unawaited(_controller!.clearLocalStorage().catchError((Object _) {}));
    _controller = null;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    PlatformWebViewWidgetCreationParams params =
        PlatformWebViewWidgetCreationParams(controller: _controller!.platform);
    if (_controller!.platform is AndroidWebViewController) {
      params =
          AndroidWebViewWidgetCreationParams.fromPlatformWebViewWidgetCreationParams(
            params,
            displayWithHybridComposition: true,
          );
    }
    return Scaffold(
      appBar: GlassAppBar(
        titleWidget: Text(
          title,
          // style: AppStyle.navAppBarTitleStyle,
        ),
        automaticallyImplyLeading: true,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) => Column(
          children: [
            if (_httpWarning)
              ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight: constraints.maxHeight / 2,
                ),
                child: SingleChildScrollView(
                  child: Semantics(
                    key: const ValueKey('webview-load-warning'),
                    liveRegion: true,
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.regular),
                      child: Row(
                        children: [
                          Expanded(child: Text(t.common.webpageLoadProblem)),
                          TextButton(
                            style: TextButton.styleFrom(
                              minimumSize: const Size.square(
                                AppSizes.touchTarget,
                              ),
                            ),
                            onPressed: () => unawaited(_loadPage()),
                            child: Text(t.common.buttonRetry),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Offstage(
                    offstage: _failed,
                    child: WebViewWidget.fromPlatformCreationParams(
                      params: params,
                    ),
                  ),
                  if (_failed)
                    AsyncStateView(
                      key: const ValueKey('webview-error'),
                      isLoading: false,
                      isEmpty: false,
                      error: true,
                      errorText: t.common.cannotOpenWebpage,
                      onRetry: isSchemeAllowed(_currentUrl)
                          ? () => unawaited(_loadPage())
                          : null,
                      child: const SizedBox.shrink(),
                    ),
                  if (_loading)
                    Align(
                      alignment: Alignment.topCenter,
                      child: LinearProgressIndicator(
                        value: _progress == 0 ? null : _progress / 100,
                        semanticsLabel: t.common.webpageLoading,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
