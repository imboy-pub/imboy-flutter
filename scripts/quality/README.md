# scripts/quality — 静态分析 / 文件行数质量门

## 门总览（三个门，互补不替代）

| 门 | 范围 | 基线 | 状态 |
|---|---|---|---|
| `check_analyzer_ratchet.sh` | **全仓** analyzer | `analyzer_ratchet_baseline.txt`（**零基线**） | APP-02（2026-08-29）新增 |
| `check_file_size_ratchet.sh` | **PR 变更文件** Dart 行数 | base/head 逐文件比较；`file_size_baseline.txt` 仅为历史审计快照 | APP-02（2026-08-29）新增 |
| `check_analyze_increment.sh` | 双体验功能目录（16 前缀） | `analyze_baseline.txt` | 历史门，零基线后自动恒 PASS |
| `ci_gen_env.sh --check-riverpod` | **Riverpod 生成产物** vs 生成器输出 | 无基线（字节级生成即比较） | NEW-10（2026-12-15）新增，详见下文专章 |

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

## Riverpod 产物漂移门（ci_gen_env.sh --check-riverpod，NEW-10，2026-12-15）

### 背景与洞

审计基线 afeeb327d 实证：63 个 Riverpod 生成 .g.dart（71 个内容 Hash）中
**7 处 Hash 为旧值**（channel / chat / p2p_call_screen / conversation /
group_announcement / launch_chat / profile 七个 provider），根因是旧
`ci_gen_env.sh` 在 CI 里生成后无条件 `git restore` 全部已跟踪 Dart 生成物
——生成器输出（新 Hash）永远被还原为库中旧值，漂移在 CI 不可见、无人提交。
两轮 clean→生成字节级一致（manifest+patch 三重 IDENTICAL，证据
`~/imboy-new10-riverpod-evidence-20261215/`）证明生成器确定性成立，漂移
判定语义 = 生成前已跟踪内容 vs 生成器输出。

### 机制（同一次生成，不增加第二次完整生成）

`--check-riverpod` 在原 Materialize 流程内插三步：**生成前 snapshot**
（已跟踪产物按内容特征 `_$xxxHash()` 识别，与文件名无关，天然覆盖 11 个
非 `_provider` 后缀产物；envied 产物被 gitignore、slang 产物无此特征，
均自然排除）→ **原有一次生成**（且清 build_runner 增量缓存——增量跳过
会掩盖手改产物，负例实证）→ **任何 git restore 之前分类比较**。六类漂移
任一非零即退出 1 并逐条指出路径：

| 类别 | 判定 | 修复方式 |
|---|---|---|
| stale | snapshot ≠ 生成器输出（如手填/旧 Hash） | 本地 `flutter pub run build_runner build` 后随代码提交产物，**禁止手填 Hash** |
| missing | 行首 `@riverpod/@Riverpod` 注解源（含 part 链 owner 归属，如 channel_detail_provider.dart → channel_provider.dart）无产物 | 同上 |
| 漏提交 | 产物在工作树但未 `git add` | 提交产物 |
| 被忽略产物 | 产物命中 `.gitignore`（Riverpod 产物必须入库） | 修 `.gitignore` |
| part owner 孤儿 | 产物无对应 `part` 声明 | 清理孤儿或补声明 |
| generate_for 漏登记 | 产物源不在 `build.yaml` | 补登记 |

只做字节级产物比较，**不复制生成算法**；无脏树预检（脏树下负例仍实际
生成后判定，`test_dirty_tree_does_not_short_circuit` 锁定该合同）。

### 用法与接线

```bash
bash .github/scripts/ci_gen_env.sh --check-riverpod   # 本地（同 CI 入口）
python3 -m unittest test.tooling.test_ci_gen_env_riverpod -v  # 10 场景
```

- CI：quality.yml flutter-analyze 的 Materialize step（`--check-riverpod`）；
  Materialize 前独立 `Assert clean working tree` step；`pub get` 带
  `--enforce-lockfile`。
- Impact 增量接线（NEW-10 同步收紧）：`scripts/ci/impact_analysis.py` 的
  flutter `codegen` 触发面显式纳入校验入口 `.github/scripts/ci_gen_env.sh`
  （产物/配置/锁既有 patterns 覆盖；锁文件变更仍强制 full suite 不放宽）；
  **未知路径与缺/坏 base（force-push 删除、schedule/dispatch 的
  base==head 空 diff）一律 `full_suite_required=true`**，不再产出空报告。
  ci-impact.yml 本身仍为 report-only（报 artifact），但 NEW-10 的 blocking
  门（Materialize `--check-riverpod`）不依赖该分类，PR 恒执行。
- 退出码：0 PASS / 1 漂移（明细路径）/ 64 参数错误。
- **GitCode 覆盖状态：未覆盖**。本仓主推 gitcode，`.github/workflows/`
  在 gitcode 不触发；`.gitcode/workflows/quality.yml`（远端唯一门）仅跑
  analyzer ratchet，不含 build_runner 生成 → NEW-10 漂移门当前仅在
  GitHub Actions 侧生效，gitcode 侧由本地 pre-push 纪律承担。接入
  gitcode 门需在该 workflow 增 pub get + build_runner 腿，待属主拍板。

### Backend PRD NEW-10 对接（generated-code-provenance.yml 拟定接线）

PRD（imboy 仓 docs/design/engineering-rules-v2/PRD.md §NEW-10）三项验收
在 Flutter 侧的真实接线，供 backend 侧清单文件（拟议
`generated-code-provenance.yml`）登记 Flutter 条目时引用：

- **Inventory of families / source-of-truth pairs**：Riverpod 家族 =
  63 个产物 ↔ build.yaml generate_for 源（含 part owner 归属）；inventory
  不另建静态清单文件，由 `build.yaml` generate_for + 注解扫描在检查时
  动态推导（防清单与配置双源漂移）；envied（gitignore）与 slang
  （lib/i18n）家族各有独立门，不混入本门。
- **CI drift checks for high-risk family**：quality.yml Materialize
  `--check-riverpod`（stale 即 drift）；generator 版本与输入经
  `pubspec.lock` + `--enforce-lockfile` 钉死。
- **Tests prove deliberate mutation is detected**：
  `test/tooling/test_ci_gen_env_riverpod.py`（篡改 Hash → 实际生成后
  FAIL；脏树不提前退出；六类负例各一）。
- 拟定修改文本（backend PRD/条目）：「Flutter 侧 NEW-10 以
  ci_gen_env.sh --check-riverpod 落地，inventory 动态推导于 build.yaml
  generate_for；GitCode 远端门未覆盖（仅 GitHub Actions）；evidence =
  ~/imboy-new10-riverpod-evidence-20261215/。」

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

## 5. APP reliability rule records (APP-01..08)

Machine-readable records for the backend Rule Registry
(`imboy/docs/reference/engineering/rule-registry.yml`), schema per
engineering-rules-v2 PRD §3. Authority for every record below:
`imboy` repo `docs/design/engineering-rules-v2/PRD.md` §6 (APP-01..08,
2026-12-08 baseline). Records added 2026-12-14 (issue imboy#189
APP-RELIABILITY); evidence reflects this branch's local runs — the new
gates have **not yet run in CI** until the branch lands, and that is
stated per record instead of being implied.

Host-level coverage (runs on ubuntu runners / `flutter test` on a dev
host) and device-level coverage (physical device, native plugin, real
network flap) are listed separately. A device-level gap is recorded as
NOT RUN, never as host-passing-by-inference.

### APP-01 — Provider lifecycle and resource release (P1)

- Owner: imboy-flutter maintainers
- Authority: PRD §6 APP-01 (link above)
- Scope: `lib/**` Riverpod providers/notifiers holding subscriptions,
  timers, streams, controllers, sockets; `tool/check_riverpod_lifecycle.dart`;
  `test/unit_test/tooling/riverpod_runtime_resource_release_*.dart`
- Enforcement: ci_blocking
- Entry point:
  `.github/workflows/quality.yml` → job `flutter-analyze` → steps
  `Riverpod lifecycle ratchet` (`dart run tool/check_riverpod_lifecycle.dart`)
  and `Riverpod runtime resource release tests` (runs
  `riverpod_runtime_resource_release_test.dart` +
  `riverpod_runtime_resource_release_matrix_test.dart`);
  also covered by ci.yml `PR tests (linux/macos, unit)` matrix leg.
- Tests: declaration ratchet (keepAlive decision explicit) + runtime
  release oracle with negative controls. Host-covered resource families:
  Timer (MessageScrollManager highlight), StreamSubscription
  (momentNotify unread), StreamController + bus subscription
  (webSocketStatusProvider), ValueNotifier listener
  (featureRevisionProvider) — each asserts release after container
  dispose AND a late-write/re-delivery negative that must throw on a
  leaked implementation (closed controller add → StateError; disposed
  notifier/ref → UnmountedRefException).
- Evidence: matrix test 3/3 PASS locally on this branch (2026-12-14);
  CI run pending until branch merge. Native/plugin-backed families
  (LiveKit Room, AudioPlayer, platform sockets) remain NOT RUN on the
  CI host — see §4 boundary table.
- Exceptions: none beyond the §4 BLOCKED families.
- Review trigger: Riverpod major upgrade; new keepAlive resource family;
  account/session generation contract change.

### APP-02 — WebSocket reconnect idempotency (P0 messaging)

- Owner: imboy-flutter maintainers
- Authority: PRD §6 APP-02
- Scope: `lib/service/websocket.dart` (+ reconnect/backoff/lease
  seams), `test/unit_test/service/websocket_*.dart`, `ws_*.dart`
- Enforcement: ci_blocking
- Entry point: NEW `.github/workflows/quality.yml` → job
  `messaging-reliability-gate` (display name
  "Messaging reliability gate (APP-02/APP-08)"; workflow_call, runs on
  every ci.yml `quality-gates` invocation and manual dispatch) with an
  explicit auditable 33-file P0 list; plus the new
  `test/unit_test/service/websocket_reconnect_idempotency_test.dart`.
- Tests: single-flight merge of concurrent connect requests while a
  handshake is in flight (loopback real WebSocket + FakeAsync);
  5 disconnect→reconnect cycles assert exactly one new Upgrade request,
  one reconnect schedule and one status-callback fire per cycle;
  cancelled reconnect produces no late connection; same-callback
  registration is deduplicated with an oracle-sensitivity negative
  (deliberate duplicate wrappers make the assertion fail); repeated
  init does not duplicate the send-request subscription (one event →
  one outbound frame).
- Evidence: idempotency test 4/4 PASS locally on this branch;
  CI run pending until branch merge. Real-network flap / airplane-mode
  and multi-account device paths NOT RUN (device).
- Exceptions: none.
- Review trigger: backend WS close-code contract change
  (`classifyCloseDisposition`); reconnect scheduling redesign; suite
  layout change requiring the gate's file list to move.

### APP-03 — Local DB migration compatibility (P0)

- Owner: imboy-flutter maintainers
- Authority: PRD §6 APP-03
- Scope: `lib/service/sqlite*.dart`, migration manifests,
  `scripts/run_sqlite_migration_gate.sh`
- Enforcement: ci_blocking
- Entry point: `.github/workflows/quality.yml` → job `sqlite-migration-gate`
  (pre-existing, unchanged by this branch); ci.yml matrix `sqlite-ffi` suite.
- Tests: manifest-driven upgrade/downgrade matrix, failure injection,
  reopen, snapshot/restore (see `scripts/run_sqlite_migration_gate.sh --help`).
- Evidence: pre-existing gate green on main; not re-run locally in this
  change (no migration code touched).
- Exceptions: none.
- Review trigger: schema v bump; drift/embedded SQL output change.

### APP-04 — E2EE cross-device compatibility (P0 security)

- Owner: imboy-flutter maintainers
- Authority: PRD §6 APP-04
- Scope: `lib/service/e2ee/**`, `test/unit_test/service/e2ee/**`
- Enforcement: ci_blocking for the host protocol leg; cross-device legs
  remain review_required (NOT RUN without qualified devices).
- Entry point: NEW `.github/workflows/quality.yml` → job
  `e2ee-reliability-gate` (display name "E2EE reliability gate (APP-04)")
  running `flutter test test/unit_test/service/e2ee/` on ubuntu with the
  vodozemac host FFI built by `.github/scripts/ci_build_vod.sh`
  (same setup as the ci.yml `crypto-ffi` matrix leg:
  `pub get` → `ci_gen_env.sh` → `ci_build_vod.sh`); plus the existing
  ci.yml `PR tests (platform, crypto-ffi)` matrix leg.
- Tests: olm/megolm protocol, PFS/ratchet, replay counters, malformed
  ciphertext taxonomy, outbox fail-closed, trust/safety-number,
  protected-frame v3 roundtrip (~100 files in the directory).
- Evidence: directory runs locally on the host leg only when the
  vodozemac native library is built (documented below); CI run pending
  until branch merge. Real cross-device interop (iOS/Android device
  pairs, keychain purge, backup restore on device) NOT RUN in this
  change.
- Exceptions: host leg cannot execute plugin/keychain-backed paths.
- Review trigger: vodozemac/flutter_vodozemac upgrade; protocol suite
  change; device-pair harness availability change.

### APP-05 — Attachment URL reauthorization (P1 security)

- Owner: imboy-flutter maintainers
- Authority: PRD §6 APP-05
- Scope: `lib/service/assets.dart`, `lib/service/asset_url_resolver.dart`,
  `test/unit_test/service/asset_url_resolver_test.dart`,
  `s3_direct_url_cache_test.dart`, `asset_url_revocation_test.dart`
- Enforcement: ci_blocking
- Entry point: ci.yml `PR tests (linux, unit)` matrix leg
  (catalog `unit` suite); canonical local command
  `flutter test test/unit_test/service/asset_url_revocation_test.dart`.
  Not a standalone named job: the render-path negative evidence is
  provided by the unit suite instead, keeping one gate per concern
  (the two named reliability jobs cover the P0 messaging/E2EE rules).
- Tests (new in this change, `asset_url_revocation_test.dart`):
  revocation-detected invalidate → re-auth failure must throw on the
  render path `resolve()` (fail-closed, no stale-URL fallback, persists
  across retries); account-switch `clear()` → denied re-auth fails
  closed; post-clear re-auth success must mint a new URL (old URL never
  reused) and re-cache it; workspace authDomain entries are invisible
  across uids and are cleared by `AssetUrlResolver.clear()`. Existing
  equivalent coverage referenced, not duplicated:
  `asset_url_resolver_test.dart:53` (resolveFresh fail-closed),
  `:168`/`:189` (in-flight signature generation check),
  `s3_direct_url_cache_test.dart:57` (authDomain key isolation),
  `:98` (clearAll account-switch semantics).
- Evidence: revocation test 5/5 PASS locally on this branch; CI run
  pending until branch merge. Legacy `AssetsService.viewUrl` v-param
  1h window is a documented legacy path outside the ≤90s direct-URL
  cache contract (PRD APP-05 audit item, not silently counted as
  covered).
- Exceptions: legacy viewUrl v-param path (see above).
- Review trigger: presign TTL contract change; cache ownership policy
  change; Garage endpoint/CDN change.

### APP-06 — Page/state recovery (P1)

- Owner: imboy-flutter maintainers
- Authority: PRD §6 APP-06
- Scope: `lib/page/**`, route re-entry, stale async, retry
- Enforcement: review_required
- Entry point: no dedicated APP-06 gate. Partial coverage via the
  existing widget/page suites in the ci.yml `PR tests` matrix
  (e.g. `test/unit_test/page/error/`, select_friend_page_states_test,
  e2ee_backup_import_session_test).
- Tests: positive cases exist per-page; no unified loading/error/empty/
  stale-async + account-switch contract test; no unhandled-async blank
  page detector.
- Evidence: NOT RUN as a rule (no gate to run).
- Exceptions: whole-rule gap.
- Review trigger: adding a dedicated gate; route/navigator redesign.

### APP-07 — Interactive UI semantics (P1)

- Owner: imboy-flutter maintainers
- Authority: PRD §6 APP-07
- Scope: shared controls and critical screens' Semantics
- Enforcement: review_required
- Entry point: no dedicated APP-07 gate. Partial coverage via
  `test/unit_test/a11y/icon_only_button_label_test.dart`,
  `test/unit_test/page/chat/widget/message_semantics_test.dart`,
  `test/unit_test/api_semantics/` in the PR matrix.
- Tests: positive label/state semantics for a subset of controls; no
  critical-workflow tap-target/focus matrix; Flutter-Key-only claims
  are not accepted as accessibility-bridge evidence per PRD.
- Evidence: NOT RUN as a rule; real accessibility bridge automation NOT
  RUN.
- Exceptions: whole-rule gap.
- Review trigger: adding a dedicated gate; design-system semantic tokens
  change.

### APP-08 — Offline message recovery (P0 messaging)

- Owner: imboy-flutter maintainers
- Authority: PRD §6 APP-08
- Scope: offline cursor/outbox/dedup/pagination:
  `message_offline_cursor_test.dart`, `message_offline_pagination_test.dart`,
  `message_offline_failure_test.dart`, `message_delivery_durability_test.dart`,
  `message_duplicate_delivery_terminal_test.dart`, `message_retry_*_test.dart`,
  `ws_fl02_local_recovery_test.dart`, `message_s2c_dedup_test.dart`
- Enforcement: ci_blocking
- Entry point: `.github/workflows/quality.yml` → job
  `messaging-reliability-gate` (same job as APP-02; the file list is
  the auditable P0 messaging set) and the ci.yml `PR tests (linux,
  unit)` matrix leg.
- Tests: cursor advancement after durable local commit, duplicate
  replay, pagination gaps, FL02 local recovery, S2C dedup — host-level.
- Evidence: existing files green on main (unchanged by this branch);
  the gate itself pending first CI run. Device process-kill/restart and
  multi-account isolation on device NOT RUN (device).
- Exceptions: device-level legs.
- Review trigger: M08 device-ACK contract change; cursor store schema
  change.

### NEW-10 — Generated code provenance and drift (Flutter 侧落地, P1)

- Owner: imboy-flutter maintainers
- Authority: PRD §6 NEW-10（imboy 仓 docs/design/engineering-rules-v2/PRD.md）
- Scope: 全部 Riverpod codegen 产物（63 个 .g.dart / 71 个 Hash，含 11 个
  非 `_provider` 后缀产物）与其源（build.yaml generate_for + part owner）
- Enforcement: ci_blocking
- Entry point: `.github/workflows/quality.yml` flutter-analyze →
  `Materialize CI environment`（`ci_gen_env.sh --check-riverpod`，
  生成即检查，无第二次完整生成）；canonical local command
  `bash .github/scripts/ci_gen_env.sh --check-riverpod`。
- Tests: `test/tooling/test_ci_gen_env_riverpod.py` 10 场景（六类漂移负例
  各一 + 正例 + 脏树不提前退出 + 非 provider 后缀覆盖 + owner/part
  双注解去重）。
- Evidence: 篡改 `_$chatNotifierHash` → 实际生成（wrote 136 outputs）后
  stale FAIL exit 1 并列路径；恢复后 PASS exit 0。审计基线 afeeb327d 的
  7 处旧 Hash 漂移已在本车道以生成器输出修复（genB2.patch），两轮
  clean→生成 manifest+patch 三重字节一致。
  证据目录：`~/imboy-new10-riverpod-evidence-20261215/`（仓外）。
- Exceptions: **GitCode 远端门未覆盖**（`.gitcode/workflows/quality.yml`
  仅 analyzer ratchet，无 build_runner 腿）；iOS/macOS 原生 CI 未验证
  （本车道未跑设备/原生演练）。backend 侧 generated-code-provenance.yml
  为 PRD 拟议文件，尚未实体化——Flutter 接线拟定文本见上文专章。
- Review trigger: riverpod_generator 升级、build.yaml generate_for 结构
  变更、part/owner 组织调整；GitCode 门接入拍板。
