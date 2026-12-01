# Flutter 3.50 UI 依赖迁移 / UI dependency migration

仓库 CI 固定 Flutter 3.50.0。应用使用独立的 `material_ui` 与 `cupertino_ui`，
包括主题、路由组件及本地化委托。Flutter SDK 的基础 Widget、foundation、动画和
渲染 API 保持原来源。新旧库中名称相同的 `ThemeData`、`InputDecoration`、
`MaterialLocalizations` 等是不同类型，不能只迁移应用根而保留这些依赖边界。

This repository uses the standalone design libraries with its pinned Flutter SDK.
Matching class names across the legacy and standalone libraries do not establish
type or inherited-context compatibility.

## 当前状态：8 个包走 pub.dev hosted + 4 个包走 gitee fork（2026-12-01）

`plugin/flutter_ui_vendor/` 的 12 条 path override 全部退役，依赖来源分两类：

| 来源 | 包 | 形态 |
|---|---|---|
| **pub.dev hosted（最新稳定版）** | `flutter_markdown_plus` `flutter_easyloading` `intl_phone_number_input` `extended_image` `emoji_picker_flutter` `flutter_slidable` `highlight_text` `flutter_rating_bar` | 上游代码，仍按 legacy `package:flutter/material.dart` 构建（`flutter_slidable` 例外：5.2.0 已迁 `material_ui`） |
| **gitee fork（分支 `leeyi`）** | `wechat_assets_picker` `wechat_camera_picker` `wechat_picker_library` `feedback` | 已迁 `material_ui`/`cupertino_ui`，**并保留 vendor 时期的 mounted/已销毁守卫** |

fork 仓库（包名与仓库名不同，注意 `flutter_` 前缀）：

```yaml
wechat_assets_picker:
  git:
    url: https://gitee.com/imboy-tripartite-deps/flutter_wechat_assets_picker.git
    ref: leeyi
wechat_camera_picker:
  git:
    url: https://gitee.com/imboy-tripartite-deps/flutter_wechat_camera_picker.git
    ref: leeyi
wechat_picker_library:
  git:   # 由 dependency_overrides 固定来源（两个 picker 的共享基础库，必须同源）
    url: https://gitee.com/imboy-tripartite-deps/flutter_wechat_picker_library.git
    ref: leeyi
feedback:
  git:
    url: https://gitee.com/imboy-tripartite-deps/feedback.git
    ref: leeyi
```

> `wechat_picker_library` 必须一起 fork：两个 picker fork 已迁 `material_ui`，
> 若基础库仍是 hosted legacy 版本，公共 API 的 `ThemeData` 类型对不上会直接编译失败。
>
> `flutter_wechat_camera_picker` 上存在 2022 年的旧 `leeyi` 分支（上游 3.5.0），
> 覆盖前已备份为 `leeyi-2022-archive`。

每个 fork 根目录带 `FORK.md`（上游版本、迁移与修复摘要、用法）与 `UPSTREAM.json`
（逐文件改动清单 + 上游归档 SHA-256）。fork 用单一 root commit 承载，不与上游共享历史；
后续升上游的做法是重新对上游打补丁并提交到 `leeyi`。

### LegacyMaterialBridge（宿主侧桥接层，仅服务 8 个 hosted 包）

位置：`lib/component/ui/legacy_material_bridge.dart`，挂在
`MaterialApp.router` 的 `builder` **最外层**（必须在 material_ui 的
`LookupBoundary` 之下；放在 `MaterialApp` 之外无效，实测被边界挡住）。

提供的三样东西：

1. legacy `Theme`（由 App 的 `material_ui.ThemeData` 投影：`primaryColor` 取
   `ui.primaryColor` 原值、`colorScheme` 用 `fromSeed(...).copyWith(...)` 覆盖关键色、
   `textTheme` 直接透传共享的 `TextStyle`、`disabledColor`/`splashColor` 同步）；
2. 透明 legacy `Material`（`MaterialType.transparency`）；
3. legacy `Localizations`，**同时挂两套委托**——material_ui 的
   `GlobalMaterialLocalizations`/`GlobalCupertinoLocalizations`，以及
   `flutter_localizations` 的 legacy `GlobalMaterialLocalizations`/`GlobalWidgetsLocalizations`。
   少挂前两个会让 material_ui 控件反过来丢 `MaterialLocalizations`
   （`Localizations.of` 只认最近一层，会遮蔽整棵子树）。

组件测试若 pump 这 8 个包的控件，也需要用它包裹，并按 legacy 类型断言
（`legacy.TextField` / `legacy.IconButton` / `legacy.SelectableText` 等）。
4 个 fork 包是 `material_ui` 原生，测试按 material_ui 类型断言即可。

### 组件级 legacy 作用域：LegacyMaterialShell

整棵 App 树由 `MaterialApp.builder` 的 `LegacyMaterialBridge` 兜住，但**不能只靠它**：
任何绕过 `builder` 的宿主（单页组件测试、独立弹层、将来把控件搬进新壳）都会立刻
崩在 `No Material widget found ... LookupBoundary`。因此高频复用的 hosted 控件自己
带壳，要求跟着组件走：

| 组件 | 做法 |
|---|---|
| `lib/component/ui/phone_input_mobile.dart` | 外层包 `LegacyMaterialBridge`（插件内部 `TextField` 还要 legacy `MaterialLocalizations`） |
| `lib/component/ui/highlighted_text.dart` | 封装 `highlight_text` 的 `TextHighlight`，外层包 `LegacyMaterialShell`（只建 legacy `Theme` + 透明 `Material`，不挂 `Localizations`） |
| `lib/component/chat/composer_emoji_panel.dart` | 外层包 `LegacyMaterialBridge`（`emoji_picker_flutter` 的 `TabBar`/`TextField` 还要 legacy `MaterialLocalizations`） |

为什么两档：`Localizations` 每个实例都会重新加载本地化委托（含 intl 日期数据），
逐行挂进列表代价明显；`highlight_text` 命中的 `InkWell` 只需要同类型 `Material` 祖先，
用轻量壳即可。`LegacyMaterialShell` 里的 `ThemeData` 投影按源 `ThemeData` 实例做
`Expando` 缓存，避免 `ColorScheme.fromSeed` 在滚动中反复重算。

> 应用代码里禁止直接 `new TextHighlight(...)`，也不要在页面级重复包桥——统一经
> `HighlightedText` / `MobilePhoneInputWidget` 使用。

### 应用侧适配点（随 hosted 化引入）

| 位置 | 适配 |
|---|---|
| `lib/page/chat/widget/chat_input.dart`、`lib/component/chat/composer_emoji_panel.dart` | 枚举名回退到上游 `SCREAMING_CASE`（`ButtonMode.MATERIAL/CUPERTINO`、`Category.SMILEYS`、`RecentTabBehavior.NONE`）；vendor 曾把枚举成员改成 lowerCamel |
| `lib/component/ui/phone_input_mobile.dart` | `inputDecoration` 形参是 legacy 类型，用 `_toLegacyDecoration()` 映射（`BorderSide`/`BorderRadius`/`TextStyle` 属共享类型可透传）；`PhoneInputSelectorType.DIALOG`；外层自带 `LegacyMaterialBridge` |
| `lib/component/ui/highlighted_text.dart` | 新增：`TextHighlight` 的唯一入口，自带 `LegacyMaterialShell` |
| `lib/page/channel/widgets/channel_markdown.dart` | 不再用 `MarkdownStyleSheet.fromTheme`（形参是 legacy `ThemeData`），改为直接构造并补齐原默认排版值 |
| `lib/page/search/message_search_page.dart` | 页面根是 `CupertinoPageScaffold`（不提供 `Material` 祖先），内部用 material_ui `TextField`/`IconButton`：补一层 `Material(type: transparency)`。**这是 Material 拆分后的既有崩溃，与本次依赖来源无关** |

### 与 vendor 时期的差异（需要知道的两点）

1. **崩溃守卫已随 fork 保留**，不再是回退项：`wechat_assets_picker` 4 处、
   `wechat_camera_picker` 2 处、`feedback` 1 处 mounted/已销毁检查均在新 fork 内，
   对应回归用例（`picker_ui_context_test.dart` 的 unmounted 两例）保持启用。
2. **8 个 hosted 包失去了 vendor 时期的分析层修正**（`Color.withOpacity` →
   `withValues`、`State<Widget>` 返回类型、Dart 3.12 私有字段初形参等）。这些不是
   缺陷修复，只是随 Flutter/analyzer 版本演进；升级 Flutter 时需要重新评估，
   届时优先看上游是否已发版。

## 历史记录：vendor 时期统一过的边界 / Retired vendor scope

`plugin/flutter_ui_vendor/` **已整目录删除**（2026-12-01，与 2026-11-28 退役的
submodule 同一条路），12 条 `path:` override 随之全部退役。删除前的每个包均含
`UPSTREAM.json`、原许可证、生产源码及其声明的运行资源；这些记录现在只存在于
git 历史（`git show <sha>:plugin/flutter_ui_vendor/<pkg>`）与 4 个 gitee fork 里。
下表保留的**唯一用途**是：升级某个包时据此判断「上游是否已经修过」，以及复算
fork 补丁范围——它描述的是已删除的副本，不是任何现存依赖。

| 包 | 需要统一的边界 |
|---|---|
| `flutter_markdown_plus` | 主题参数、Markdown 控件及平台文本选择 |
| `flutter_easyloading` | 全局加载与提示层的主题、本地化 |
| `feedback` | 主题参数、编辑器及其内部 Localizations |
| `intl_phone_number_input` | 输入装饰、手机号输入、国家选择与国旗资源 |
| `wechat_assets_picker` | 选择器主题、返回按钮及预览本地化 |
| `wechat_camera_picker` | 拍摄界面主题、返回按钮及预览本地化 |
| `wechat_picker_library` | 两个选择器共同使用的主题、扩展及进度控件 |
| `extended_image` | 预览、滑动退出及图片编辑的主题 |
| `emoji_picker_flutter` | 表情分类 TabBar、搜索输入及插件注册 |
| `flutter_slidable` | 操作按钮及其继承主题 |
| `highlight_text` | 可点击高亮的 InkWell 与 Material 祖先 |
| `flutter_rating_bar` | 评分控件使用的主题颜色 |
| `flyer_chat_audio_message` | 聊天音频组件及错误提示的 ScaffoldMessenger |
| `flyer_chat_video_message` | 聊天视频组件的 UI 类型 |

Flyer 聊天包的来源（与本节无关，留作记录）：全部 Flyer 聊天包与 `cross_cache` 来自
`flutter_chat_ui` 锁定 Git 提交 `62245bd40067d73ddb5bf98d340537cbbe2ae3e7`（fork
gitee.com/imboy-tripartite-deps/flutter_chat_ui，上游 flyerhq/flutter_chat_ui
v2.11.0 之上含 imboy 四笔本地修复）；2026-11-30 起改为 `dependencies` 段的 hosted
精确 pin（A02/FCH-20261130-V3），vendor 副本同步删除。

**当前口径只有两处真源**：`pubspec.yaml` 的声明与真实解析出的 `pubspec.lock`。
改依赖时两者必须同批更新，并跑 `scripts/check_flyer_chat_hosted.py`（它的
`UI_VENDOR_HOSTED` / `UI_VENDOR_GIT` 两张表是本文件的机器可读镜像）。补丁内容
以 fork 仓库内的 `FORK.md` 与 `UPSTREAM.json` 为准，不能把整项适配描述为「仅替换 import」。

## 修改规则 / Maintenance

- **8 个 hosted 包一律不改**：它们没有本地副本，需要行为变化时先去上游提 PR 或等发版；
  确需临时修补就转成第 5 个 fork 并同步更新 `UI_VENDOR_HOSTED` / `UI_VENDOR_GIT` 两张表。
- **4 个 fork 包**：改动提交到 `leeyi` 分支，同时更新该包的 `FORK.md` 与 `UPSTREAM.json`
  （逐文件清单 + 上游归档 SHA-256）；`ref: leeyi` 固定分支、`pubspec.lock` 的
  `resolved-ref` 固定提交，两者都要进同一个提交。
- 保留所有版权与许可证声明；`UPSTREAM.json` 里的哈希只描述上游来源，本地改动后
  不能改写成当前哈希。
- 同步根 `pubspec.yaml` 与真实解析生成的 `pubspec.lock`，然后跑
  `scripts/check_flyer_chat_hosted.py` 与 `test/tooling/test_flyer_chat_hosted_contract.py`。
- 保持原质量门禁、分析设置和基线；分析结果中的类型错误即使被配置为 INFO 也必须修复。

Dependency resolution and runtime validation must use the real declarations in
`pubspec.yaml` / `pubspec.lock`, never a modified copy in the global package cache.

## 上游 PR 跟踪 / Upstream PRs

fork 里的改动分两类：**行为修复**已按「一类改动一个 PR」提交给上游；
**material_ui / cupertino_ui 迁移**不提上游（上游仍按 `package:flutter/material.dart`
写，`flutter/material.dart` 要到 3.50 才弃用，接受迁移等于强制全量用户升 SDK）。

| 上游仓库 | PR | 内容 |
|---|---|---|
| `fluttercandies/flutter_wechat_assets_picker` | [#767](https://github.com/fluttercandies/flutter_wechat_assets_picker/pull/767) | `await` 后 `context.mounted` 守卫（7 处） |
| 同上 | [#768](https://github.com/fluttercandies/flutter_wechat_assets_picker/pull/768) | `Color.withOpacity` → `withValues(alpha:)`（18 处，弃用 API） |
| 同上 | [#769](https://github.com/fluttercandies/flutter_wechat_assets_picker/pull/769) | 隐式 `dynamic` 显式化（`Map<Object?, Object?>`、`Future<void>.delayed`） |
| `fluttercandies/flutter_wechat_camera_picker` | [#334](https://github.com/fluttercandies/flutter_wechat_camera_picker/pull/334) | `mounted` 守卫 + 预览缓存 `finally` 回收（3 处） |
| 同上 | [#335](https://github.com/fluttercandies/flutter_wechat_camera_picker/pull/335) | `catchError` 参数显式类型（4 处） |
| `ueman/feedback` | [#400](https://github.com/ueman/feedback/pull/400) | 提交后 `context.mounted` 守卫（monorepo，路径 `feedback/`） |

`wechat_picker_library` 无独立行为改动（仅随 picker 两件套迁移到 material_ui），不提 PR。

### 回归用例 / Regression tests

两个有行为改动的 PR 已各补一条能真红的用例（先回退修复确认变红，再恢复确认变绿）：

- [#400](https://github.com/ueman/feedback/pull/400)：`feedback/test/feedback_test.dart`
  走真实提交流程，在 200ms 发送延迟未到时用 `pumpWidget(SizedBox())` 卸载整树，
  再推完延迟，断言 `onFeedback` 仍被调用且 `takeException()` 为空。修复前抛
  `Looking up a deactivated widget's ancestor is unsafe`。
- [#334](https://github.com/fluttercandies/flutter_wechat_camera_picker/pull/334)：
  新增 `test/camera_picker_push_to_viewer_test.dart`（该包此前零测试，顺带加
  `flutter_test` dev 依赖 + 传感器通道 mock）。用 `CameraPlatform` 假实现挂载
  picker 后卸载，断言 `pushToViewer` 返回 `null` 不抛异常，且预览文件只在
  `shouldDeletePreviewFile=true` 且未提供 `onEntitySaving` 时才删。修复前抛
  `This widget has been unmounted, so the State no longer has a context`。
- #335 只把 `catchError` 回调参数写成显式类型，运行时行为无差异，不附用例。

同样的用例也进了两个 gitee fork 的 `leeyi` 分支，按 fork 口径改成 `material_ui` 的
`MaterialApp`：legacy `MaterialApp` 供的是 legacy `MaterialLocalizations`，与迁移后
控件要找的不是同一类型，直接跑会断言 `No MaterialLocalizations found`。

为此暴露出一个**此前未被记录的事实：camera fork 单独编译不过**。它依赖 hosted 的
`wechat_picker_library 1.0.7`，那版 `buildTheme()` 返回 `package:flutter/material.dart`
的 `ThemeData`，与本包返回的 `material_ui` `ThemeData` 类型冲突（
`camera_picker.dart:73`）。应用侧一直被 `dependency_overrides` 顶着，所以没暴露。
fork 里新增 `pubspec_overrides.yaml` 把该依赖钉到迁移版 gitee fork，`flutter test`
才能跑。**该 override 只对「以本包为根」的解析生效**，不改变消费方契约——但任何
新的消费方都必须像 imboyapp 一样在自己的 `dependency_overrides` 里钉同一来源。

「新消费方会踩这个坑」已做成机器可检的断言，见下一节。

### 消费方接入检查：picker 三件套必须同源

`scripts/check_flyer_chat_hosted.py` 的 `check_picker_fork_coherence` 断言两个 picker
fork 与它们的类型基座 `wechat_picker_library` 解析到**同一个 fork、同一个 ref**：

| 违规码 | 触发条件 | 后果 |
|---|---|---|
| `UI-PICKER-BASE-FLOATING` | 基础库只剩裸约束（`any`）且没有任何 git 块 | `any` 落到 pub.dev 1.0.7，`camera_picker.dart` 编译失败 |
| `UI-PICKER-FAMILY-URL` | `pubspec.lock` 里某个 picker / 基础库的 git url 不是文档地址 | 同上（`ThemeData` 类型对不上） |
| `UI-PICKER-FAMILY-REF` | `pubspec.lock` 里 ref 不是 `leeyi` | 该 ref 未迁 `material_ui`，重新引入类型分裂 |

关键点是它比别的检查更早一步：`dependency_overrides` 被删掉、基础库在
`dependencies` 里留着 `any` 时，**`pubspec.lock` 仍是旧 git 条目**，`UI-GIT-MISSING`
只说得清「声明不符文档」，说不清「为什么明天 `flutter pub get` 后会编译不过」——
这条检查直接点出 `camera_picker.dart` 与修法。hosted 来源仍归 `UI-LOCK-NOT-GIT` 报，
不重复报。

本机 Flutter 3.50 下 `feedback` 的 3 个 golden 用例是**既存失败**（上游 `master`
同样 3/3 失败，像素对比随渲染版本漂移），与上述改动无关；跑全量时按
`+23 -3` 判定基线。

上游接受后按「回归上游 hosted」一节收口：把这 4 个包从 git 依赖切回 pub.dev，
删除 `UI_VENDOR_GIT` 条目与对应 fork。提 PR 的补丁是从「fork vs 上游发布版」
逐 hunk 分类生成的，`git apply --check` 已在各上游 HEAD 上验过可干净落地。

## 验证 / Validation

使用固定 SDK 解析依赖，然后通过仓库统一执行入口验证。主题回归分别覆盖明暗模式；
本地化回归使用新 Material/Cupertino 委托，直接渲染依赖的真实控件。测试入口包括
手机号国家选择、反馈编辑器、Markdown、加载提示、表情搜索、高亮点击、滑动操作、
评分、选择器返回按钮、预览背景和平台进度控件。还直接验证聊天音视频组件的
错误提示、播放器路由和控制，以及 PhotoView 从加载指示器到真实图片的切换。
反馈编辑器在同一实例内连续切换暗、亮、暗主题，确保保留的 Overlay 不缓存旧配色。

迁移当次（2026-12-01）实测基线：`flutter analyze lib test` 无问题；全量
`flutter test test/unit_test` 为 **12641 通过 / 177 跳过 / 0 失败**；
`scripts/check_flyer_chat_hosted.py` 通过，其契约单测 60 例全绿。改动依赖来源后
请重跑这三项并把新的数字写回本段。

媒体选择器的 host 测试不初始化实际相机或扫描用户相册；这不能替代真机权限、拍摄、
视频和保留安装验收。既有设备、产品和截图执行合同继续生效，未运行的任务不计通过。

Host tests establish type and inherited-context compatibility for the exercised
widgets. Hardware access, permissions, retained installations and platform pixel
acceptance remain separate obligations under the existing execution contracts.

## 回归上游 hosted / Returning to upstream

4 个 fork 的退出条件：上游发版同时满足「已迁 `material_ui`」与「含 vendor 时期的
mounted/已销毁守卫」（对照上节「历史记录：vendor 时期统一过的边界」逐条核对）。
满足后把该包从 `UI_VENDOR_GIT` 移到 `UI_VENDOR_HOSTED`、把 `git:` 声明换成 hosted 约束、
重新解析 lockfile，并跑对应组件回归与全量单测。fork 仓库保留作归档，不删。

不满足就继续挂 fork：不要用未固定的上游分支替代可复现版本，也不要为了「统一来源」
把仍缺守卫的上游版本拉回来。

Drop a fork only after the replacement release both migrated to `material_ui` and
carries the retained mounted/destroyed guards; then re-resolve the lockfile, move
the package between the gate's two tables and re-run its component regressions.

