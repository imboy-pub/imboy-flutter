# 构建 / 发布（Build & Release）

> **最后更新 / Last updated**: 2026-11-20
> **真源 / Source of truth**: `scripts/build_play_aab.sh` · `scripts/check_play_release.sh` · `scripts/verify_web_shell.sh` · `scripts/build_android_apk.sh` · `android/app/build.gradle.kts` · `android/settings.gradle.kts` · `.github/scripts/ci_retry_build_downloads.sh` · `.github/workflows/ci.yml` · `.github/workflows/uiux-full-offline.yml` · `scripts/auto_test_lib/execution_runner.py` · `scripts/buildapp.sh`
> 本文由脚本内容提取生成；脚本改动后须同步本页。

## 客户白标构建 / Customer-branded builds

多客户白标构建统一入口为 `scripts/buildapp.sh`。客户配置、资源包、隔离 worktree、构建收据及 F13/F14 证据合同见 [客户构建指南](./build/customer-build.md)。构建脚本的测试与 fixture 位于 `test/tooling/buildapp/`，不要把测试代码放回 `scripts/`。

## Android

Tobias 5.3.4 的 consumer rules 含 AGP 9 禁止的全局选项。App 构建改用
`android/tobias-consumer-rules.pro`，保留该版本全部 keep 规则并移除全局选项；
升级 Tobias 时须同步核对规则，不能关闭 AGP 校验或移除支付 SDK 的保留规则。
Android builds replace Tobias 5.3.4's consumer rules with the checked-in keep-only
file. Recheck these rules when upgrading Tobias; keep AGP validation enabled.

### 构建用 JDK / Build JDK

GitHub Actions 使用 Temurin JDK 17 运行 Android 的 Gradle/Lint 构建。
AGP 固定为 9.3.2，该补丁修复 9.3.1 所带 Lint 在 JDK 17 下的
`List.removeLast()` 崩溃（[官方问题 #522845800](https://developer.android.com/build/releases/agp-9-3-0-release-notes)）。
本地复现 CI 构建时也使用 JDK 17：`ic_storage_space` 未显式设置
Kotlin JVM target，切换 JDK 21 会使其与 Java target 17 不一致。
应用 Java/Kotlin target 17、Gradle 9.5.0、Kotlin 2.4.20 与 Lint 检查保持。

GitHub Actions runs Gradle and Android Lint on Temurin JDK 17 with AGP 9.3.2,
which fixes the bundled-lint crash on JDK 17. Use JDK 17 locally as well:
ic_storage_space inherits its Kotlin JVM target from the JDK.
Keep application targets at 17, Gradle 9.5.0, Kotlin 2.4.20, and lint enabled.

### Maven 仓库选择

Gradle 属性 `imboyUseMavenMirror` 控制插件解析、Firebase buildscript、项目依赖和
Flutter 插件子项目的 buildscript。默认 `true` 保留国内开发的阿里云镜像配置；
`false` 使用官方 Google Maven、Maven Central 和插件门户，不注入阿里云仓库。
必须使用 `true` 或 `false`，无效值会使配置失败。

GitHub Actions 的 Android 构建显式设置
`ORG_GRADLE_PROJECT_imboyUseMavenMirror=false`，并按现有步骤移除本机代理配置。
本地可通过同一环境变量切换；直接运行 Gradle 时也可使用
`-PimboyUseMavenMirror=false`（命令行 Gradle 属性优先）：

```bash
ORG_GRADLE_PROJECT_imboyUseMavenMirror=false flutter build apk --release --flavor standard
ORG_GRADLE_PROJECT_imboyUseMavenMirror=true flutter build apk --release --flavor standard
```

此开关只选择 Maven 仓库，不改变 AGP、Gradle、Kotlin 或依赖锁定版本。
Gradle 分发包与 Swift Package Manager 二进制包仍使用各自的原下载来源。

配置回归使用真实 Gradle、生产 Kotlin DSL 与 loopback 合成 Maven 服务：

```bash
python3 .github/scripts/ci_check_android_repositories.py --gradle /path/to/gradle-9.5.0/bin/gradle --artifact-dir /tmp/imboy-maven-check
```

也可在一次 Android 构建成功后省略 `--gradle`，复用 Wrapper 已安装的同版本 Gradle。
检查覆盖官方模式绕开镜像 502、默认镜像优先、镜像故障仍失败及非法开关值失败；
GitHub APK job 在 APK/AAB 构建后执行同一检查。合成依赖与缓存隔离于临时目录，
不会替换实际 APK/AAB 构建依赖；该检查不能替代真实 Android 构建或原生功能验收。

### CI Maven 下载限流 / CI Maven download rate limiting

CI 的 APK/AAB 构建复用 `.github/scripts/ci_retry_build_downloads.sh`。
针对 Maven Central 的 429 限流，仅当 `flutter build apk` 或 `flutter build appbundle`
返回 1，且最后一次 Gradle
失败诊断明确记录从 `https://repo.maven.apache.org/maven2/` GET 构件收到
`429 Too Many Requests` 时，才进入现有三次尝试、间隔 10/20 秒的重试预算。
Flutter 内部先前尝试的 429 不得使后续编译、签名、证书、校验和或依赖解析错误重试。
持续限流仍返回最后一次失败码；构建参数、锁文件、依赖版本和仓库来源保持原值。

For Maven Central 429 rate limits, CI retries an Android APK/AAB command only
when it exits 1 and its final Gradle failure reports the explicit HTTPS GET error. The existing budget
remains three attempts with 10/20-second delays. Earlier internal attempts do
not make a later permanent failure retryable; exhaustion preserves the final
exit code. Arguments, dependency locks, versions and repository sources stay intact.

### 正式 Play AAB（发布上架用）

```bash
./scripts/build_play_aab.sh <build_number> [build_name]
# 例：./scripts/build_play_aab.sh 70101
#     ./scripts/build_play_aab.sh 70102 0.7.2
```

脚本校验 versionCode（1–2100000000）后检查 Flutter SDK 与后端 `full-selected` 生成物；`build_name` 默认从 `pubspec.yaml` 读取并去掉 `+build`。实际构建使用 `--release --flavor standard --obfuscate`，注入公开的 `ALIPAY_APP_ID`，并将 Dart 符号写到 `debugInfo/play/<build_number>`；可用 `PLAY_SYMBOL_DIR` 指定安全目录。

产物：`build/app/outputs/bundle/standardRelease/app-standard-release.aab`。每次发布前须到 Play Console 核对并分配大于所有已用版本的 versionCode，脚本不能验证远端历史。构建成功也不代表已正式签名或通过 Play 审核。须用 `jarsigner -verify -verbose -certs <AAB>` 检查完整性，用 `keytool -printcert -jarfile <AAB>` 对照预期上传证书的 SHA-256，并用 bundletool 检查实际包名、版本、targetSdk 和 ABI。保存该 AAB 对应的 Dart symbols、R8 mapping 和原生符号并真机回归；`PLAY_SYMBOL_DIR` 不能使用临时或公开位置。

签名通过 `android/key.properties` 优先配置，四个属性可分别回退到 `android/local.properties`；不得混用旧值或使用 debug keystore。Play 上传证书与 Play 分发 APK 的应用签名证书可能不同，第三方 SDK 应核对实际分发证书。构建与签名操作详见产品主仓 `docs/guides/release/android-googleplay-checklist.md`。

CI 的 AAB 是临时 debug key 签名的构建冒烟检查，不能用于 Play 上传。

### 正式 release APK（分渠道直发用）

```bash
./scripts/build_android_apk.sh <version>
# 例：./scripts/build_android_apk.sh 1.0.0-alpha.18
```

脚本行为：校验版本号格式 → 要求 `docs/changelog.md` 已存在 `# <version>` 标题（否则 exit 2）→ 同一 `full-selected` 门禁 → 回写 `pubspec.yaml` version → `flutter build apk --release --flavor standard --obfuscate --split-debug-info=debugInfo --split-per-abi --dart-define=APP_ENV=pro --dart-define=ALIPAY_APP_ID=...`。产物在 `build/app/outputs/flutter-apk/`。

### Debug 构建

```bash
flutter run -d <设备ID>            # 日常调试（真机，见根 README）
flutter build apk --debug --flavor standard
```

签名注意：`local.properties` 配了 `storeFile` 时，**debug 构建也用 release 签名**（JVerification 一键登录要求包签名与极光后台一致，否则 init 报 8004/1011）；缺配置（CI / 新环境）回落 Flutter 默认 debug 签名。见 `android/app/build.gradle.kts` buildTypes.debug。

### Play 发布前检查

```bash
./scripts/check_play_release.sh
# 可选环境变量：PLAY_BASE_URL（默认 https://pro.imboy.pub）、SKIP_URL_CHECK=1
```

检查项（任一 FAIL → exit 1）：

| 项 | 说明 |
|---|---|
| merged manifest | 不存在时自动跑 `:app:processStandardReleaseMainManifest` 生成 |
| 禁用权限 | manifest 中不得出现 `ACCESS_BACKGROUND_LOCATION`、`QUERY_ALL_PACKAGES`、`MANAGE_EXTERNAL_STORAGE`、`REQUEST_INSTALL_PACKAGES`、`PACKAGE_USAGE_STATS` |
| AAB 产物 | `bundle/standardRelease/app-standard-release.aab` 存在（仅 WARN，不检查签名或版本） |
| flutter.versionCode | `android/local.properties` 已配置（仅 WARN；未配置请用 build_play_aab.sh 保证单调） |
| 商店 URL | `$PLAY_BASE_URL/privacy-policy` 与 `/account-deletion` 可达（10s 超时） |

## macOS CI 与 iOS 构建 / macOS CI and iOS builds

普通 PR 与 UIUX 离线的 macOS 宿主测试、iOS 构建使用标准
`macos-26-intel` runner。`macos-latest` 当前指向 arm64 池；已观察到容量不足使
任务多次分配失败、在执行前取消。固定同一 macOS 大版本的 Intel 标签，
测试选择、产品矩阵、覆盖率与来源绑定规则保持；该标签并不保证无排队。
标签及可用软件以 [GitHub runner images](https://github.com/actions/runner-images) 为准。

iOS job 记录实际宿主架构、Xcode 与 iphoneos SDK 版本，仍执行完整
`flutter build ios --release --no-codesign`。Intel 宿主上的构建成功只证明
该 CI 构建链路，不代表 Apple Silicon 宿主测试、真机功能验收或正式签名发布。

PR and UIUX macOS host tests and the iOS build use the standard `macos-26-intel`
runner after observed arm64 capacity failures cancelled jobs before execution.
Keep the same macOS major version, test selection, product matrix, coverage and
source-binding gates; the label does not guarantee immediate runner availability.
The iOS job records the actual host architecture, Xcode and iphoneos SDK, and
still performs the full unsigned Release build. Host CI does not replace physical
device acceptance, Apple Silicon host testing, or release signing.

### CI CocoaPods Specs 下载中断 / CI CocoaPods Specs transport failures

iOS 的配置阶段通过同一下载脚本运行 `flutter build ios --config-only`。
新增的 CocoaPods 重试仅限该命令返回 1、含独立 `--config-only` 参数，且终止于
`Error running pod install`。日志必须同时证明创建当前清华 Specs HTTPS 源失败，
以及 Git clone 的 `curl 56` connection reset、剩余 body、sideband 中断、
early EOF 和 invalid index-pack；单独的 EOF 或任意 pod install 失败不足以重试。
沿用最多三次尝试、10/20 秒间隔，持续失败保留最后退出码；认证、证书、规格版本、
编译或签名错误仍须失败。Podfile、锁文件、源配置和原命令参数保持不变。
配置成功后仍须执行完整 iOS Release 构建，配置阶段成功不能替代构建通过。

The CocoaPods retry is limited to the iOS configuration command with a standalone
`--config-only` argument and exit code 1. It requires the exact configured Specs
HTTPS source failure, the complete observed Git connection-reset/truncated-pack
evidence, and terminal `Error running pod install`. The existing three-attempt
10/20-second budget preserves the final failure code and rejects permanent or
mixed failures. Podfile, lockfile, source settings and arguments stay intact;
successful configuration still requires the subsequent full iOS Release build.

### 本机 macOS / iOS 真机签名（个人团队 7 天有效期）

个人团队（如 `JUYGWVJJ4C`）的描述文件 **7 天过期**，且 iOS 主 App、ShareExtension、
macOS 三类各自独立过期。过期后构建会以一条极易误读的方式失败：

```
warning: no rule to process file '.../photo_manager-3.12.0/.../PrivacyInfo.xcprivacy' ...
** BUILD FAILED **
```

这条 `PrivacyInfo.xcprivacy` 警告是 **photo_manager 3.12.0 podspec 的已知噪声**
（`source_files` 通配把 `Resources/` 也纳入编译源），与失败无关。真错在同一条日志的
上一行：

```
error: No profiles for 'pub.imboy.app' were found: Xcode couldn't find any
Mac App Development provisioning profiles matching 'pub.imboy.app'
```

失败发生在依赖图规划阶段——**一个文件都没编译**，所以它不会是代码或依赖问题。
判据：加 `CODE_SIGNING_ALLOWED=NO CODE_SIGNING_REQUIRED=NO` 能构建成功，即纯签名问题。

**不要**退回 ad-hoc 签名（`CODE_SIGN_IDENTITY = "-"`）来绕过：`af39c3969` 已实测，
无 profile 时产物缺 `application-identifier` / `keychain-access-groups`，
`flutter_secure_storage` 走 data-protection keychain 返回 `errSecMissingEntitlement(-34018)`，
登录写 token 直接失败。同理，只删 `keychain-access-groups` 授权项虽然能免 profile 通过
签名（本地已实测 BUILD SUCCEEDED），但核对产物授权列表后确认其中**没有**
`application-identifier`——即与上述缺陷的前提相同。该路径未做运行时登录验证，
不作为可用方案。

修法（一次 GUI 操作，之后 IDE 与 CLI 都能用）：

1. Xcode → Settings → Accounts，确认 Apple ID 已登录且无 “Sign in again”。
   CLI 的 `xcodebuild ... -allowProvisioningUpdates` 若报 `No Accounts: Add a new
   account in Accounts settings.`，就是该会话对 xcodebuild 不可用，必须先在 GUI 里恢复。
2. 打开 `macos/Runner.xcworkspace` → Runner target → Signing & Capabilities，
   确认 Team = 个人团队、勾选 Automatically manage signing；Xcode 会自动补
   `Mac App Development: pub.imboy.app`。iOS 侧同理（含 ShareExtension target）。
3. 回 IDE 直接跑。校验：`codesign -dv <产物>.app` 应显示
   `Identifier=pub.imboy.app` 与 `TeamIdentifier=JUYGWVJJ4C`。

已安装描述文件一览（排查时先看这张表里缺哪类）：

```bash
for f in ~/Library/Developer/Xcode/UserData/Provisioning\ Profiles/*; do
  security cms -D -i "$f" 2>/dev/null \
    | plutil -extract Name raw - 2>/dev/null
done
# macOS 需要 "Mac App Development: pub.imboy.app"；
# 只有 "Mac Catalyst Team Provisioning Profile" 不算（原生 macOS 目标用不上）。
```

The `PrivacyInfo.xcprivacy` warning is noise from the photo_manager podspec; the real
error is the missing `Mac App Development` profile on the line above it. Do not fall
back to ad-hoc signing — without a profile the app loses `application-identifier` and
`keychain-access-groups`, and secure storage fails with `errSecMissingEntitlement`
(-34018), which breaks login (see `af39c3969`). Re-authorize the Apple ID in Xcode,
then let Signing & Capabilities regenerate the profile.

## Web Shell 验证

```bash
./scripts/verify_web_shell.sh            # 完整验证
./scripts/verify_web_shell.sh --quick    # 跳过 build web
./scripts/verify_web_shell.sh --no-server  # 不启动本地 server
```

流程：检查 `web/pkg/vodozemac_bindings_dart.js/.wasm` E2EE 产物存在（缺失 exit 4）→ `flutter analyze lib/page/web_shell/`（exit 1）→ `flutter test test/unit_test/page/web_shell/`（exit 2）→ `flutter build web --release --no-tree-shake-icons`（exit 3）→ 可选 `python3 -m http.server 9820`（build/web）人工冒烟。

## Android 签名注意事项

- `android/key.properties` 读取 `storeFile`、`keyAlias`、`keyPassword`、`storePassword`；缺少的属性逐项回退 `android/local.properties`。签名配置和 keystore 不得提交或输出；推荐使用 keystore 绝对路径。
- release 使用 release signingConfig；脚本不会证明证书是正式上传证书，必须核对签名和 Play Console 的证书指纹。上传密钥与 Play 应用签名密钥可不同，分别做好安全备份和第三方平台登记。
- debug 构建在 `local.properties` 配置 `storeFile` 时也使用 release 签名，否则使用默认 debug 签名。
- 高德、极光等第三方需核对包名与实际安装包的证书指纹；具体见 [third-party-config-guide.md](./third-party-config-guide.md)。

## 相关文档

- [third-party-config-guide.md](./third-party-config-guide.md) — 支付宝/极光/高德换凭据
- [changelog.md](./changelog.md) — release APK 脚本校验的版本标题真源
- 根 [README.md](../README.md) — 本地启动与日常调试

## Vendored Sentry 的 Ruby 维护工具 / Ruby maintainer tooling

`macos/Shims/vendor/Sentry` 仅供本 App 消费 SDK；不在此副本运行上游的
`make init`、Fastlane、样例或发布工作流。其上游 `Gemfile` 与 `Gemfile.lock`
不随本 App 保留，SDK 源码、资源和许可证保持完整。更新 vendor 时须重新
核对 App 构建入口未消费这些工具并移除上游 Ruby 清单，重新执行完整依赖安全扫描；
如需维护或测试 Sentry SDK 本身，请使用对应版本的独立上游 checkout。

This App consumes the vendored SDK, not its upstream Ruby maintainer toolchain.
Keep SDK sources, resources and licenses; omit the upstream Gemfile and lockfile.
Recheck build references and rerun the complete dependency security scan on vendor updates.
Use a separate matching upstream checkout for Sentry SDK maintenance and tests.
