import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:imboy/component/ui/app_loading.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:imboy/component/helper/datetime.dart';
import 'package:imboy/component/helper/func.dart';
import 'package:imboy/component/ui/async_state_view.dart';
import 'package:imboy/component/ui/ios_settings_ui.dart';
import 'package:imboy/config/init.dart';
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/service/events/events.dart';
import 'package:imboy/store/model/user_device_model.dart';
import 'package:imboy/theme/default/app_colors.dart';
import 'package:imboy/theme/default/app_radius.dart';
import 'package:imboy/theme/default/app_spacing.dart';
import 'package:imboy/theme/default/font_types.dart';

import 'user_device_provider.dart';
import 'user_device_detail_page.dart';

/// 用户设备管理页面 - 像素级对齐 iOS 设置风
class UserDevicePage extends ConsumerStatefulWidget {
  const UserDevicePage({super.key});

  @override
  ConsumerState<UserDevicePage> createState() => _UserDevicePageState();
}

class _UserDevicePageState extends ConsumerState<UserDevicePage> {
  Object? _error;
  StreamSubscription<WebSocketStatusChangedEvent>? _wsStatusSub;
  bool _refreshOnWsConnectedPending = false;

  @override
  void initState() {
    super.initState();
    // 在线状态来自服务端 WS 在线表：重连/首次连上后静默刷新一次，
    // 避免页面打开早于握手时把当前设备一直显示为「离线」。
    _wsStatusSub = AppEventBus.on<WebSocketStatusChangedEvent>().listen((
      event,
    ) {
      if (event.status == 'connected') {
        unawaited(_refreshOnWsConnected());
      }
    });
    WidgetsBinding.instance.addPostFrameCallback((_) => _load());
  }

  @override
  void dispose() {
    _wsStatusSub?.cancel();
    super.dispose();
  }

  Future<void> _refreshOnWsConnected() async {
    if (_refreshOnWsConnectedPending) return;
    _refreshOnWsConnectedPending = true;
    try {
      // 服务端在升级后才执行 websocket_init 登记在线设备，稍等再拉取。
      await Future<void>.delayed(const Duration(milliseconds: 300));
      if (!mounted) return;
      await ref
          .read(userDeviceProvider.notifier)
          .loadDevices(page: 1, size: 1000, silent: true);
    } on Exception {
      // 后台刷新失败时保留已展示的列表，不覆盖成错误页。
    } finally {
      _refreshOnWsConnectedPending = false;
    }
  }

  Future<void> _load() async {
    setState(() => _error = null);
    final notifier = ref.read(userDeviceProvider.notifier);
    notifier.setCurrentDeviceId(deviceId);
    try {
      await notifier.loadDevices(page: 1, size: 1000);
    } on Exception catch (e) {
      if (mounted) setState(() => _error = e);
    }
  }

  @override
  Widget build(BuildContext context) {
    final deviceState = ref.watch(userDeviceProvider);
    final brightness = Theme.of(context).brightness;
    final hasLoadedDevices =
        !deviceState.isLoading &&
        _error == null &&
        deviceState.deviceList.isNotEmpty;

    return IosPageTemplate(
      title: t.account.loginDeviceManagement,
      useLargeTitle: false,
      slivers: [
        // 提示信息 Section
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.regular,
              AppSpacing.medium,
              AppSpacing.regular,
              0,
            ),
            child: _buildTipsCard(context, brightness == Brightness.dark),
          ),
        ),

        // 加载/错误/空态需要占满剩余空间；数据态改用普通 sliver，
        // 让设备列表随外层 CustomScrollView 滚动，避免设备较多时
        // CupertinoListSection 在 SliverFillRemaining 内发生 RenderFlex 溢出。
        if (hasLoadedDevices)
          SliverToBoxAdapter(
            child: ImBoySettingsSection(
              // AppBar 已经是「登录设备管理」，分组标题再写一遍就是同一句话
              // 在一屏里出现两次。改用现成的 deviceList（"设备列表"），
              // 不新增 i18n key。
              header: Text(t.account.deviceList.toUpperCase()),
              children: deviceState.deviceList.asMap().entries.map((entry) {
                return _buildDeviceItem(
                  context,
                  entry.value,
                  deviceState.currentDeviceId,
                  brightness,
                );
              }).toList(),
            ),
          )
        else
          SliverFillRemaining(
            child: AsyncStateView(
              isLoading: deviceState.isLoading,
              error: _error,
              isEmpty: deviceState.deviceList.isEmpty,
              onRetry: _load,
              emptyIcon: CupertinoIcons.device_phone_portrait,
              child: const SizedBox.shrink(),
            ),
          ),
      ],
    );
  }

  Widget _buildTipsCard(BuildContext context, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.medium),
      decoration: BoxDecoration(
        color: AppColors.getIosBlue(Theme.of(context).brightness)
            .withValues(alpha: 0.1),
        borderRadius: AppRadius.borderRadiusCell,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            CupertinoIcons.info,
            color: AppColors.getIosBlue(Theme.of(context).brightness),
            size: 18,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              t.common.loginDeviceManagementTips,
              style: context
                  .textStyle(
                    FontSizeType.footnote,
                    color: isDark
                        ? AppColors.darkTextSecondary
                        : AppColors.lightTextSecondary,
                  )
                  .copyWith(height: 1.4),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDeviceItem(
    BuildContext context,
    UserDeviceModel model,
    String currentDid,
    Brightness brightness,
  ) {
    final isCurrentDevice = currentDid == model.deviceId;

    final itemTile = ImBoySettingsTile(
      onTap: () => Navigator.push(
        context,
        CupertinoPageRoute<void>(
          builder: (context) => UserDeviceDetailPage(model: model),
        ),
      ),
      leading: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: isCurrentDevice
              ? AppColors.getIosBlue(brightness)
              : AppColors.iosGray,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(
          _getDeviceIcon(model.deviceType),
          size: 20,
          color: AppColors.onPrimary,
        ),
      ),
      title: Row(
        children: [
          Expanded(
            child: Text(
              model.displayName,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (isCurrentDevice) ...[
            AppSpacing.horizontalSmall,
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: AppColors.getIosBlue(brightness).withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                t.account.currentDevice,
                style: context.textStyle(
                  FontSizeType.tiny,
                  fontWeight: FontWeight.w600,
                  color: AppColors.getIosBlue(brightness),
                ),
              ),
            ),
          ],
        ],
      ),
      subtitle: Wrap(
        spacing: AppSpacing.small,
        runSpacing: AppSpacing.tiny,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 6,
                height: 6,
                decoration: BoxDecoration(
                  color: model.online ? AppColors.iosGreen : AppColors.iosGray,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  model.online ? t.chat.online : t.chat.offline,
                  style: context.textStyle(
                    FontSizeType.small,
                    color: AppColors.iosGray,
                  ),
                ),
              ),
            ],
          ),
          if (model.lastActiveAt > 0)
            Text(
              DateTimeHelper.lastTimeFmt(model.lastActiveAt),
              style: context.textStyle(
                FontSizeType.small,
                color: AppColors.iosGray,
              ),
            ),
        ],
      ),
    );

    if (isCurrentDevice) return itemTile;

    return Slidable(
      key: ValueKey(model.deviceId),
      endActionPane: ActionPane(
        extentRatio: 0.5,
        motion: const ScrollMotion(),
        children: [
          SlidableAction(
            onPressed: model.online
                ? (_) => _showForceOfflineDialog(context, model)
                : null,
            backgroundColor: AppColors.iosOrange,
            foregroundColor: AppColors.onPrimary,
            icon: CupertinoIcons.power,
            label: t.common.forceOffline,
          ),
          SlidableAction(
            onPressed: (_) => _showDeleteDialog(context, model),
            backgroundColor: AppColors.getIosRed(brightness),
            foregroundColor: AppColors.onPrimary,
            icon: CupertinoIcons.delete,
            label: t.common.buttonDelete,
          ),
        ],
      ),
      child: itemTile,
    );
  }

  IconData _getDeviceIcon(String deviceType) {
    switch (deviceType.toLowerCase()) {
      case 'ios':
      case 'iphone':
        return CupertinoIcons.phone;
      case 'android':
        return CupertinoIcons.phone;
      case 'macos':
        return CupertinoIcons.device_laptop;
      case 'windows':
        return CupertinoIcons.device_laptop;
      case 'web':
        return CupertinoIcons.globe;
      case 'desktop':
        return CupertinoIcons.desktopcomputer;
      default:
        return CupertinoIcons.rectangle_on_rectangle;
    }
  }

  void _showDeleteDialog(BuildContext context, UserDeviceModel model) {
    showCupertinoDialog<void>(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: Text(t.common.buttonDelete),
        content: Text(t.common.deleteThisDeviceTips),
        actions: [
          CupertinoDialogAction(
            onPressed: () => Navigator.pop(context),
            child: Text(t.common.buttonCancel),
          ),
          CupertinoDialogAction(
            isDestructiveAction: true,
            onPressed: () async {
              Navigator.pop(context);
              await _deleteDevice(model);
            },
            child: Text(t.common.buttonDelete),
          ),
        ],
      ),
    );
  }

  Future<void> _deleteDevice(UserDeviceModel model) async {
    AppLoading.show(status: t.common.loading);
    try {
      if (await ref
          .read(userDeviceProvider.notifier)
          .deleteDevice(model.deviceId)) {
        AppLoading.showSuccess(t.common.tipSuccess);
      }
      // 失败提示已由 API 层透传服务端 msg（离线场景由 provider 提示），无需兜底文案
    } catch (e) {
      iPrint('[UserDevice] 删除设备失败: $e');
      AppLoading.dismiss();
      AppLoading.showError(t.common.tipFailed);
    }
  }

  void _showForceOfflineDialog(BuildContext context, UserDeviceModel model) {
    showCupertinoDialog<void>(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: Text(t.common.forceDeviceOffline),
        content: Text(t.common.forceDeviceOfflineConfirm),
        actions: [
          CupertinoDialogAction(
            onPressed: () => Navigator.pop(context),
            child: Text(t.common.buttonCancel),
          ),
          CupertinoDialogAction(
            isDestructiveAction: true,
            onPressed: () async {
              Navigator.pop(context);
              await _forceOffline(model);
            },
            child: Text(t.common.confirmForceOffline),
          ),
        ],
      ),
    );
  }

  Future<void> _forceOffline(UserDeviceModel model) async {
    AppLoading.show(status: t.common.loading);
    try {
      if (await ref
          .read(userDeviceProvider.notifier)
          .forceOffline(model.deviceId)) {
        AppLoading.showSuccess(t.common.forceOfflineCommandSent);
      }
      // 失败提示已由 API 层透传服务端 msg（离线场景由 provider 提示），无需兜底文案
    } catch (e) {
      iPrint('[UserDevice] 强制下线失败: $e');
      AppLoading.dismiss();
      AppLoading.showError(t.common.tipFailed);
    }
  }
}
