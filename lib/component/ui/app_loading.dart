import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart' as el;

/// 应用内 Loading / Toast 统一入口。
///
/// 这是**唯一**允许 import flutter_easyloading 的业务文件——page / modules /
/// service / store 一律通过 [AppLoading] 调用，第三方依赖收敛于此一处。
/// 边界门禁据此禁止其它文件直接 import flutter_easyloading。
///
/// 未来若要替换底层实现（自研 overlay 或换库），只改本文件，调用点零改动。
///
/// ponytail: 薄 facade，零抽象接口——单一实现不套 interface（YAGNI）。
/// 上限——全静态方法 + 方法签名直接沿用 EasyLoading 的形状（status/duration
/// 语义也是它的），所以换实现时"只改本文件"要看新实现能否照单接住这套语义；
/// 另外静态方法不可注入，widget 测试里没法替换成无 UI 的假实现。
/// 升级触发——真的需要两个实现同时存在时才抽 interface：典型是测试要 fake 掉
/// loading（当前 499 处调用在测试中都会真的走 EasyLoading），或按平台分叉 UI。
class AppLoading {
  const AppLoading._();

  static Object? _progressOwner;
  static bool _ownedProgressShown = false;

  /// 保证异步上传不会覆盖或关闭后来显示的提示。
  static Object beginProgress() => _progressOwner = Object();

  static Future<void> showOwned(Object owner, {String? status}) {
    if (!identical(_progressOwner, owner)) return Future.value();
    _ownedProgressShown = true;
    return el.EasyLoading.show(status: status);
  }

  static Future<void> showOwnedProgress(
    Object owner,
    double value, {
    String? status,
  }) {
    if (!identical(_progressOwner, owner)) return Future.value();
    _ownedProgressShown = true;
    return el.EasyLoading.showProgress(value, status: status);
  }

  static Future<void> dismissOwnedProgress(
    Object owner, {
    bool animation = true,
  }) {
    if (!identical(_progressOwner, owner)) return Future.value();
    _progressOwner = null;
    final shown = _ownedProgressShown;
    _ownedProgressShown = false;
    return shown
        ? el.EasyLoading.dismiss(animation: animation)
        : Future.value();
  }

  // 使用 GlobalKey 确保 EasyLoading 宿主 Widget 在整个生命周期中（包括热重载和打开 Flutter Inspector）
  // 保持状态与 Element 实例的唯一性，从而避免 "EasyLoading supports one active Host" 重复挂载报错。
  static final GlobalKey _easyLoadingKey = GlobalKey(
    debugLabel: 'AppEasyLoadingKey',
  );

  static Widget _defaultInit(BuildContext context, Widget? child) {
    return el.FlutterEasyLoading(key: _easyLoadingKey, child: child);
  }

  /// 挂载到 MaterialApp.builder。见 run.dart。
  static TransitionBuilder init({TransitionBuilder? builder}) {
    if (builder == null) {
      return _defaultInit;
    }
    return (BuildContext context, Widget? child) {
      final host = el.FlutterEasyLoading(key: _easyLoadingKey, child: child);
      return builder(context, host);
    };
  }

  static Future<void> show({String? status}) {
    _progressOwner = null;
    _ownedProgressShown = false;
    return el.EasyLoading.show(status: status);
  }

  static Future<void> showProgress(double value, {String? status}) {
    _progressOwner = null;
    _ownedProgressShown = false;
    return el.EasyLoading.showProgress(value, status: status);
  }

  static Future<void> showSuccess(String status, {Duration? duration}) {
    _progressOwner = null;
    _ownedProgressShown = false;
    return el.EasyLoading.showSuccess(status, duration: duration);
  }

  static Future<void> showError(String status, {Duration? duration}) {
    _progressOwner = null;
    _ownedProgressShown = false;
    return el.EasyLoading.showError(status, duration: duration);
  }

  /// 显示后端返回的业务错误消息（fire-and-forget）。
  ///
  /// 供 API/Service 层在 `!resp.ok` 时调用，把后端中文错误原因直接透给用户；
  /// 页面层不要再叠「操作失败，请稍后再试」式兜底——EasyLoading 单例后弹覆盖
  /// 先弹，兜底文案会把真正的原因盖掉（B1 报告 #16「双提示覆盖」）。
  ///
  /// - 空消息直接忽略，避免弹空 toast；
  /// - fire-and-forget：单测未挂载 EasyLoading host 时底层返回 error future
  ///   （StateError: EasyLoading is not initialized），在此吞掉，避免未处理
  ///   异步异常打红测试；生产环境 host 已由 [init] 挂载，正常弹出。
  static void showBackendError(String msg) {
    if (msg.isEmpty) return;
    unawaited(showError(msg).catchError((_) {}));
  }

  static Future<void> showInfo(String status, {Duration? duration}) {
    _progressOwner = null;
    _ownedProgressShown = false;
    return el.EasyLoading.showInfo(status, duration: duration);
  }

  static Future<void> showToast(String status, {Duration? duration}) {
    _progressOwner = null;
    _ownedProgressShown = false;
    return el.EasyLoading.showToast(status, duration: duration);
  }

  static Future<void> dismiss({bool animation = true}) {
    _progressOwner = null;
    _ownedProgressShown = false;
    return el.EasyLoading.dismiss(animation: animation);
  }
}
