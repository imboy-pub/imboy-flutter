import 'package:material_ui/material_ui.dart';
import 'package:imboy/component/ui/legacy_material_bridge.dart';
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/theme/default/app_colors.dart';
import 'package:imboy/theme/default/app_radius.dart';
import 'package:imboy/theme/default/app_spacing.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';
// intl_phone_number_input 仍按 Flutter 3.50 之前的口径基于 legacy
// `package:flutter/material.dart`，其 `inputDecoration` 形参是 legacy
// `InputDecoration`，与 material_ui 的同名类型不互通，故此处做一次显式映射。
// ignore: deprecated_member_use
import 'package:flutter/material.dart' as legacy_material;

/// 移动端电话号码输入组件（完整功能）
class MobilePhoneInputWidget extends StatelessWidget {
  final String initialValue;

  /// `fullNumber`：国家码+号码整串；`localNumber`：剥掉 dialCode 的本地号码。
  /// 剥离用 startsWith+substring 精确匹配，不用正则（`^\+\d+` 会贪婪
  /// 吞掉整串连续数字，历史 P0：手机注册/登录/找回密码表单永久禁用）。
  final void Function(String fullNumber, String localNumber) onInputChanged;
  final String? hintText;
  final InputDecoration? decoration;

  const MobilePhoneInputWidget({
    super.key,
    required this.initialValue,
    required this.onInputChanged,
    this.hintText,
    this.decoration,
  });

  @override
  Widget build(BuildContext context) {
    // 插件来自 pub.dev（legacy `package:flutter/material.dart` 版本），内部
    // `TextField`/`AlertDialog` 要求 legacy `Material` 与 legacy
    // `MaterialLocalizations` 祖先；而应用树（含测试壳）是 material_ui 的。
    // 这层桥必须挂在本组件上而不是只挂在 `run.dart`：否则任何未经过
    // `MaterialApp.builder` 的宿主（单页测试、独立弹层）都会立刻崩在
    // 「No Material widget found within the closest LookupBoundary」。
    return LegacyMaterialBridge(
      child: InternationalPhoneNumberInput(
        onInputChanged: (PhoneNumber number) {
          final String full = number.phoneNumber ?? '';
          final String dial = number.dialCode ?? '';
          final String local = dial.isNotEmpty && full.startsWith(dial)
              ? full.substring(dial.length)
              : full;
          onInputChanged(full, local);
        },
        selectorConfig: const SelectorConfig(
          selectorType: PhoneInputSelectorType.DIALOG,
          trailingSpace: false,
        ),
        ignoreBlank: false,
        autoValidateMode: AutovalidateMode.disabled,
        selectorTextStyle: TextStyle(
          color: AppColors.getTextColor(Theme.of(context).brightness),
        ),
        initialValue: initialValue.isNotEmpty
            ? PhoneNumber(isoCode: 'CN', phoneNumber: initialValue)
            : PhoneNumber(isoCode: 'CN'),
        inputDecoration: _toLegacyDecoration(
          decoration ??
              InputDecoration(
                hintText: hintText ?? t.common.phoneInputHint,
                border: OutlineInputBorder(
                  borderRadius: AppRadius.borderRadiusSmall,
                  borderSide: BorderSide(color: AppColors.iosSeparator),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.regular,
                  vertical: AppSpacing.regular,
                ),
              ),
        ),
      ),
    );
  }
}

/// 应用侧（material_ui）`InputDecoration` → 插件所需 legacy `InputDecoration`。
///
/// 只映射本项目实际使用的字段；新增字段必须同步补齐，否则该字段会静默回落到
/// 插件默认样式（不会报错）。`BorderSide` / `BorderRadius` / `TextStyle` /
/// `EdgeInsets` 属于 flutter/painting 共享类型，可直接透传。
legacy_material.InputDecoration _toLegacyDecoration(InputDecoration d) {
  legacy_material.InputBorder? mapBorder(InputBorder? b) {
    if (b == null) return null;
    if (b is OutlineInputBorder) {
      return legacy_material.OutlineInputBorder(
        borderRadius: b.borderRadius,
        borderSide: b.borderSide,
        gapPadding: b.gapPadding,
      );
    }
    if (b is UnderlineInputBorder) {
      return legacy_material.UnderlineInputBorder(
        borderRadius: b.borderRadius,
        borderSide: b.borderSide,
      );
    }
    return legacy_material.InputBorder.none;
  }

  return legacy_material.InputDecoration(
    hintText: d.hintText,
    labelText: d.labelText,
    errorText: d.errorText,
    hintStyle: d.hintStyle,
    errorStyle: d.errorStyle,
    isDense: d.isDense,
    contentPadding: d.contentPadding,
    filled: d.filled,
    fillColor: d.fillColor,
    prefixIcon: d.prefixIcon,
    suffixIcon: d.suffixIcon,
    border: mapBorder(d.border),
    enabledBorder: mapBorder(d.enabledBorder),
    focusedBorder: mapBorder(d.focusedBorder),
    errorBorder: mapBorder(d.errorBorder),
    focusedErrorBorder: mapBorder(d.focusedErrorBorder),
  );
}
