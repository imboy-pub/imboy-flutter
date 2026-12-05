import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, TargetPlatform, kIsWeb;

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:imboy/i18n/strings.g.dart';

import '../domain/generic_sso_config.dart';

/// 通用 SSO 入站登录入口按钮（与 OA 入站登录入口并列；FL02）。
///
/// 可见性 fail-closed（PREP-12 §E 入口门控复用 + G-8 维持 Android-only）：
/// `!kIsWeb && Android && GenericSsoConfig.entryEnabled`。flag 默认关
/// （BE10 后端未上线）→ 恒渲染 `SizedBox.shrink`，入口零暴露。
class GenericSsoEntryButton extends StatelessWidget {
  const GenericSsoEntryButton({super.key, this.config, this.onPressed});

  /// 测试/调用方注入；缺省 [resolveGenericSsoConfig]（dart-define 源）。
  final GenericSsoConfig? config;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final config = this.config ?? resolveGenericSsoConfig();
    final visible =
        !kIsWeb &&
        defaultTargetPlatform == TargetPlatform.android &&
        config.entryEnabled;
    if (!visible) return const SizedBox.shrink();
    return CupertinoButton(
      onPressed: onPressed ?? () => context.push('/sso/login'),
      child: Text(context.t.enterpriseOa.ssoStartInbound),
    );
  }
}
