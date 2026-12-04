import 'package:imboy/service/explicit_web_logout.dart';
import 'package:imboy/modules/organization/presentation/account_deletion_check_page.dart';
import 'package:imboy/app_core/feature_flags/feature_revision_provider.dart';

import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:imboy/component/ui/app_loading.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:imboy/app_core/feature_flags/app_feature_registry.dart';
import 'package:imboy/app_core/feature_flags/feature_keys.dart';
import 'package:imboy/component/helper/func.dart';
import 'package:imboy/component/ui/ios_settings_ui.dart';
import 'package:imboy/component/ui/detail_settings_tile.dart';
import 'package:imboy/component/ui/resource_page_layout.dart';
import 'package:imboy/theme/default/app_sizes.dart';
import 'package:imboy/config/init.dart';
import 'package:imboy/config/routes.dart';
import 'package:imboy/modules/organization/presentation/organization_routes.dart';
import 'package:imboy/page/single/markdown_page.dart';
import 'package:imboy/page/settings/native_personal_history_page.dart';
import 'package:imboy/service/account_local_task_registry.dart';
import 'package:imboy/service/auth_session_scope.dart';
import 'package:imboy/service/native_personal_history_sync.dart';
import 'package:imboy/service/sqflite_init.dart' show isEncryptionSupported;
import 'package:imboy/service/app_upgrade_service.dart';
import 'package:imboy/modules/security_privacy/public.dart';
import 'package:imboy/store/api/user_api.dart';
import 'package:imboy/store/model/user_model.dart';
import 'package:imboy/store/repository/user_repo_local.dart';
import 'package:imboy/store/repository/user_repo_provider.dart';
import 'package:imboy/service/storage.dart';
import 'package:imboy/service/optional_sdk_consent.dart';
import 'package:imboy/service/push_notification_service.dart';
import 'package:imboy/component/location/amap_helper.dart';
import 'package:imboy/theme/default/app_colors.dart';
import 'package:imboy/theme/default/app_spacing.dart';
import 'package:imboy/theme/default/font_types.dart';
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/config/router/routes/talk_record_routes.dart';
import 'package:imboy/theme/providers/theme_provider.dart';

/// 允许搜索状态的 Provider - 使用 Provider 从存储中读取值
final allowSearchProvider = Provider<bool>((ref) {
  final user = ref.watch(currentUserProvider);
  final setting = user?.setting;
  if (setting?.containsKey('allow_search') ?? false) {
    return UserSettingModel.fromJson(setting!).allowSearch;
  }
  final settingData = StorageService.to.getString('setting');
  if (settingData.isNotEmpty) {
    try {
      final settingMap = jsonDecode(settingData) as Map<String, dynamic>;
      // 兼容两种历史编码：bool 与后端权威 int(1=开 2=关)
      final v = settingMap['allow_search'];
      if (v is bool) return v;
      if (v is int) return v == 1;
      return true;
    } on Exception {
      return true;
    }
  }
  return true;
});

/// 设置页面 - 像素级对齐 iOS 设置风 (Inset Grouped)
class SettingPage extends ConsumerStatefulWidget {
  const SettingPage({
    super.key,
    this.webMode = kIsWeb,
    this.readWebDeviceId,
    this.revokeWebDevice,
    this.quitLocal,
    this.isLoggedOutAfter,
  });

  /// 平台能力边界；不是用户配置。Web 仅开放本期可用设置。
  final bool webMode;
  final Future<String> Function()? readWebDeviceId;
  final Future<bool> Function(String did, void Function() guard)?
  revokeWebDevice;
  final Future<bool> Function(int? expectedGeneration)? quitLocal;
  final bool Function(int originalGeneration)? isLoggedOutAfter;

  @override
  ConsumerState<SettingPage> createState() => _SettingPageState();
}

class _SettingPageState extends ConsumerState<SettingPage> {
  static const _environments = {
    'local': 'Local',
    'dev': 'Development',
    'pro': 'Production',
  };

  // 防抖状态
  bool _isUpdatingAllowSearch = false;
  bool _isRefreshingKeys = false;
  bool _isLoggingOut = false;
  bool _isSwitchingEnvironment = false;
  bool _isUpdatingSdkConsent = false;
  final _sdkWithdrawalRetries = <OptionalSdkPurpose>{};

  Future<void> _updateSdkConsent(
    OptionalSdkPurpose purpose,
    bool granted,
  ) async {
    setState(() => _isUpdatingSdkConsent = true);
    try {
      if (purpose == OptionalSdkPurpose.push) {
        await PushNotificationService.instance.updateConsent(granted);
      } else {
        try {
          await OptionalSdkConsent.instance.setGranted(purpose, granted);
        } finally {
          if (!granted) AMapHelper.stopForConsent();
        }
      }
      _sdkWithdrawalRetries.remove(purpose);
    } on Object {
      if (!granted) _sdkWithdrawalRetries.add(purpose);
      if (mounted) AppLoading.showInfo(t.common.operationFailedAgainLater);
    } finally {
      if (mounted) setState(() => _isUpdatingSdkConsent = false);
    }
  }

  Widget _sdkConsentTile(
    OptionalSdkPurpose purpose,
    Brightness brightness, {
    required String title,
    required String disclosure,
  }) {
    final retry = _sdkWithdrawalRetries.contains(purpose);
    return DetailSettingsTile(
      title: Text(title),
      subtitle: Text(disclosure),
      value: retry ? t.common.retry : null,
      onTap: retry && !_isUpdatingSdkConsent
          ? () => _updateSdkConsent(purpose, false)
          : null,
      trailing: CupertinoSwitch(
        value: OptionalSdkConsent.instance.grant(purpose) != null,
        activeTrackColor: AppColors.getIosBlue(brightness),
        onChanged: _isUpdatingSdkConsent || retry
            ? null
            : (value) => _updateSdkConsent(purpose, value),
      ),
    );
  }

  /// 获取主题类型提示文字
  String themeTypeTips(WidgetRef ref) {
    final themeState = ref.watch(themeProvider);
    final themeMode = ref.watch(themeModeProvider);

    if (themeMode == ThemeMode.system) {
      return t.main.followSystem;
    }
    if (themeState.isDarkMode) {
      return t.common.enabled;
    }
    return t.common.disabled;
  }

  bool get _canRestartForEnvironment =>
      !kIsWeb && (Platform.isAndroid || Platform.isIOS);

  Future<void> switchEnvironment(String env) async {
    if (!_canRestartForEnvironment ||
        widget.webMode ||
        _isSwitchingEnvironment ||
        currentEnv == env) {
      return;
    }
    final userRepo = ref.read(userRepoProvider);
    _isSwitchingEnvironment = true;
    try {
      final changed = await userRepo.switchNativeEnvironment(env);
      if (changed && (Platform.isAndroid || mounted)) {
        _restartApp();
      } else if (!changed && mounted) {
        AppLoading.showToast(t.common.logoutFailed);
      }
    } on Object {
      if (mounted) AppLoading.showToast(t.common.logoutFailed);
    } finally {
      _isSwitchingEnvironment = false;
    }
  }

  /// 重启应用
  void _restartApp() {
    if (Platform.isAndroid) {
      SystemNavigator.pop();
    } else if (Platform.isIOS) {
      showCupertinoDialog<void>(
        context: context,
        builder: (BuildContext context) {
          return CupertinoAlertDialog(
            title: Text(t.error.restartRequired),
            content: Text(t.contact.applyChanges),
            actions: <Widget>[
              CupertinoDialogAction(
                isDefaultAction: true,
                onPressed: () => exit(0),
                child: Text(t.common.buttonConfirm),
              ),
            ],
          );
        },
      );
    }
  }

  String _normalizeEnvValue(String env) {
    if (env.isEmpty) return 'dev';
    if (env == 'local_home' || env == 'local_office') return 'local';
    return env;
  }

  void _openNativePersonalHistory() {
    final session = authSessionReader.current;
    if (!authSessionReader.isCurrent(session) ||
        authSessionReader.transitionFailed) {
      return;
    }
    final owner = AccountLocalTaskOwner.capture(uid: session.uid);
    bool current() =>
        authSessionReader.isCurrent(session) &&
        !authSessionReader.transitionFailed &&
        AccountLocalTaskOwner.capture(uid: session.uid) == owner;
    Navigator.of(context).push(
      CupertinoPageRoute<void>(
        builder: (_) => NativePersonalHistoryPage(
          authentication: authSessionReader,
          isCurrent: current,
          restore: (passphrase, page, enable, viewIsCurrent) =>
              restoreNativePersonalHistory(
                session: session,
                owner: owner,
                passphrase: passphrase,
                page: page,
                enable: enable,
                viewIsCurrent: viewIsCurrent,
              ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(featureRevisionProvider);
    final allowSearch = ref.watch(allowSearchProvider);
    final user = ref.watch(currentUserProvider);
    final hasAllowSearch = user?.setting?.containsKey('allow_search') ?? false;
    final userRepo = ref.watch(userRepoProvider);
    final themeState = ref.watch(themeProvider);
    final brightness = Theme.of(context).brightness;
    final chinese = Localizations.localeOf(context).languageCode == 'zh';

    return IosPageTemplate(
      title: t.main.setting,
      useLargeTitle: false,
      contentMaxWidth: ResourcePageLayout.maxWidth,
      slivers: [
        // 常规设置 Section
        SliverToBoxAdapter(
          child: ImBoySettingsSection(
            header: Text(t.common.sectionGeneral.toUpperCase()),
            children: [
              if (!widget.webMode)
                DetailSettingsTile(
                  title: Text(t.account.accountSecurity),
                  leading: _buildIcon(CupertinoIcons.lock_shield),
                  onTap: () => context.push('/account_security'),
                ),
              if (!kIsWeb && isEncryptionSupported && user != null)
                DetailSettingsTile(
                  key: const ValueKey('native-personal-history-entry'),
                  title: Text(chinese ? '个人云端历史' : 'Personal cloud history'),
                  leading: _buildIcon(CupertinoIcons.cloud_download),
                  onTap: _openNativePersonalHistory,
                ),
              DetailSettingsTile(
                title: Text(t.talkRecord.aiServicesTitle),
                leading: _buildIcon(CupertinoIcons.sparkles),
                onTap: () => context.push(kTalkRecordAiServicesPath),
              ),
              DetailSettingsTile(
                title: Text(t.common.languageSetting),
                leading: _buildIcon(CupertinoIcons.globe),
                onTap: () => context.push('/language'),
              ),
              DetailSettingsTile(
                title: Text(t.main.darkModel),
                leading: _buildIcon(CupertinoIcons.moon),
                value: themeTypeTips(ref),
                onTap: () => context.push('/dark_model'),
              ),
              DetailSettingsTile(
                title: Text(t.common.fontSettings),
                leading: _buildIcon(CupertinoIcons.textformat),
                value: themeState.fontSizeOption.localizedName,
                onTap: () => context.push('/font_size'),
              ),
              DetailSettingsTile(
                title: Text(t.organization.experienceUi.switchSpace),
                leading: _buildIcon(CupertinoIcons.rectangle_3_offgrid),
                onTap: () => context.push(kOrganizationPickerPath),
              ),
            ],
          ),
        ),

        // 隐私与安全 Section
        SliverToBoxAdapter(
          child: ImBoySettingsSection(
            header: Text(t.common.sectionPrivacySecurity.toUpperCase()),
            children: [
              if (!widget.webMode &&
                  !kIsWeb &&
                  (Platform.isAndroid || Platform.isIOS) &&
                  userRepo.isLoggedIn) ...[
                _sdkConsentTile(
                  OptionalSdkPurpose.push,
                  brightness,
                  title: chinese ? '远程消息通知' : 'Remote notifications',
                  disclosure: chinese
                      ? '允许 Firebase 或极光处理推送设备标识，以便在应用未打开时接收通知。'
                      : 'Allow Firebase or JPush to process push device identifiers for notifications when the app is closed.',
                ),
                _sdkConsentTile(
                  OptionalSdkPurpose.maps,
                  brightness,
                  title: chinese ? '高德地图与地点搜索' : 'AMap and place search',
                  disclosure: chinese ? '使用地图或查找地点时，允许高德处理位置和搜索词。' : 'Allow AMap to process locations and search terms when you use its map or place search.',
                ),
              ],
              DetailSettingsTile(
                title: Text(t.common.allowSearchMe),
                subtitle: Text(
                  widget.webMode
                      ? t.common.webReadOnlySettingsHint
                      : t.discovery.otherUsersCanFindMe,
                ),
                leading: _buildIcon(CupertinoIcons.search),
                value: widget.webMode
                    ? (hasAllowSearch
                          ? (allowSearch ? t.common.enabled : t.common.disabled)
                          : t.common.unknown)
                    : null,
                trailing: widget.webMode
                    ? null
                    : CupertinoSwitch(
                        value: allowSearch,
                        activeTrackColor: AppColors.getIosBlue(brightness),
                        onChanged: _isUpdatingAllowSearch
                            ? null
                            : (v) => _handleAllowSearchChange(v, userRepo),
                      ),
              ),
              // E2EE 入口按总开关显示：服务端在 storage_mode=disabled 硬闸下会把
              // features.e2ee 强制置 false（imboy_policy:apply_hard_off_feature_overrides/2），
              // 此时这三个入口点进去只会空转/报错，故整组隐藏。
              if (AppFeatureRegistry.isEnabled(FeatureKeys.e2ee)) ...[
                DetailSettingsTile(
                  title: Text(t.account.refreshDeviceKey),
                  subtitle: Text(t.account.refreshDeviceKeyHint),
                  leading: _buildIcon(CupertinoIcons.refresh),
                  onTap: _isRefreshingKeys ? null : _handleRefreshDeviceKey,
                ),
                DetailSettingsTile(
                  title: Text(t.group.e2eeKeyManagement),
                  subtitle: Text(t.group.e2eeKeyManagementSubtitle),
                  leading: _buildIcon(CupertinoIcons.lock),
                  onTap: () => Navigator.push(
                    context,
                    CupertinoPageRoute<void>(
                      builder: (_) => const E2EEKeyRecoveryPage(),
                    ),
                  ),
                ),
                // 合规审计密钥信息（compliance_e2ee 模式锚定核验，审计 P1-1）
                DetailSettingsTile(
                  title: Text(t.main.complianceKeyInfoTitle),
                  subtitle: Text(t.main.complianceKeyInfoHint),
                  leading: _buildIcon(CupertinoIcons.shield),
                  onTap: () => Navigator.push(
                    context,
                    CupertinoPageRoute<void>(
                      builder: (_) => const ComplianceKeyPage(),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),

        // 帮助与关于 Section
        SliverToBoxAdapter(
          child: ImBoySettingsSection(
            header: Text(t.common.sectionHelpAbout.toUpperCase()),
            children: [
              DetailSettingsTile(
                title: Text(t.common.updateLog),
                leading: _buildIcon(CupertinoIcons.arrow_2_circlepath),
                onTap: () => _openMarkdown(
                  t.common.updateLog,
                  "asset://docs/changelog.md",
                ),
              ),
              DetailSettingsTile(
                title: Text(t.common.helpDocument),
                leading: _buildIcon(CupertinoIcons.question_circle),
                onTap: () =>
                    _openMarkdown(t.common.helpDocument, "asset://docs/FAQ.md"),
              ),
              DetailSettingsTile(
                title: Text(t.main.privacyPolicy),
                leading: _buildIcon(CupertinoIcons.exclamationmark_shield),
                onTap: () => _openMarkdown(
                  t.main.privacyPolicy,
                  "asset://docs/privacy-policy.md",
                ),
              ),
              // TermsOfServicePage 内容是完整的（6 章正式条款），路由也注册了，
              // 但全项目零跳转点 —— 用户根本看不到服务条款，只能看到隐私政策。
              // 对要对外销售的产品这是合规缺口（QA#58）。
              DetailSettingsTile(
                title: Text(t.main.termsOfService),
                leading: _buildIcon(CupertinoIcons.doc_text),
                onTap: () => context.push('/terms_of_service'),
              ),
              DetailSettingsTile(
                title: Text(t.common.aboutApp),
                leading: _buildIcon(CupertinoIcons.info),
                value: '${t.common.version} $appVsn',
                trailing: _buildAboutTrailing(),
                onTap: _showAboutDialog,
              ),
            ],
          ),
        ),

        // 开发环境 Section
        if (!widget.webMode && _canRestartForEnvironment && currentEnv != 'pro')
          SliverToBoxAdapter(
            child: ImBoySettingsSection(
              header: Text(t.common.developer),
              children: [_buildEnvironmentSetting()],
            ),
          ),

        // 退出登录 Section
        SliverToBoxAdapter(
          child: ImBoySettingsSection(
            children: [
              if (!widget.webMode && isEncryptionSupported)
                DetailSettingsTile(
                  title: Center(child: Text(t.account.switchAccount)),
                  trailing: const SizedBox.shrink(),
                  onTap: _handleAccountSwitch,
                ),
              DetailSettingsTile(
                title: Center(child: Text(t.account.logOut)),
                destructive: true,
                trailing: const SizedBox.shrink(),
                onTap: _handleLogout,
              ),
            ],
          ),
        ),

        // 注销账号由 App 的完整账号管理流程承接。
        if (!widget.webMode)
          SliverToBoxAdapter(
            child: ImBoySettingsSection(
              children: [
                DetailSettingsTile(
                  title: Text(t.organization.experienceUi.accountCheck),
                  leading: const Icon(CupertinoIcons.checkmark_shield),
                  onTap: () => Navigator.of(context).push(
                    CupertinoPageRoute<void>(
                      builder: (_) => const AccountDeletionCheckPage(),
                    ),
                  ),
                ),
                DetailSettingsTile(
                  title: Center(child: Text(t.account.logoutAccount)),
                  destructive: true,
                  trailing: const SizedBox.shrink(),
                  onTap: () => context.push('/logout_account'),
                ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildIcon(IconData icon) => SizedBox.square(
    dimension: AppSizes.iconSizeLarge,
    child: Icon(
      icon,
      size: AppSizes.iconSizeMedium,
      color: AppColors.getTextColor(
        Theme.of(context).brightness,
        isSecondary: true,
      ),
    ),
  );

  Widget _buildAboutTrailing() {
    if (widget.webMode) return const CupertinoListTileChevron();
    final hasUpdate = AppUpgradeService.to.hasUpdate;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (hasUpdate) ...[
          Container(
            width: AppSpacing.small,
            height: AppSpacing.small,
            decoration: const BoxDecoration(
              color: AppColors.iosRed,
              shape: BoxShape.circle,
            ),
          ),
          AppSpacing.horizontalSmall,
        ],
        const CupertinoListTileChevron(),
      ],
    );
  }

  Widget _buildEnvironmentSetting() => LayoutBuilder(
    builder: (context, constraints) {
      final dropdownStyle = context.textStyle(
        FontSizeType.normal,
        color: AppColors.iosRed,
        fontWeight: FontWeight.w600,
      );
      double textWidth(String text, TextStyle style) {
        final painter = TextPainter(
          text: TextSpan(text: text, style: style),
          textDirection: Directionality.of(context),
          textScaler: MediaQuery.textScalerOf(context),
          locale: Localizations.maybeLocaleOf(context),
        )..layout();
        final width = painter.width;
        painter.dispose();
        return width;
      }

      final dropdownWidth =
          _environments.values
              .map((label) => textWidth(label, dropdownStyle))
              .reduce(math.max) +
          AppSizes.iconSizeMedium +
          AppSpacing.small;
      const reserved =
          AppSpacing.regular * 2 +
          AppSizes.iconSizeLarge +
          AppSpacing.medium +
          AppSpacing.small;
      final availableWidth = math.max(0.0, constraints.maxWidth - reserved);
      final titleWidth = textWidth(
        t.common.switchEnvironment,
        context.textStyle(FontSizeType.body),
      );
      final stacked = titleWidth + dropdownWidth > availableWidth;
      final dropdown = SizedBox(
        width: math.min(dropdownWidth, availableWidth),
        child: _buildEnvDropdown(dropdownStyle),
      );
      return DetailSettingsTile(
        title: Text(t.common.switchEnvironment),
        leading: _buildIcon(CupertinoIcons.hammer),
        subtitle: stacked ? dropdown : null,
        trailing: stacked ? const SizedBox.shrink() : dropdown,
      );
    },
  );

  Widget _buildEnvDropdown(TextStyle style) {
    return DropdownButtonHideUnderline(
      child: DropdownButton<String>(
        isExpanded: true,
        value: _normalizeEnvValue(currentEnv),
        isDense: true,
        itemHeight: null,
        style: style,
        items: [
          for (final entry in _environments.entries)
            DropdownMenuItem(value: entry.key, child: Text(entry.value)),
        ],
        selectedItemBuilder: (_) => [
          for (final label in _environments.values)
            Text(label, maxLines: 1, overflow: TextOverflow.ellipsis),
        ],
        onChanged: (value) {
          if (strNoEmpty(value)) {
            switchEnvironment(value!);
          }
        },
      ),
    );
  }

  void _openMarkdown(String title, String url) {
    Navigator.push(
      context,
      CupertinoPageRoute<void>(
        builder: (_) => MarkdownPage(title: title, url: url),
      ),
    );
  }

  Future<void> _handleAllowSearchChange(bool v, UserRepoLocal userRepo) async {
    setState(() => _isUpdatingAllowSearch = true);
    try {
      final userApi = ref.read(userApiProvider);
      bool res = await userApi.allowSearch(v ? 1 : 2);
      if (res) {
        final currentSetting = userRepo.setting;
        final newSetting = UserSettingModel(
          allowSearch: v,
          peopleNearbyVisible: currentSetting.peopleNearbyVisible,
          chatState: currentSetting.chatState,
          fontSize: currentSetting.fontSize,
          enableVisibilityRead: currentSetting.enableVisibilityRead,
          visibilityReadFraction: currentSetting.visibilityReadFraction,
          visibilityReadDelayMs: currentSetting.visibilityReadDelayMs,
          showOnlineStatus: currentSetting.showOnlineStatus,
          allowAddByPhone: currentSetting.allowAddByPhone,
          allowAddByQR: currentSetting.allowAddByQR,
        );
        await userRepo.changeSetting(newSetting);
        ref.invalidate(userRepoProvider);
      }
      // 失败分支不再叠兜底文案：后端中文原因已由 UserApi.allowSearch 透出
    } finally {
      if (mounted) setState(() => _isUpdatingAllowSearch = false);
    }
  }

  Future<void> _handleRefreshDeviceKey() async {
    setState(() => _isRefreshingKeys = true);
    try {
      AppLoading.showToast(t.account.refreshingDeviceKey);
      E2EEService.clearCache();
      await Future<void>.delayed(const Duration(milliseconds: 500));
      final currentUid = UserRepoLocal.to.currentUid;
      if (currentUid.isNotEmpty) {
        await E2EEService.getUserDevicePublicKeys(currentUid);
      }
      AppLoading.showSuccess(t.account.deviceKeyRefreshed);
    } catch (e) {
      iPrint('[Setting] 刷新设备密钥失败: $e');
      AppLoading.showError(t.common.tipFailed);
    } finally {
      if (mounted) setState(() => _isRefreshingKeys = false);
    }
  }

  Future<void> _handleLogout() async {
    if (!widget.webMode) return _handleNativeLogout();
    if (_isLoggingOut) return;
    _isLoggingOut = true;
    final router = GoRouter.of(context);
    final action = ExplicitWebLogoutAction(
      readWebDeviceId: widget.readWebDeviceId,
      revokeWebDevice: widget.revokeWebDevice,
      quitLocal: widget.quitLocal,
      isLoggedOutAfter: widget.isLoggedOutAfter,
    );
    try {
      if (await action.run(
        isMounted: () => mounted,
        confirm: _confirmLogout,
        onFailure: () => AppLoading.showToast(t.common.logoutFailed),
      )) {
        router.go(AppRoutes.signIn);
      }
    } finally {
      _isLoggingOut = false;
    }
  }

  Future<bool?> _confirmLogout() =>
      confirmExplicitWebLogout(context, followAppFont: widget.webMode);

  Future<void> _handleAccountSwitch() async {
    if (_isLoggingOut) return;
    _isLoggingOut = true;
    try {
      final switched = await UserRepoLocal.to.switchAccount();
      if (!mounted) return;
      if (switched) {
        context.go(AppRoutes.signIn);
      } else {
        AppLoading.showToast(t.common.logoutFailed);
      }
    } on Object {
      if (mounted) AppLoading.showToast(t.common.logoutFailed);
    } finally {
      _isLoggingOut = false;
    }
  }

  Future<void> _handleNativeLogout() async {
    final confirmed = await _confirmLogout();
    if (confirmed == true && mounted) {
      final ok =
          await (widget.quitLocal?.call(null) ?? UserRepoLocal.to.quitLogin());
      if (!mounted) return;
      if (ok) {
        context.go('/welcome');
      } else {
        AppLoading.showToast(t.common.logoutFailed);
      }
    }
  }

  void _showAboutDialog() {
    final rightDMActions = <Widget>[
      if (!widget.webMode)
        // 这里在 AppBar 的 actions 里，可用高度只有 ~36pt，
        // 而 RoundedElevatedButton 的 minimumSize 是 48pt，
        // 字号调大后「检查更新」四个字上下被裁掉（QA#46）。
        // 换成导航栏惯例的文字按钮：高度随内容、不会被裁，
        // 颜色按 DESIGN.md 用 iOS 蓝，触达区保持 44pt。
        Padding(
          padding: const EdgeInsets.only(right: 4),
          child: CupertinoButton(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            minimumSize: const Size(44, 44),
            child: Text(
              t.common.checkForUpdates,
              style: context.textStyle(
                FontSizeType.body,
                color: AppColors.getIosBlue(Theme.of(context).brightness),
                fontWeight: FontWeight.w600,
              ),
            ),
            onPressed: () async {
              AppLoading.show();
              try {
                final info = await AppUpgradeService.to.manualCheck();
                if (info == null || !info.hasUpdate) {
                  AppLoading.showInfo(t.common.nowNewVersion);
                }
              } catch (e) {
                iPrint('[Setting] 检查更新失败: $e');
                AppLoading.showError(t.common.errorNetwork);
              } finally {
                AppLoading.dismiss();
              }
            },
          ),
        ),
    ];

    Navigator.push(
      context,
      CupertinoPageRoute<void>(
        builder: (_) => MarkdownPage(
          title: "${t.common.about} $appName",
          rightDMActions: rightDMActions,
          // 曾经直接拉仓库 README，用户点开「关于」看到的是
          // flutter doctor / pub get / APP_ENV=local_home。
          // 改为本地面向用户的 about.md，顺带不再依赖 gitee 匿名 raw。
          url: "asset://docs/about.md",
        ),
      ),
    );
  }
}
