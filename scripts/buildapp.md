# buildapp.sh — 多客户统一 APP 构建入口

一份脚本服务所有客户；不写死任何 customer_id / 资源包版本。

## 用法

```bash
bash scripts/buildapp.sh <customer_id> [environment] [platforms...] [--dry-run]
# environment: development | staging | production   （默认 production）
# platforms:   android | ios | web                  （默认 all = android ios web）
bash scripts/buildapp.sh --help
bash scripts/buildapp.sh yaoxin development android   # 演示 APK
bash scripts/buildapp.sh yaoxin production all        # 现在 fail-closed（正式身份/API/Scheme 未配置）
```

## 目录契约

| 输入 | 路径 |
|---|---|
| 客户配置 | `../customers/<id>/config/`（`app.yaml`、`features.yaml`、`environments/<env>.env`、可选 `client/public.env`） |
| 客户资源 | `../customers/<id>/assets/[<assets.package>/]`（完整资源包，含 `manifest/SHA256SUMS`，每次构建强制校验；`assets.package` 可为 `.` 表示资源目录本身，或单个相对子目录名） |
| 构建收据（真实构建） | `../customers/<id>/builds/<env>/<version>-<build_number>-<run_id>/`（`android/`、`ios/`、`web/`、`build.log`、`build-manifest.yaml`、`SHA256SUMS`） |
| dry-run 收据 | `../customers/<id>/builds/dry-runs/<env>/<version>-<build_number>-<run_id>/`（无产物，`build_status: DRY_RUN`） |
| 失败证据 | `../customers/<id>/builds/failed-runs/<env>-<run_id>/`（`build-status.txt: FAIL` + 日志；**永不**包含 PASS 收据） |

每个收据目录以唯一 `run_id`（UTC 秒 + pid + 随机后缀）命名：同一客户同一分钟的两次构建互不混用产物。

`app.yaml` 关键字段：`brand.app_name`、`assets.{package,version,replacement_map,authorization_status}`、
`identity.{android_application_id,ios_bundle_id,url_scheme}`（**REQUIRED for production**）、
`identity.demo.*`（仅 development/staging）、`splash.{mode,source}`（inherit|regenerate）。

## URL Scheme 契约（identity.url_scheme）

- 合法值：`^[a-z][a-z0-9+.-]{0,39}$`（RFC 3986 scheme 子集；**显式小写策略**——含大写、空格、`://`、路径、查询即 fail-closed，绝不静默改写）。
- **production 必须提供客户自有 scheme**；等于 vendor `imboy` 即拒（不同客户的正式构建禁止默认共用 vendor Scheme）。
- development/staging 未配置 scheme 时，必须显式 `identity.demo.inherit_vendor_url_scheme: "true"` 才允许继承 vendor `imboy://`（继承事实写入收据 disclosures；显式把 `url_scheme` 配成 `imboy` 一律拒绝）。
- 注入范围（结构化解析断言，非 grep）：
  - Android：仅 MainActivity 深链 intent-filter 的 `android:scheme="imboy"` 数据属性（3 处）；VIEW/DEFAULT/BROWSABLE、host=`imboy.pub`、pathPrefix、HTTPS App Links（autoVerify）、`queries`（https/sms/tel）、微信/支付回调全部原样保留并逐项断言。
  - iOS：普通深链改写 `CFBundleURLName == "imboy.pub"` 的 `CFBundleURLSchemes`；分享回调改写稳定键 `CFBundleURLName == "pub.imboy.app"` 下的 scheme 为 `ShareMedia-<customer Bundle ID>`，与锁定的 `share_handler_ios` 运行时保持一致。weixin/alipay、E2EE 备份注册（DocumentTypes + UTI）和扩展激活规则保持不变。ShareExtension 本身无 URL 注册；Runner 与 ShareExtension 两份 plist 的 `AppGroupId` 及双方全部 App Groups entitlements 统一为 `group.<customer Bundle ID>`。
- 交叉核验（F12）：收据中的 `android_registered_url_schemes` / `ios_registered_url_schemes` 从**注入后的原生文件**结构化回读，与配置不一致即构建失败。
- 真实产物复核（F13）：Android 在真实 APK 构建后用 apkanalyzer/aapt2 解析**合并 Manifest** 再断言；iOS 读取 `Runner.app/Info.plist` 与 `PlugIns/ShareExtension.appex/Info.plist`，核对主/扩展 Bundle ID、双方 App Group、普通深链和分享回调；缺扩展、旧 vendor 值或其他客户值均失败。结果写入收据 `artifact_checks`；dry-run 为 `not-built`，非 iOS 平台的源验证为 `not-applicable`。
- 双 App 共存（F14）：`buildapp.sh` 不执行真机测试，所有新构建收据均记 `device_coexistence_test_status: DEVICE_TEST_PENDING` 和 `device_coexistence_evidence_source: not-run`。为兼容现有字段，Web-only 也保留 Pending，但该字段不代表 Web 的验收要求。真实 APK 构建成功、F12/F13 通过、iOS 未签名产物检查或人工授权均不能翻转 F14；构建后验收使用下面的独立记录。

## 真机验收与证据继承（F14）

构建收据封存时尚未进行本次产物的真机验收。`build_status: PASS` 只说明构建及其检查成功，可以与 `DEVICE_TEST_PENDING` 同时存在。验收完成后保存原始设备材料，并通过 `scripts/buildapp_device_evidence.py` 生成独立判定；**不反写已发布的 `build-manifest.yaml` 或 `SHA256SUMS`**。

| 独立验收判定 | 条件与范围 |
|---|---|
| `DEVICE_TEST_VERIFIED` | 原始材料绑定当前同一 `run_id`、manifest 与 `SHA256SUMS` 文件摘要及实测 APK，设备与检查记录完整且通过校验。 |
| `DEVICE_TEST_INHERITED` | 原始材料有效，目标为另一次构建，但客户、环境、Android application ID、私有 scheme 和实际 APK SHA256 全部相同。判定同时保留原收据与目标收据身份。 |
| `DEVICE_TEST_PENDING` | 材料缺失、损坏、范围不符、结果非 PASS，或不属于当前工具支持的 Android F14 验收。CLI 返回非零并保存拒绝原因；不会把构建 PASS 改成构建失败。 |

首版只复用**完全相同的安装产物字节**，不根据“源码没变”“CI 通过”或历史文字描述推定通过。原与目标的 `source_commit` 均保留；仅提交号相同不足以继承，APK 摘要变化即拒绝。同一 `run_id` 对应不同 manifest 或 `SHA256SUMS` 文件摘要也会拒绝，不能修改日志或其他产物后重新生成清单冒充原收据。不同提交交付完全相同 APK 时，判定也只覆盖该 APK，不声称新源码已在设备上执行。

范围始终限于原材料中的 Android 设备、OS/API 和 vendor APK；不能从一个型号推广到所有机型，不能跨客户、环境、身份、scheme 或平台。iOS 未签名 ZIP、Web、dry-run、构建失败、无 APK，以及显式继承 vendor `imboy://` 的 demo 均不能取得本项通过结论。混合平台构建中的 Android 判定也不覆盖其 iOS/Web 产物。

### 准备与核验材料

原构建与目标构建须使用 `receipt_version: 2`，目录保留完整的 `SHA256SUMS`、manifest、构建日志及列出的产物。两份收据都须具备自己的 F12 `verified` 以及 F13 APK scheme/工具记录。工具先校验完整清单与文件摘要，再核对实测证据与原收据的精确绑定。证据目录另存 JSON、设备原始日志和当时安装的 vendor APK；JSON 中的文件路径相对证据目录，拒绝绝对路径、目录穿越和符号链接。`tested_at_utc` 使用带 `Z` 后缀的 UTC 时间，须满足原构建时间 ≤ 实测时间 ≤ 当前时间；目标构建时间也不能位于未来。

下面仅示意 JSON 结构；尖括号必须替换为实际值，设备 API、时间、结果和检查项必须来自实测及复核，示例本身不是验收证据：

```json
{
  "schema_version": 1,
  "test_id": "F14.android.dual-app-coexistence",
  "result": "PASS",
  "subject": {
    "run_id": "<原收据 run_id>",
    "manifest_sha256": "<原 build-manifest.yaml 的 SHA256>",
    "checksums_sha256": "<原 SHA256SUMS 文件本身的 SHA256>",
    "source_commit": "<原收据 source_commit>",
    "customer_id": "<实测客户 ID>",
    "environment": "development",
    "platform": "android",
    "application_id": "<实测 Android application ID>",
    "url_scheme": "<实测客户私有 scheme>",
    "artifact_sha256": "<原 android/app-release.apk 的 SHA256>"
  },
  "device": {
    "kind": "physical",
    "id": "<日志中的设备 ID>",
    "model": "<实测型号>",
    "os": "<实测 Android 版本>",
    "api_level": 34
  },
  "vendor": {
    "application_id": "pub.imboy.app",
    "url_scheme": "imboy",
    "version": "<当时安装的 vendor 版本>",
    "artifact": {"path": "vendor.apk", "sha256": "<vendor APK 的 SHA256>"}
  },
  "tested_at_utc": "<测试完成时间，YYYY-MM-DDTHH:MM:SSZ>",
  "tested_by": "<执行者>",
  "checks": {
    "customer_scheme_unique": "PASS",
    "vendor_scheme_not_claimed": "PASS",
    "dual_process_coexistence": "PASS"
  },
  "logs": [{"path": "adb.log", "sha256": "<原始日志的 SHA256>"}]
}
```

日志应包含与所声明设备及双方 APK 对应的安装、resolver/URL 打开归属、双进程共存记录。复核者须检查原始材料；工具验证格式、文件完整性与适用范围，**不会执行 adb，也不会凭 JSON 中的 PASS 自动证明真实设备行为发生过**。设备序列号等材料按项目权限保管，不提交真实客户数据到源码仓库。

安装下文固定的 Python 工具依赖后运行：

```bash
mkdir -p /path/acceptance
python3 scripts/buildapp_device_evidence.py \
  --origin /path/original/build-manifest.yaml \
  --candidate /path/candidate/build-manifest.yaml \
  --evidence /path/evidence/f14.json \
  --reviewer reviewer-id \
  --output /path/acceptance/decision.json
```

直接验收时 `--origin` 与 `--candidate` 指向同一收据；继承时分别指向实测原收据与目标收据。输出文件只能新建，不能覆盖已有判定，也不能写入任一封存的构建收据目录。判定标记为 `evidence_kind: reviewed-attestation`，保留输入路径、复核者、判定时间、理由及校验中取得的材料摘要；通过时还保留双方 `subject`、`SHA256SUMS` 摘要和 `verified_scope` 中的设备/vendor 范围。新结论追加保存，旧证据不覆盖。CLI 接受证据返回 0，Pending 拒绝返回 1；输出冲突等发布失败返回 2，并保留已有文件。

### 历史记录迁移

[PR #97](https://github.com/imboy-pub/imboy-flutter/pull/97) 引用了 2026-11-28 的单次 Android 记录（Mi 8 UD，设备标识 `45861a`），描述客户私有 scheme 唯一归属、未抢注 vendor scheme 与双进程共存。该历史声明不包含足以绑定每个后续客户构建的原始收据、产物摘要及设备材料，不能作为所有构建的验收状态。旧收据保留原样；其中无条件写入的 `DEVICE_TEST_VERIFIED` 不被当作独立真机证据。只有补齐并核验适用范围内的原始材料，才可形成新的直接验收或继承判定。

### F14 evidence contract (English)

`buildapp.sh` performs no device tests. New receipts always retain `DEVICE_TEST_PENDING` with evidence source `not-run`, independently of build PASS and F12/F13 results. Web-only receipts retain that field for compatibility; it does not define Web acceptance.

Acceptance is a separate JSON decision. `DEVICE_TEST_VERIFIED` requires reviewed evidence bound to the same sealed run, manifest digest, `SHA256SUMS` file digest and tested APK. `DEVICE_TEST_INHERITED` requires matching customer, environment, Android application ID, private scheme and exact APK bytes. Both receipt inventories and F12/F13 records are checked independently. Changed contents under the same run ID are rejected. Matching source commits alone never permit inheritance.

Coverage remains limited to the recorded physical device, OS/API and vendor APK. Android evidence cannot cover iOS, Web, another customer or all devices. Missing or mismatched evidence remains Pending. The decision is explicitly a `reviewed-attestation`: the tool checks integrity and scope, does not execute device tests, and requires human review of the original logs. Historical #97 claims are insufficient without the bound materials.

Use the shared JSON example and command above. Decisions are new immutable files outside sealed receipt directories; existing receipts, checksums and decisions are never rewritten. Exit codes are 0 for accepted evidence, 1 for a Pending rejection, and 2 for publication failures such as an existing output file.

## 隔离与安全模型

1. **锁**：`.buildapp-locks/<customer_id>/`（PID 存活检测；死锁/孤儿 worktree 下次运行自动回收；SIGKILL 属不可陷阱退出，同样由下次运行回收）。
2. **隔离 worktree**：`.buildapp-worktrees/<id>-<env>-<run_id>/` 从当前 HEAD detached 创建；聊天包已 vendor 进 `plugin/flutter_ui_vendor`（submodule 已退役），无需 init；成功/失败/Ctrl-C/SIGTERM 均经 trap 清理并释放锁。
3. **共享工作区零污染**：注入只发生在 worktree；退出后 `git status --porcelain` 与运行前快照一致（测试 #17 守护）。
4. **收据隔离（run receipt isolation）**：每次运行先分配**独占空暂存目录** `builds/.staging/<run_id>/`，产物全部落入暂存并登记进 run inventory；`build-manifest.yaml` 与 `SHA256SUMS` **最后**生成且只覆盖本轮 inventory；随后单次原子 `mv` 发布为正式收据目录。构建失败/中断：暂存内的收据文件被剥离、写入 `build-status.txt: FAIL`、移入 `builds/failed-runs/`——**失败永不产生（或冒充）PASS 收据**；父目录的旧 APK/manifest/checksum 不可能混入本轮（唯一 run 目录 + inventory 驱动的 SHA256SUMS）。
5. **iOS Share Extension 客户隔离**：`buildapp_ios_app_group_tools.py` 先完整检查输入，再注入并回读双方 App Group 与宿主分享回调。Runner 的 Debug/Profile/Release 三份及 ShareExtension 一份必需 entitlement 缺一即失败，额外 entitlement 文件也参与校验。iOS Bundle ID 仅允许字母、数字、点、连字符，拒绝 vendor ID（含大小写变体）；每段必须非空。worktree 的 `Embed App Extensions` 阶段定点使用 `PlugIns` 目标（13），修正旧 `Frameworks` 目标（10）；其他 copy phase 不改。所有改动只发生在隔离 worktree，源仓 vendor 基线不变。
6. **local.properties 白名单拷贝**：仅携带构建路径键（sdk.dir/flutter.*）；**签名键（storeFile 等）与渠道凭据（jpush.appKey/jpush.masterSecret/huawei.appId/wl.*）一律剥离**——demo 构建用一次性 keystore，绝不使用 vendor release keystore。`google-services.json` 属客户端配置（非秘密），宿主存在则复制。
7. **fail-closed**：production 缺 `identity.*`（含 `url_scheme`）/ `API_BASE_URL` 即拒；demo 环境未给 API 覆盖时必须显式 `ALLOW_DEMO_INHERITED_API=yes`，未给 scheme 时必须显式 `inherit_vendor_url_scheme: "true"`（两个继承事实都写入收据，绝不静默）。
8. **产品无 secrets**：服务端秘密/签名材料永不经过本脚本；envied 混淆不视作秘密边界。

## 注入范围（以真实工程结构为准，replacement-map 仅为候选参考）

| 平台 | 内容 |
|---|---|
| android | `applicationId`（gradle `baseApplicationId` + JPUSH_PKGNAME 联动）、`android:label`、**URL scheme（3 处深链 data 属性，结构化等价断言）**、mipmap 全密度 + anydpi-v26 adaptive（xml+foreground+colors overlay） |
| ios | Bundle ID（Runner+ShareExtension，pbxproj 6 处）、`CFBundleDisplayName`（两端）、普通深链 + `ShareMedia-<Bundle ID>` 回调、双方显式 App Group / 全配置 entitlements、扩展嵌入 `PlugIns`、AppIcon 逐槽生成（sips 重采样） |
| web | favicon（favicon-32→favicon.png）、PWA Icon-192/512、manifest name/theme_color、index.html 标题 + `?v=` cache-bust、像素级验证 |
| splash | `mode: inherit`（默认，不动生成物）或 `mode: regenerate`（改 flutter_native_splash 源配置后跑生成器） |

## 与既有脚本的关系（复用决策）

- **复用**：`web/build_web.sh`（原样调用）、`scripts/check_sdk_compatibility.py`、后端 `generate_product_features.py --check --require-profile full-selected`（与现有一致的前置门）。
- **门策略**：客户配置 `build_policy.features_gate` 默认 `enforce`（与 vendor 发布一致）；demo/staging 可显式设 `skip_with_disclosure`（该分支不需要本机存在后端仓；跳过事实披露进 build-manifest；**production 无条件 enforce**）。
- **不直接复用**（行为已核对，属 vendor 发布专用）：`build_android_apk.sh`（changelog 版本门 + vendor 支付宝 ID + `APP_ENV=pro` + pubspec 改写）、`build_ios.sh`（vendor 默认签名 + vendor 支付宝 UL）。buildapp.sh 以客户驱动的等价 flutter 命令替代，平台构建逻辑不复制重写。

## 平台可移植性（macOS / Linux CI）

macOS 保留已验证的原生工具（sips 重采样为交付已验证路径）；其余全部走可移植封装：`sed -i`（BSD/GNU 自适应）、plist 读写（python3 plistlib，替代 plutil）、sha256（shasum/sha256sum 自适应）、PNG 尺寸探针（纯 python IHDR 解析）、PNG 重采样（无 sips 时回退 `scripts/buildapp_png_tools.py` 纯 stdlib 最近邻实现，Linux CI 走此路径）。核心逻辑（收据隔离、scheme / App Group 注入与核验）在两个平台跑同一套 `buildapp_test.sh`。

## 已知限制

1. **iOS 不出 IPA**：无客户签名凭据时仅产出 unsigned `Runner-unsigned.app.zip`（`flutter build ios --no-codesign`）；Archive/Export 需客户证书+ExportOptions。源 entitlements 与成品 plist 通过不代表签名权限已验：收据分别记录 `verified`、`verified-unsigned-plists`，且 `ios_signed_entitlements_status: NOT_VERIFIED_UNSIGNED_BUILD`。实际客户签名/描述文件须包含该客户 App Group，真机访问容器与分享回跳仍需验证。
2. splash `regenerate` 路径实现但未被当前客户配置启用（Yaoxin 概念稿待视觉审），该分支未做真实构建验证。
3. **双 App 共存按实际产物验收**：构建收据保持 `DEVICE_TEST_PENDING`。独立判定工具当前只支持 Android F14 的直接证据和同 APK 字节继承；其他平台与不同产物需要各自适用的验收材料。
4. demo 继承 vendor scheme/后端属显式披露行为，不适用于任何对外承诺；production 永不继承。

## 测试与 CI

```bash
python3 -m pip install --require-hashes --only-binary=:all: -r scripts/requirements-tooling.txt
bash scripts/buildapp_test.sh     # 原契约 + T 工具级 + S 身份端到端 + R 收据隔离
python3 scripts/buildapp_ios_app_group_test.py   # 源配置/未签名成品的正反例
python3 scripts/buildapp_manifest_test.py        # 真实收据 writer 的 YAML 解析回归
python3 -m unittest discover -s test/tooling -p test_buildapp_device_evidence.py
```

- fixture 由 `scripts/buildapp_fixture.sh` 生成（`selftest-*` / `customer-alpha` scheme=alphaapp / `customer-beta` scheme=betaapp / `customer-prod` 等），全部取材仓内中性 vendor 图标，运行后自清理，不使用任何真实客户资源。Android application ID 将连字符转为下划线；iOS Bundle ID 保留连字符。
- CI（`.github/workflows/buildapp.yml`）：macOS + Linux shell 全量测试（含分享身份/收据独立测试、两个客户的 iOS dry-run、vendor 普通深链继承但客户分享回调仍隔离）；Android 真实 APK 合并 Manifest 检查；macOS 真实构建并从最终 ZIP 复核 Runner 与 ShareExtension（F13）。这些任务未执行 F14，必须断言构建收据仍为 Pending，不能用 CI success 代替设备证据。
- 收据测试使用固定版本与 hash 的 PyYAML 解析实际 YAML，验证嵌套结构、字符串类型及源/成品/设备证据边界；自由文本使用标准库编码，客户名称中的中文、引号、冒号及 emoji 可正确往返。`buildapp.sh` 构建运行时不依赖 PyYAML；构建后证据工具使用同一份固定 Python 工具依赖。证据继承测试仅使用合成产物及日志 fixture，证明判定逻辑，不代表真机实测。
- 测试钩子：`BUILDAPP_FAKE_UTC`（确定性时间戳）、`BUILDAPP_TEST_HOLD`（确定性中断窗口，供 SIGTERM 恢复用例）。
