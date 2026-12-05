/// ADR-000-17 Web 回跳合同（FL08-c1 / F1-W18）：path URL 策略的平台隔离门面。
///
/// `flutter_web_plugins` 顶层库无条件经 `dart:ui_web` 编译，VM/原生
/// （Android/iOS/macOS 及 flutter test VM 批）不可用——直连 import 会把
/// dart:ui_web 拖进非 Web 编译图（PR #127 实证：Build APK/iOS kernel_snapshot、
/// app_launcher_test / rtc_strict_gate_test 等经 main.dart 连锁编译炸）。
/// 本门面与 web_writer_gate.dart 同款条件导出：仅 Web 命中真实现，
/// 其余平台落 stub（字节不动，no-op）。
library;

export 'web_url_strategy_stub.dart'
    if (dart.library.js_interop) 'web_url_strategy_web.dart';
