> [imboy.pub 根目录](../CLAUDE.md) > **imboyapp（Flutter 移动端）**

# ImBoy App - 架构文档 / Architecture Document

> 最后更新 / Last updated：2026-12-02（校准 schema v41；Dio/slang、Dart 与统一收件箱说明沿用原版本）| Flutter 客户端 | 双语文档规则见根级 [CLAUDE.md](../CLAUDE.md)；三端术语以后端仓 `docs/glossary.md` 为准

---

## 必读设计规范

**所有 UI 代码必须先阅读 [`./DESIGN.md`](./DESIGN.md)（第 13 章 For Coding Agents）。**

| 约束 | 规则 |
|------|------|
| 品牌蓝 | `#2474E5` (`AppColors.primary`) — Logo、Tab 选中、主按钮、发送气泡 |
| iOS 蓝 | `#007AFF` (`AppColors.iosBlue`) — 链接、Nav 文字按钮、取消按钮 |
| 破坏性操作 | 必须用 `iosRed` (`#FF3B30`) |
| 触达区/padding/圆角 | ≥ 44×44pt；页面水平 padding 16pt；聊天气泡圆角 20pt（发送 `brand`、接收 `surface`） |
| 禁止硬编码 | 颜色/间距/字号必须通过 `AppColors` / `AppSpacing` / `FontSizeType` Token |
| 暗色模式 | 查 DESIGN.md §10.2 浅→暗映射表 |

---

## 技术栈

| 层级 | 技术 |
|------|------|
| 框架 | Flutter 3.50.0 / Dart 3.13+；Material、Cupertino 使用独立 UI 包 |
| 状态管理 | Riverpod（100% 迁移完成，0 GetX） |
| 路由 | go_router |
| 本地数据库 | SQLite (sqflite 2.4+ + SQLCipher)，当前 schema v41（v38 FTS 草稿未注册；manifest 单一真源） |
| 网络 | Dio 5.11 |
| 实时通讯 | WebSocket + WebRTC |
| 国际化 | slang ^4.19.2，默认语言 zh-CN |
| 架构模式 | MVVM + Repository |

应用 UI 与本地化统一使用 `package:material_ui/material_ui.dart` 和
`package:cupertino_ui/cupertino_ui.dart`；基础 Widget、动画、foundation 仍使用 Flutter SDK。
尚未迁移的第三方 UI 包使用固定来源的本地适配，见
[Flutter UI 依赖迁移](docs/dependencies/flutter-ui-migration.md)。新旧同名 UI 类型不能混用。

---

## 目录结构

```
lib/
├── page/          # 页面层（路由页面）→ lib/page/CLAUDE.md
├── component/     # 可复用组件层   → lib/component/CLAUDE.md
├── service/       # 核心业务服务   → lib/service/CLAUDE.md
├── store/         # 数据层 (Repo/Api/Model) → lib/store/CLAUDE.md
├── theme/         # 主题系统       → lib/theme/CLAUDE.md
├── app_core/      # 应用核心（feature_flags / routing）
├── plugins/       # 插件体系（builtin / contracts / registry）
├── modules/       # DDD 功能模块（messaging / social_graph / group_collab 等）
├── config/        # 配置与路由
├── utils/         # 工具类
└── i18n/          # slang 生成物（*.g.dart），勿手动修改
assets/i18n/       # 国际化源文件 <locale>/<namespace>.i18n.yaml（先改这里）
assets/migrations/ # SQLite 迁移脚本
test/              # 测试根目录 → test/CLAUDE.md（各业务目录由统一执行合同归属；auto_test 保留页面需求规格；test_driver 为驱动）
integration_test/  # 端到端测试（需真机/桌面设备）—— 刻意留在根，勿移入 test/
plugin/            # 插件源码（勿动 plugin/r_upgrade）
scripts/           # 稳定 CLI 入口与内部实现 → scripts/README.md、scripts/AGENTS.md
```

> 脚本归属、目录白名单、测试隔离及 AI 修改约束以 [`scripts/AGENTS.md`](./scripts/AGENTS.md) 为准；脚本导航见 [`scripts/README.md`](./scripts/README.md)。
>
> ⚠️ `integration_test/` 必须留在仓库根：`flutter test` 不带路径会递归扫 `test/`，
> 把需要设备的端到端测试扫进去会在无设备环境必然失败。详见 [test/CLAUDE.md](./test/CLAUDE.md)。

**保留区（禁止修改）**：`ios/*`、`macos/*`、`plugin/r_upgrade`

---

## 架构规则

### 资源 URL 授权（CRITICAL）

所有附件 URL（图片/视频/音频/文件）必须经 `AssetsService.viewUrl` 重新授权（有效期 3600s）。

| 正确用法 | 说明 |
|---------|------|
| `cachedImageProvider(url, w: 400)` / `dynamicAvatar(url)` / `Avatar` 组件 | 内部已调用 `AssetsService.viewUrl`，无需额外处理 |
| `IMBoyCacheManager().getSingleFile(url)` | 内部自动重授权 |

**禁止直接使用**：`Image.network(url)`、`CachedNetworkImage(url)`、`Dio().get(url)`

### MessageModel.id 类型

`MessageModel.id` 为 `String`，默认使用 Xid base32hex；协商 Journal 文本合同后可带服务端预留前缀。重试不得重命名 ID，禁止用 `int.tryParse`。详见 [Journal 客户端合同](docs/reference/message-journal.md)。

Message IDs are strings: a default Xid or a negotiated Journal-prefixed Xid. Preserve retry identity; never parse IDs as integers.

### SQLite 版本

当前 `_dbVersion = 41`（以 `lib/service/sqlite.dart` 为准；v41 = 附件恢复来源；v40 = 保存正文的普通消息 FTS 索引与一次性修复，继续由 repository 维护；v39 的本机频道显示偏好保留，v38 为未注册的 FTS 触发器草稿）。
**迁移唯一真源是 `lib/service/migrations/manifest_all.dart` 的类型化清单**（2026-08-27 起）：
assets/migrations/*.sql 与 embedded 常量都是生成物。改迁移必须改 manifest 后跑
`dart run tool/generate_sqlite_migrations.dart --check`；统一测试门
`bash scripts/run_sqlite_migration_gate.sh --local`。

---

## 常用命令

> 基础命令见 [README.md](./README.md)。发布专用命令：

```bash
flutter pub run build_runner build  # 生成代码（Provider、JSON 序列化等）
flutter build apk --flavor standard # Android 发布构建；白标 flavor（standard/gzCustomer）引入后必传 --flavor（详见 docs/build-and-release.md）
flutter build ios                   # iOS 发布构建（iOS 无 flavor scheme，不带 --flavor）
```

环境配置：dev / pro / local 分别对应 `lib/config/env_dev.dart` / `env_pro.dart` / `env_local.dart`。

### 开发规则

- **Android 调试必须使用真机**，禁止用模拟器做功能验证。
- 真机出现「配置解密失败」或 `initConfigDecryptFailed` 时先核对 `/api/v1/init`。在 `APP_ENV=local` 下，`SOLIDIFIED_KEY_OVERRIDE` 和 `SOLIDIFIED_KEY_IV_OVERRIDE` 应与本轮隔离节点的 `IMBOY_SOLIDIFIED_KEY` 和 `IMBOY_SOLIDIFIED_KEY_IV` 分别一致。重新构建独立 QA 包，禁止清数据、记录密钥或关闭校验。详见[后端工程守则 §8](../imboy/docs/engineering/engineering-guardrails.md#qa-init-decryption)。
- 文件大小统一门禁：生产 Dart 源码最多 **1200 行**，`test/` 与 `integration_test/` 测试源码最多 **2000 行**；CI 比较测试合并提交与其第一父提交中的变更文件，新超限文件阻断、历史超限文件不得再增长。细则与本地验证命令见 [scripts/quality/README.md](./scripts/quality/README.md)。
- 后端代码位于 `../imboy/`（Erlang/OTP 28+）。

---

## 国际化

- 权威源文件：`assets/i18n/<locale>/<namespace>.i18n.yaml`，zh-CN 为基准语言（base_locale），共 10 个语言。
- 生成物在 `lib/i18n/`（*.g.dart），勿手动修改。
- 新增翻译：在 `assets/i18n/zh-CN/<namespace>.i18n.yaml` 添加键 → `dart run slang` → 同步其他语言文件。

---

## 模块索引

| 模块路径 | 职责 | 文档 |
|---------|------|------|
| `lib/page/` | 所有页面视图和路由 | [page/CLAUDE.md](./lib/page/CLAUDE.md) |
| `lib/component/` | 可复用组件和工具类 | [component/CLAUDE.md](./lib/component/CLAUDE.md) |
| `lib/service/` | WebSocket、消息、数据库服务 | [service/CLAUDE.md](./lib/service/CLAUDE.md) |
| `lib/store/` | Repository、Api、Model | [store/CLAUDE.md](./lib/store/CLAUDE.md) |
| `lib/theme/` | 主题管理和样式系统 | [theme/CLAUDE.md](./lib/theme/CLAUDE.md) |
| `lib/app_core/` | feature_flags 功能开关 / routing 路由配置与守卫 | — |
| `lib/plugins/` | builtin 内置插件 / contracts 接口契约 / registry 注册表 | — |
| `lib/modules/messaging/` | 消息（充血领域 + 四层架构） | [messaging/CLAUDE.md](./lib/modules/messaging/CLAUDE.md) |
| `lib/modules/social_graph/` | 好友关系与社交图谱 | — |
| `lib/modules/group_collab/` | 群组协作（任务/投票/日程/群发现） | — |
| `lib/modules/channel_content/` | 频道内容订阅（含频道发现分类/排序） | — |
| `lib/modules/moment_social/` | 朋友圈与动态 | — |
| `lib/modules/identity/` | 身份认证与账户 | — |
| `lib/modules/security_privacy/` | 安全与隐私（E2EE/DND） | — |
| `lib/modules/ops_governance/` | 运营治理（举报/审核） | — |
| `lib/modules/organization/` | 组织（租户）：成员/邀请/部门/默认工作区 | — |
| `lib/modules/enterprise/` | 企业托管消息（联系人/会话/资产，本地 sqflite store） | — |
| `lib/modules/customer_service/` | 客服坐席工作台（入口闸/会话状态机/队列） | — |

---

## 测试原则

- Widget 测试用 `ProviderScope` 包裹组件；单元测试直接测业务逻辑，不依赖 UI 层。
- 纯函数契约测试 + SQLite ffi in-memory 测试优先。
- 基线：`dart analyze lib` 应保持 **零 issues**（error / warning / info）。**以实跑为准**，勿凭本文档断言——基线会随新代码漂移。

---

## 自动化 E2E 测试

> 详见 [integration_test/README.md](./integration_test/README.md)

### 方案定位（2026-07-29 决策）

| 方案 | 工具 | 定位 | 状态 |
|------|------|------|------|
| **integration_test** | Flutter 官方 | 底座，进程内、`Key` 可直接用 | ✅ 现役 |
| **Patrol** | LeanCode | 原生权限/通知/WebView 专项 | Android 专项入口，按实际环境执行 |
| **mobile-mcp** | Claude Code MCP | 探索验证、故障复现、AI 辅助 | ✅ 可用（Android） |
| ~~Maestro YAML~~ | — | — | ❌ 已删除 |

- **删 Maestro 原因**：Flutter 的 `Key()` 不接入 accessibility bridge，Maestro 只能匹配 `Semantics(identifier:)`；本仓 83 个字面量 `Key('...')`、0 个 `Semantics`，51 个 flow 从来没工作过。
- **iOS 受阻**：`ios/Runner.xcodeproj` 仅真机（`SUPPORTED_PLATFORMS = iphoneos`）且 `ios/*` 为保留区，同样卡住 Patrol iOS 接入；Android 侧不受影响，先落地 Android。

### 统一执行入口

完整规则见 [docs/testing/execution.md](./docs/testing/execution.md)。
先 `python3 scripts/auto_test.py execution-plan --profile full` 查看矩阵；
PR 用 `bash scripts/run_test_suite.sh --profile pr --platform <linux|macos>` 验证本机分片。
完整回归用 `--profile full`，对账所有平台、产品及角色；设备/后端只使用隔离环境和合成账号。
旧 `all_tests.dart` 聚合入口不代表全量。

### Patrol 接入路线（待执行）

Patrol 是 integration_test 的**超集**——现有 24 个测试文件与 83 个 `Key` 可直接沿用，额外获得原生权限弹窗、通知、WebView、生物识别的操作能力。步骤：加 `patrol` 依赖 + Android androidTest 接入 → 迁 smoke 用例（验证华为 EMUI 权限弹窗）→ 可选接 `patrol_mcp`（AI 驱动，产物仍是可提交、可重放的 Dart 测试）→ iOS 待 `ios/*` 保留区解禁。

**分工原则**：AI（mobile-mcp / patrol_mcp）负责探索、生成、诊断；**发版门禁只认可提交、可重复执行的 Dart 测试**——agent 的概率性操作不作为唯一回归依据。

## 工程交付边界 / Engineering delivery boundaries

代码优先复用，保持简洁，避免无需求抽象、重复实现、调试残留和假通过。优先更新权威文档，完成总结放对话，不为每次测试或讨论生成报告。临时日志、截图、覆盖率、缓存、数据和调试脚本默认不提交；必要的脱敏 fixtures、回归测试、生成物、验收证据按项目要求保留。禁止提交秘密或真实用户数据。

开发阶段定向验证，最终集成候选统一执行适用全量检查；不跳过强制门禁，证据失效必须重验。测试/文档可选不代表免验证。仅在任务授权 commit 时提交，push/合并/部署另按授权；一次提交是完整可评审可回滚的功能或 fix，捆绑必要测试/迁移/文档，独立 docs/test/refactor 可单独提交。不按每步或每个小测试提交。审查 diff、明确路径/块暂存、审查最终暂存区，禁止盲目 git add . 或 -A。保护既有 WIP，多 agent 由主集成者控制共享分支提交，不绕过 hooks/CI。

Keep code simple and reuse existing capabilities. Update authoritative docs; summarize in conversation instead of creating routine reports. Exclude temporary artifacts, but retain required sanitized fixtures, regression tests, generated deliverables and acceptance evidence. Never commit secrets or real user data. Use focused validation during development and applicable full gates on the final integration candidate; revalidate stale evidence. Commit only when authorized, with one reviewable, reversible logical change; review explicit staging and preserve existing WIP. The integrator controls shared-branch commits. Do not bypass hooks or CI.
