import 'package:imboy/config/env.dart';
import 'package:imboy/app_core/routing/channel_link.dart';

import 'dart:async';

import 'package:imboy/theme/default/font_types.dart';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:imboy/component/ui/app_loading.dart';
import 'package:imboy/capabilities/capability_locator.dart';
import 'package:imboy/capabilities/contracts/media_picker_capability.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:permission_handler/permission_handler.dart'
    show
        Permission,
        PermissionActions,
        PermissionStatusGetters,
        openAppSettings;
import 'package:imboy/component/helper/func.dart';
import 'package:imboy/component/http/http_client.dart';
import 'package:imboy/component/http/http_response.dart';
import 'package:imboy/config/const.dart';
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/store/model/model_parse_utils.dart';
import 'package:go_router/go_router.dart';
import 'package:imboy/store/repository/group_member_repo_sqlite.dart';
import 'package:imboy/store/repository/user_repo_local.dart';
import 'package:imboy/service/event_bus.dart';
import 'package:imboy/service/account_preferences.dart';
import 'package:imboy/service/sqlite.dart';
import 'package:imboy/service/browser_attachment_durability.dart'
    show durableBrowserAccountDatabase;
import 'package:imboy/service/events/common_events.dart';
import 'package:imboy/page/scanner/qr_login_confirm_page.dart';
import 'package:imboy/page/scanner/qr_login_intent.dart';
import 'package:imboy/page/scanner/scanner_result_page.dart';
import 'package:imboy/page/scanner/scanner_provider.dart';
import 'package:imboy/modules/organization/presentation/org_join_scanner_page.dart'
    show parseOrgJoinDeepLink;
import 'package:imboy/theme/default/app_colors.dart';
import 'package:imboy/theme/default/app_spacing.dart';

class ScannerPage extends ConsumerStatefulWidget {
  const ScannerPage({super.key});

  @override
  ConsumerState<ScannerPage> createState() => _ScannerPageState();
}

class _ScannerPageState extends ConsumerState<ScannerPage>
    with SingleTickerProviderStateMixin {
  late MobileScannerController controller;
  bool _isControllerInitialized = false;
  // 相机启动失败的可见反馈状态：区分权限被拒 vs 其他初始化失败
  bool _startFailed = false;
  bool _permissionDenied = false;

  StreamSubscription<dynamic>? _localeSubscription;

  @override
  void initState() {
    super.initState();
    // 禁用自动启动，在 widget 构建完成后手动启动
    controller = MobileScannerController(
      formats: [BarcodeFormat.all],
      autoStart: false, // 关键：禁用自动启动
    );

    // 延迟启动，确保 UI 完全加载
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _startScanner();
    });

    // 监听语言变化
    _localeSubscription = LocaleSettings.getLocaleStream().listen((_) {
      if (mounted) {
        setState(() {});
      }
    });
  }

  Future<void> _startScanner() async {
    if (_isControllerInitialized || !mounted) return;

    // BUG#141：mobile_scanner 7.x 的 start() 把权限被拒异常吞进
    // controller.value.error（不向外抛）——下方 `on MobileScannerException`
    // 分支永远不可达，权限被拒时只能看到库默认英文错误文案，无「去设置」引导。
    // 必须先自行请求权限：被拒即进入 _buildStartErrorView 引导分支。
    final status = await Permission.camera.request();
    if (!status.isGranted) {
      if (mounted) {
        setState(() {
          _startFailed = true;
          _permissionDenied = true;
        });
      }
      return;
    }

    try {
      await controller.start();
      // BUG#141 补刀：start() 成功返回≠启动成功——mobile_scanner 7.x 的
      // start() 把 MobileScannerException 吞进 value.error 不向外抛
      // （上方 `on MobileScannerException` 分支永远不可达，摄像头被占用
      // 等非权限失败同样走这条）。必须主动检查吞掉的错误。
      final startError = controller.value.error;
      if (startError != null) {
        if (mounted) {
          setState(() {
            _startFailed = true;
            _permissionDenied =
                startError.errorCode == MobileScannerErrorCode.permissionDenied;
          });
        }
        return;
      }
      if (mounted) {
        setState(() {
          _isControllerInitialized = true;
          _startFailed = false;
          _permissionDenied = false;
        });
      }
    } on MobileScannerException catch (e) {
      if (kDebugMode) debugPrint('Failed to start scanner: ${e.errorCode}');
      if (mounted) {
        setState(() {
          _startFailed = true;
          _permissionDenied =
              e.errorCode == MobileScannerErrorCode.permissionDenied;
        });
      }
    } on Exception catch (e) {
      if (kDebugMode) debugPrint('Failed to start scanner: ${e.runtimeType}');
      if (mounted) {
        setState(() {
          _startFailed = true;
          _permissionDenied = false;
        });
      }
    }
  }

  /// 相机初始化失败时的可见引导：权限被拒 → 去设置开启；其他失败 → 重试
  Widget _buildStartErrorView(BuildContext context) {
    final t = context.t;
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              CupertinoIcons.exclamationmark_triangle,
              size: 44,
              color: AppColors.onPrimary.withValues(alpha: 0.7),
            ),
            const SizedBox(height: 16),
            Text(
              _permissionDenied
                  ? t.common.noPermission
                  : t.common.permissionAcquisitionFailed,
              textAlign: TextAlign.center,
              style: context.textStyle(
                FontSizeType.medium,
                color: AppColors.onPrimary,
              ),
            ),
            const SizedBox(height: 24),
            CupertinoButton(
              color: AppColors.primaryDark,
              borderRadius: BorderRadius.circular(8),
              onPressed: _permissionDenied
                  ? () => openAppSettings()
                  : _startScanner,
              // 实底按钮文字必须显式 onPrimary（同 apply_friend_page）
              child: Text(
                _permissionDenied ? t.main.setting : t.common.buttonRetry,
                style: context.textStyle(
                  FontSizeType.body,
                  fontWeight: FontWeight.w600,
                  color: AppColors.onPrimary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _localeSubscription?.cancel();
    controller.dispose();
    super.dispose();
  }

  Future<void> onDetect(BarcodeCapture barcodes) async {
    final scannerNotifier = ref.read(scannerProvider.notifier);
    final scannerState = ref.read(scannerProvider);

    if (!scannerState.attainableResult) {
      return;
    }

    scannerNotifier.updateBarcode(barcodes);
    scannerNotifier.startProcessing();

    final barcodeStr = barcodes.barcodes.last.rawValue;
    if (barcodeStr == null) {
      return;
    }

    // slice-4: 优先识别 web 登录 QR（imboy://qr_login/<token> 私有 scheme），
    // 不命中再 fallback 到现有 user/group/channel HTTP URL 名片识别。
    final intent = detectQrLoginIntent(barcodeStr);
    if (intent is QrLoginIntentWebLogin) {
      if (!mounted) return;
      Navigator.push(
        context,
        CupertinoPageRoute<dynamic>(
          builder: (context) => QrLoginConfirmPage(qrToken: intent.qrToken),
        ),
      );
      return;
    }

    // org join 邀请 deep link（imboy://org/join?c=CODE）：推进加入企业
    // 确认流（对话框预填码直接 preview「确认加入 XX 企业」）。只认 deep
    // link 契约——裸 8 位明码在通用扫一扫不触发（任意 8 位文本误判风险）。
    // pushReplacement 复用扫码页的 go_router 栈位：join 成功切换工作区
    // 后 picker 页自 pop，不再落回扫码取景页。
    final orgJoinCode = parseOrgJoinDeepLink(barcodeStr);
    if (orgJoinCode != null) {
      if (!mounted) return;
      context.pushReplacement(
        '/organization/picker?autoJoin=1&code=$orgJoinCode',
      );
      return;
    }

    final channelLocation = channelLinkLocation(barcodeStr);
    if (channelLocation != null) {
      if (mounted) context.pushReplacement(channelLocation);
      return;
    }

    bool isIMBoyQrcode = barcodeStr.endsWith(qrcodeDataSuffix);
    final scannedUri = Uri.tryParse(barcodeStr);
    final apiOrigin = Uri.parse(Env().apiBaseUrl);
    final trustedQr =
        scannedUri != null &&
        scannedUri.scheme == apiOrigin.scheme &&
        scannedUri.host == apiOrigin.host &&
        scannedUri.port == apiOrigin.port &&
        scannedUri.userInfo.isEmpty &&
        const {
          '/api/v1/user/qrcode',
          '/api/v1/group/qrcode',
          '/api/v1/channel/qrcode',
        }.contains(scannedUri.path);
    if (isUrl(barcodeStr) && isIMBoyQrcode && trustedQr) {
      final account = AccountPreferences.capture();
      final client = HttpClient.client;
      bool isCurrent() =>
          account.isCurrent &&
          identical(client, HttpClient.client) &&
          Uri.parse(Env().apiBaseUrl) == apiOrigin;
      IMBoyHttpResponse resp = await client.get(barcodeStr);
      if (!resp.ok) {
        AppLoading.showError(resp.msg);
        return;
      }
      Map<String, dynamic> payload = IMBoyHttpResponse.payloadAsMap(
        resp.payload,
      );
      if (kDebugMode) debugPrint("> on qrcode: type=${payload['type']}");
      String result = IMBoyHttpResponse.payloadStr(payload, 'result') ?? '';
      String type = IMBoyHttpResponse.payloadStr(payload, 'type') ?? 'user';
      if (result == '' && type == 'user') {
        if (!mounted) return;
        // 统一走 go_router：原生 push 的 PeopleInfoPage 内
        // contact_setting/_goToChat 入口会失灵（混用排查批次3）
        // ⚠️ 本页必须经 go_router 打开（context.push('/scanner')），禁止原生
        // rootNavigator push：pushReplacement 替换的是 go_router 栈顶——go_router
        // 打开时栈顶是扫码页（替换后栈底仍有 tab 壳，资料页可返回）；原生打开时
        // go_router 栈里没有扫码页，会误把 tab 壳替换掉 → 资料页 canPop=false
        // 无返回键，用户被卡死（2026-09-22 实测，修复=right_button 入口改 go_router）。
        context.pushReplacement(
          '/people_info/${parseModelString(payload['id'])}?scene=qrcode',
        );
      } else if (result == '' && type == 'group') {
        final String joinedGid = parseModelString(payload['id']);
        if (!isCurrent()) return;
        final member = IMBoyHttpResponse.payloadAsMap(payload['group_member']);
        final saved = await GroupMemberRepo().saveOwnQrMembership(
          member,
          group: joinedGid,
          owner: account.owner.uid,
          isCurrent: isCurrent,
        );
        if (!saved || !isCurrent()) return;
        if (kIsWeb && member.containsKey('journal_member_epoch')) {
          final database = await SqliteService.to.db;
          if (!isCurrent()) return;
          if (database == null) {
            throw StateError('QR membership DB unavailable');
          }
          await durableBrowserAccountDatabase(
            database,
            databaseName: SqliteService.databaseNameForUid(account.owner.uid),
          );
          if (!isCurrent()) return;
        }
        // 自己入群落库后 fire：群头像拼图缓存按 gid 失效
        AppEventBus.fire(
          GroupMemberUpdateEvent(
            groupId: joinedGid,
            userId: UserRepoLocal.to.currentUid,
            changeType: 'join',
          ),
        );
        if (!mounted) return;
        // 统一走 go_router：原生 push 的 ChatPage 内 go_router 调用会失灵
        context.push(
          '/chat/${parseModelString(payload['id'])}',
          extra: {
            'type': 'C2G',
            'title': IMBoyHttpResponse.payloadStr(payload, 'title') ?? '',
            'avatar': IMBoyHttpResponse.payloadStr(payload, 'avatar') ?? '',
            'options': {'memberCount': payload['member_count']},
          },
        );
      } else if (result == '' && type == 'channel') {
        final id = parseModelString(payload['id']);
        if (RegExp(r'^[1-9][0-9]*$').hasMatch(id) && mounted) {
          context.pushReplacement('/channel/$id');
        }
      } else if (result == 'user_not_exist') {
        await _showResult(t.common.userNotExist);
      } else if (result == 'user_is_disabled_or_deleted') {
        // 用户被禁用或已删除
        await _showResult(t.common.userDisabledOrDeleted);
      }
    } else {
      if (!mounted) return;
      Navigator.push(
        context,
        CupertinoPageRoute<dynamic>(
          builder: (context) => ScannerResultPage(scanResult: barcodeStr),
        ),
      );
    }
  }

  Future<void> _showResult(String txt) {
    return showCupertinoDialog<void>(
      context: context,
      builder: (dialogContext) => CupertinoAlertDialog(
        content: Text(txt),
        actions: [
          CupertinoDialogAction(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(t.common.buttonClose),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final scannerState = ref.watch(scannerProvider);

    final scanWindow = Rect.fromCenter(
      center: MediaQuery.sizeOf(context).center(Offset.zero),
      width: 320,
      height: 320,
    );
    return Scaffold(
      // 相机取景全屏背景，固定纯黑（与明暗主题无关）
      backgroundColor: AppColors.darkBackground,
      body: Builder(
        builder: (context) {
          return Stack(
            children: [
              if (_startFailed) _buildStartErrorView(context),
              if (!_startFailed) ...[
                MobileScanner(
                  fit: BoxFit.contain,
                  scanWindow: scanWindow,
                  controller: controller,
                  onDetect: onDetect,
                ),
                CustomPaint(painter: ScannerOverlay(scanWindow)),
              ],
              SafeArea(
                bottom: false,
                minimum: const EdgeInsets.all(AppSpacing.small),
                child: CupertinoButton(
                  padding: EdgeInsets.zero,
                  onPressed: () => Navigator.pop(context),
                  child: Icon(
                    CupertinoIcons.back,
                    color: AppColors.onPrimary,
                    size: 28,
                    semanticLabel: t.common.buttonBack,
                  ),
                ),
              ),
              if (!_startFailed)
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Container(
                    alignment: Alignment.bottomCenter,
                    height: 100,
                    // 相机控制条半透明蒙层，固定黑底
                    color: AppColors.darkBackground.withValues(alpha: 0.4),
                    child: SafeArea(
                      top: false,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          ValueListenableBuilder(
                            valueListenable: controller,
                            builder:
                                (context, MobileScannerState state, child) {
                                  final isTorchOn =
                                      state.torchState == TorchState.on;
                                  return IconButton(
                                    color: AppColors.onPrimary,
                                    icon: Icon(
                                      isTorchOn
                                          ? CupertinoIcons.lightbulb_fill
                                          : CupertinoIcons.lightbulb_slash,
                                      color: isTorchOn
                                          ? AppColors.iosYellow
                                          : AppColors.onPrimary.withValues(
                                              alpha: 0.5,
                                            ),
                                    ),
                                    iconSize: 32.0,
                                    tooltip: isTorchOn
                                        ? t.common.turnOffFlashlight
                                        : t.common.turnOnFlashlight,
                                    onPressed: () => controller.toggleTorch(),
                                  );
                                },
                          ),
                          IconButton(
                            color: AppColors.onPrimary,
                            icon: scannerState.isStarted
                                ? const Icon(CupertinoIcons.pause_circle_fill)
                                : const Icon(CupertinoIcons.play_arrow),
                            iconSize: 32.0,
                            tooltip: scannerState.isStarted
                                ? t.common.pauseScan
                                : t.common.resumeScan,
                            onPressed: () {
                              scannerState.isStarted
                                  ? controller.stop()
                                  : controller.start();
                              ref
                                  .read(scannerProvider.notifier)
                                  .toggleScanning(!scannerState.isStarted);
                            },
                          ),
                          Expanded(
                            child: SizedBox(
                              height: 20,
                              child: FittedBox(
                                child: Text(
                                  t.account.scanQrCode,
                                  style: const TextStyle(
                                    color: AppColors.onPrimary,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          IconButton(
                            color: AppColors.onPrimary,
                            icon: ValueListenableBuilder(
                              valueListenable: controller,
                              builder:
                                  (
                                    context,
                                    MobileScannerState cameraFacing,
                                    child,
                                  ) {
                                    final iconData =
                                        CupertinoIcons.camera_rotate_fill;
                                    return Icon(iconData);
                                  },
                            ),
                            iconSize: 32.0,
                            onPressed: () => controller.switchCamera(),
                            tooltip: t.common.switchCamera,
                          ),
                          IconButton(
                            color: AppColors.onPrimary,
                            icon: const Icon(CupertinoIcons.photo),
                            iconSize: 32.0,
                            tooltip: t.common.buttonSelectFromAlbum,
                            onPressed: () async {
                              if (!scannerState.isStarted) {
                                controller.start();
                              }
                              final media = await CapabilityLocator.I
                                  .get<MediaPickerCapability>()
                                  .pickSingle(context, MediaType.image);
                              if (media == null) return;
                              if (!mounted) return;
                              BarcodeCapture? res = await controller
                                  .analyzeImage(media.path);
                              if (!context.mounted) return;
                              if (res == null) {
                                AppLoading.showError(t.common.noBarcodeFound);
                              } else {
                                AppLoading.showSuccess(t.main.barcodeFound);
                                onDetect(res);
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class ScannerOverlay extends CustomPainter {
  ScannerOverlay(this.scanWindow);

  final Rect scanWindow;

  @override
  void paint(Canvas canvas, Size size) {
    final backgroundPath = Path()..addRect(Rect.largest);
    final cutoutPath = Path()..addRect(scanWindow);

    final backgroundPaint = Paint()
      // 取景框外的全屏蒙层，固定黑底半透明（相机场景，与主题无关）
      ..color = AppColors.darkBackground.withValues(alpha: 0.5)
      ..style = PaintingStyle.fill
      ..blendMode = BlendMode.dstOut;

    final backgroundWithCutout = Path.combine(
      PathOperation.difference,
      backgroundPath,
      cutoutPath,
    );
    canvas.drawPath(backgroundWithCutout, backgroundPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
