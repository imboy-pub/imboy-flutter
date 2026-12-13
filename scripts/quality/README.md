# scripts/quality — 静态分析 / 文件行数质量门

## 门总览（三个门，互补不替代）

| 门 | 范围 | 基线 | 状态 |
|---|---|---|---|
| `check_analyzer_ratchet.sh` | **全仓** analyzer | `analyzer_ratchet_baseline.txt`（**零基线**） | APP-02（2026-08-29）新增 |
| `check_file_size_ratchet.sh` | **PR 变更文件** Dart 行数 | base/head 逐文件比较；`file_size_baseline.txt` 仅为历史审计快照 | APP-02（2026-08-29）新增 |
| `check_analyze_increment.sh` | 双体验功能目录（16 前缀） | `analyze_baseline.txt` | 历史门，零基线后自动恒 PASS |

## 1. 全仓 analyzer ratchet 门（check_analyzer_ratchet.sh）

### 背景

APP-02（2026-08-29）把全仓 `flutter analyze` 从 159 条（1 error / 63
warning / 95 info，几乎全在 test/ 与 integration_test/）清零。本门锁定
零基线：基线外**新增 1 条即 FAIL**；基线内条数减少不报错（打印可收紧
提示）。问题指纹 = (severity, 规则代码, 文件) + 条数，**不记行号**。

数据源：`dart analyze --format=machine`（`flutter analyze` 无 `--format`
参数；两者共用同一 `analysis_options.yaml` 与 analyzer 语义）。

### 用法

```bash
bash scripts/quality/check_analyzer_ratchet.sh                     # 检查（CI/pre-push 用）
bash scripts/quality/check_analyzer_ratchet.sh --update-baseline   # 有意变更后重采基线
```

退出码：0 PASS / 1 FAIL（基线外新增或超量）/ 2 BLOCKED（dart 不可用、
依赖未装、analyze 异常、基线缺失）/ 64 参数错误。

### 接线

- CI：`.github/workflows/quality.yml` flutter-analyze job 的
  `Analyzer ratchet gate (whole-repo, zero baseline)` step；
- lefthook pre-push `dart-analyze-full`（原 `dart analyze lib`，零基线后
  升级为全仓指纹级）。

### 何时重采基线

- 升级 Flutter / analyzer 或调整 `analysis_options.yaml` 导致条目漂移；
- 有意接受新问题（必须与引发变更的代码**同一提交** review，防借基线
  掩盖新增债务）。

## 2. 文件行数 ratchet 门（check_file_size_ratchet.sh）

### 规则

分级阈值：生产 Dart 源码 **1200 行**；`test/` 与 `integration_test/` 下的测试源码 **2000 行**。行数仅作为复杂度信号，不能替代职责、依赖、状态复杂度评审。

PR 门禁对比检出的测试合并提交及其第一父提交，按合并后的文件行数检测新增债务。

1. 新增文件超过其类别阈值 → FAIL；
2. 已存在且超限的文件继续增长 → FAIL。例外：`ceiling_for()` 点名的既有文件可增长到其显式上限，超过上限才 FAIL（2026-12-13 属主决定放宽；上限按文件逐个登记，新文件不适用）；
3. 已存在的超限文件持平或减少 → PASS，即使尚未降到阈值以内；
4. Git 识别出的同档重命名承继旧文件行数；复制、跨档移动或从排除范围移入按目标新文件处理。
5. 未修改的历史超限文件不阻断当前 PR，不要求一次性清理历史债务。

范围：PR 变更中的手写 `*.dart`；测试路径为 `test/` 与 `integration_test/`；排除 codegen（`.g/.freezed/.gr/.pb*`）、`plugin/**`（保留区）、`build/`、`.dart_tool/`。

`file_size_baseline.txt` 保留为旧统一 800 行策略的历史快照，不再参与当前门禁，也不应通过重采样来影响 PR 结果。
边界回归测试覆盖生产 1200/1201、Unit Test 2000/2001、Integration Test 2000/2001、历史超限文件增长/缩减，以及点名上限文件的到顶/越顶与新文件不适用。

### 用法

```bash
bash scripts/quality/check_file_size_ratchet.sh --base <base-sha> --head <head-sha>
bash test/scripts/file_size_ratchet_test.sh
```

退出码：0 PASS / 1 超限或增长 / 2 BLOCKED（Git revision 或 diff 不可用）/ 64 参数错误。CI 接线：quality.yml 的 File size ratchet gate step，核验 PR 事件中 base/head 与测试合并提交的两个父节点一致。Push 使用事件 before 与当前 checkout；定时或手动运行比较当前提交与第一父。Git diff 与任一 blob 读取失败会阻断。

## 3. 双体验功能目录增量门（check_analyze_increment.sh，历史门）

### 目的（历史背景）

建立时全仓存在约 165 项历史问题（绝大多数 info 级，集中于 test/ 与
integration_test/）。方针是**不清存量债、只拦新增**：双体验（dual-exp）
功能目录内出现**新增**的分析问题即失败。问题身份 = (文件路径, 规则代码)
+ 该组合的条数；不记行号。

APP-02 清零后，功能目录内已无存量条目，本门自动恒 PASS，保留作为双体验
目录的**专项声明式防线**（基线独立于全仓门，若未来有人借全仓门重采基线
放水，本门仍按自己的基线拦双体验目录）。

### 用法

```bash
bash scripts/quality/check_analyze_increment.sh                    # 增量检查
bash scripts/quality/check_analyze_increment.sh --update-baseline  # 有意变更后重采基线
```

退出码契约（对齐 `scripts/run_sqlite_migration_gate.sh`）：0 PASS（条数
较基线减少不失败，仅提示收紧）/ 1 FAIL（基线外 / 超量组合）/ 2 BLOCKED
（flutter 不可用 / analyze 未正常完成 / 基线缺失）/ 64 参数错误。

脚本内部跑 `flutter analyze --no-pub ...`（全仓一次，约 15~60s），再过滤
到功能目录与基线比对。`--no-pub` 是刻意的：门绝不在隐式执行
`flutter pub get`，避免重写 `pubspec.lock`。

### 功能目录清单（16 个前缀）

由双体验合并范围 `git diff --name-only f60a9338..c72ab6b5` 的 lib/ 路径
归纳，固化在脚本的 `FEATURE_PATHS` 数组中。采用**目录级前缀**：目录下新增
文件自动纳入门内。`lib/i18n/`（slang 生成物）不入门。

- `lib/config/`（路由 / 常量 / 初始化）
- `lib/page/channel/`、`lib/page/chat/`、`lib/page/chat_shell/`（双体验 · 移动壳）
- `lib/page/group/`、`lib/page/passport/`、`lib/page/personal_info/`
- `lib/page/scanner/`、`lib/page/search/`、`lib/page/settings/`、`lib/page/wallet/`
- `lib/page/workspace/`（工作台 + 项目，双体验核心）、`lib/page/workspace_shell/`
- `lib/service/`（SQLite 迁移 / 快照 / 契约等）
- `lib/store/api/`、`lib/store/model/`（workspace / project 的 model 与 api）

## 与其它门的关系

| 门 | 粒度 | 关系 |
|---|---|---|
| lefthook pre-commit `dart-analyze` | staged 的 lib/**/*.dart 单文件 | 快速反馈，覆盖不到未 staged / 跨文件影响 |
| lefthook pre-push `dart-analyze-full` | 全仓指纹级 ratchet（= 门 1） | 零基线后由 `dart analyze lib` 升级而来 |
| `.github/workflows/quality.yml` flutter-analyze | 全仓 severity 级 ratchet（errors=0 / warnings<=830 / infos<=703） | 只看总数不看位置的粗粒度兜底；指纹级零基线由门 1 把关 |

全仓门**不挂 pre-commit**：全量 analyze 单跑 10~60s，挂钩会拖慢所有提交；
pre-commit 已有 staged 文件级快速反馈，全仓门放 pre-push 与 CI。

## 基线文件清单（均脚本生成，勿手改）

| 基线 | 生成命令 |
|---|---|
| `analyzer_ratchet_baseline.txt` | `bash scripts/quality/check_analyzer_ratchet.sh --update-baseline` |
| `file_size_baseline.txt` | 历史快照，当前文件行数门禁直接读取两个 Git 提交 |
| `analyze_baseline.txt` | `bash scripts/quality/check_analyze_increment.sh --update-baseline` |

重采基线必须与引发变更的代码**同一个提交** review，防止借基线掩盖新增问题。

## 4. Riverpod runtime resource release (APP-01)

The declaration ratchet `tool/check_riverpod_lifecycle.dart` only records whether
generated Riverpod declarations make the `keepAlive` decision explicit. It is
not evidence that a resource is actually released.

Runtime acceptance is a separate executable test layer:

- `test/unit_test/tooling/riverpod_runtime_resource_release_test.dart`
  exercises the production `MessageScrollManager` provider and asserts its
  real highlight `Timer` is gone after its owning `ProviderContainer` is
  disposed.
- The same suite contains negative controls proving that a deliberately
  unowned timer is detected and that a cancelled stream subscription no
  longer delivers events.
- CI runs this suite as a separate step immediately after the declaration
  ratchet. A green declaration ratchet must never be reported as runtime
  resource-release PASS.

Current evidence boundary:

| Resource family | Runtime evidence in this change | Status |
|---|---|---|
| Timer | Production MessageScrollManager highlight timer + leak negative control | Test added; CI not yet run |
| StreamSubscription | Controlled stream cancellation delivery assertion | Test added; CI not yet run |
| Text/scroll/photo controllers | No production-provider disposal assertion added | BLOCKED |
| Socket / LiveKit Room / AudioPlayer | No native/plugin-backed close/dispose assertion added | BLOCKED |
| Account/session-scoped callbacks and late writes | No production account-switch race assertion added | BLOCKED |

Do not promote APP-01 to fully accepted while any applicable resource family
remains BLOCKED. Extend the matrix with the owning production provider, the
observable release oracle, a positive case, a deliberate missing-cleanup
negative case, repeated cleanup, and stale-session/late-callback coverage.
Platform/plugin paths that cannot run on the CI host remain BLOCKED rather than
being inferred from a mock-only test.

Canonical command:

```bash
flutter test test/unit_test/tooling/riverpod_runtime_resource_release_test.dart
```
