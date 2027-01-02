# 测试执行合同 / Test execution contract

统一入口是 `scripts/auto_test.py execution-*`；`scripts/run_test_suite.sh` 只作兼容转发。
归属、profile 与矩阵声明保存在 `test/auto_test/execution_contract.json`，实现在既有
`auto_test_lib` 中。原 AI 页面规格/catalog 继续负责页面需求映射，不代表全仓执行归属。

## 套件职责

| 主套件 | 对象 | 条件 |
|---|---|---|
| unit | 纯逻辑、模型、协议 | 宿主 Flutter VM；显式浏览器目标使用 Chrome |
| widget | 页面、组件、导航、状态 | 宿主 Widget runner；显式浏览器目标使用 Chrome |
| component | 模拟 HTTP/服务、无设备集成及字体加载合同 | 合成 fixture；浏览器/系统字体目标声明各自平台与依赖 |
| sqlite-ffi | 临时数据库、迁移 | SQLite 动态库；浏览器目标需 WASM/Chrome |
| crypto-ffi | Rust/vodozemac 加密与宿主 harness | 与锁定依赖一致的原生库 |
| backend-contract | 真实 API/WS、无设备 API 流程 | 隔离后端、测试账号、签名材料 |
| golden | 像素比较 | 固定 SDK/engine、字体、平台和已批准基线 |
| route-smoke | 路由页面烟雾 | 每条路由独立进程；守卫合同单独保留 |
| device-single | 单设备业务流程、受控 SQLite 中断重放 | 声明的平台/设备；联网目标需隔离后端，离线目标遵守自身 fixture 合同 |
| device-pair | 双端消息、RTC、跨平台加密 | 成组角色、平台拓扑及编排器 |
| native-ui | Patrol、权限与系统 UI | Android instrumentation、本次 JUnit 与固定的 Python XML 解析依赖 |
| tooling | Python unittest、现有 CASES/恢复自检 | Python 与 `scripts/requirements-tooling.txt`；部分源码契约需并排后端源码 |

独立目标只有一个主套件，profile 可以引用多个套件/目标。目录规则只接管已知家族，
分类还检查源码、辅助 import 闭包、绑定、FFI、像素断言和平台注解。例外必须注明依据。
驱动、聚合、被宿主 wrapper 包含的测试、fixture 显式分类；`all_tests.dart` 不能代表全量。

## 精确命令

从仓库根运行；报告放在仓外。

运行 `tooling`、包含它的 PR/full 回归、独立框架 gate 或 `native-ui` 前，
在当前 Python 虚拟环境安装固定的测试工具依赖。以下示例把环境放在仓外：

```bash
TEST_PYTHON_ENV="$(mktemp -d "${TMPDIR:-/tmp}/imboy-test-python.XXXXXX")"
python3 -m venv "$TEST_PYTHON_ENV"
source "$TEST_PYTHON_ENV/bin/activate"
python3 -m pip install --require-hashes --only-binary=:all: -r scripts/requirements-tooling.txt
```

`defusedxml` 仅用于 Patrol JUnit 证据解析；普通计划、汇总与其他 worker 不要求此包。
解析禁止 DTD、实体声明及外部资源，缺少依赖时 Patrol 预检与证据收集明确失败，
不会回退到标准库解析器。CI 的 Linux/macOS tooling 分片及独立框架 gate 安装同一份
requirements；手动 `native-ui` 工作流使用 runner 临时目录内的虚拟环境。

Before tooling tests, PR/full regression, the standalone framework gate, or Patrol
execution, install the hash-pinned test requirements in the active Python virtual
environment. Planning and non-Patrol workers remain dependency-free. Missing XML
dependencies block Patrol; there is no parser fallback. The native-ui workflow
adds its temporary virtual environment to PATH for subsequent Python commands.

```bash
REPORT_DIR="${TMPDIR:-/tmp}/imboy-execution-$(date +%Y%m%d-%H%M%S)"
mkdir -p "$REPORT_DIR"

# 归属硬门禁，不运行业务测试
bash .github/scripts/validate_ci_test_paths.sh
python3 scripts/auto_test.py execution-check \
  --output "$REPORT_DIR/ownership.json" --inventory "$REPORT_DIR/ownership.md"

# 无 SDK、设备、凭证也可生成计划
python3 scripts/auto_test.py execution-plan --profile pr --output "$REPORT_DIR/pr-plan.json"
python3 scripts/auto_test.py execution-matrix --plan "$REPORT_DIR/pr-plan.json" \
  --output "$REPORT_DIR/host-matrix.json"
python3 scripts/auto_test.py execution-plan --profile full --output "$REPORT_DIR/full-plan.json"
bash scripts/run_test_suite.sh --mode full --dry-run --output "$REPORT_DIR/full-plan.json"

# 本机 PR 分片；Linux 使用 --platform linux
bash scripts/run_test_suite.sh --profile pr --platform macos --artifact-dir "$REPORT_DIR/pr-macos"
# 离线 Chrome PR 分片，在具备浏览器的宿主执行
bash scripts/run_test_suite.sh --profile pr --platform web --artifact-dir "$REPORT_DIR/pr-web"

# 完整回归，不加过滤；缺任何必需环境均阻塞
bash scripts/run_test_suite.sh --profile full --artifact-dir "$REPORT_DIR/full"

# 专项（均支持 --dry-run）
bash scripts/run_test_suite.sh --profile sqlite --platform macos --artifact-dir "$REPORT_DIR/sqlite"
bash scripts/run_test_suite.sh --profile e2ee --platform macos --artifact-dir "$REPORT_DIR/e2ee"
bash scripts/run_test_suite.sh --profile routes --platform macos --artifact-dir "$REPORT_DIR/routes"
bash scripts/run_test_suite.sh --profile backend --platform macos --artifact-dir "$REPORT_DIR/backend"
bash scripts/run_test_suite.sh --profile golden --artifact-dir "$REPORT_DIR/golden"
bash scripts/run_test_suite.sh --profile web --artifact-dir "$REPORT_DIR/web"
bash scripts/run_test_suite.sh --profile device-single --platform android --artifact-dir "$REPORT_DIR/android"
bash scripts/run_test_suite.sh --profile device-pair --artifact-dir "$REPORT_DIR/pairs"
bash scripts/run_test_suite.sh --profile native-ui --platform android --artifact-dir "$REPORT_DIR/native"
python3 scripts/auto_test.py execution-run --profile tooling --platform linux --artifact-dir "$REPORT_DIR/tooling"

# 对账必需实例；缺文件、失败或取消都不能通过
python3 scripts/auto_test.py execution-summary --plan "$REPORT_DIR/full-plan.json" \
  --results "$REPORT_DIR/full" --output "$REPORT_DIR/full-summary.json"
```

`--platform`、`--product-profile`、`--suite`、`--target`、`--variant` 是显式范围过滤；过滤后的 full 记为
`scope=scoped`，不能签发 `complete_regression=true`。执行身份保留目标、平台、产品 profile、
角色及必要 variant；不能按文件去重。分片消费同一个冻结计划，最后汇总全部 `results.json`。
配对组必须交给能协调完整角色集合的控制器，不能拆成普通单设备遍历。

### pre-push hook

`lefthook.yml` 的 `api-contract-tests` 保留既有可选后端语义；默认调用
`execution-check`，归属错误会阻止 push，后端明确记为 `OUT_OF_SCOPE`。
静态归属通过不代表 API/WS 或任何业务测试通过。显式选择后端后，脚本把 Linux/macOS
本机平台交给同一 `backend` profile；统一运行器记录机器事件、结果与证据，环境缺失、
未批准 skip、零执行或非零退出会阻止 push。脚本不读取 `scripts/test.env`，不自行探活，
不打印账号；环境必须按下文隔离后端合同显式注入。

```bash
bash scripts/pre_push_gate.sh
# 只生成本机 backend 计划，不访问后端，也不执行测试
bash scripts/pre_push_gate.sh --dry-run --output "$REPORT_DIR/backend-plan.json"
# 隔离 fixture 已准备后显式执行；也可 IMBOY_PRE_PUSH_BACKEND=1 git push ...
bash scripts/pre_push_gate.sh --backend --artifact-dir "$REPORT_DIR/pre-push-backend"
```

原 `IMBOY_SKIP_PRE_PUSH=1` 仍可显式退出该 hook；输出 `OUT_OF_SCOPE`，表示归属及后端
均未执行，不产生业务通过结论。该变量不会改变远端 CI 的执行合同。

### 离线浏览器 / Offline browser

PR 包含已声明的 Chrome 编译/运行时、Web Shell 与 SQLite WASM 目标。它们使用合成数据、
内存数据库或 HTTP 替身，不需要真实后端、账号或原生设备。`web` profile 保留为浏览器
专项重跑入口，目标来自同一合同；不会把未声明支持浏览器的宿主测试发往 Chrome。

```bash
python3 scripts/auto_test.py execution-plan --profile web --output "$REPORT_DIR/web-plan.json"
python3 scripts/auto_test.py execution-run --plan "$REPORT_DIR/web-plan.json" \
  --artifact-dir "$REPORT_DIR/web"
# 只重跑 FTS 草稿时，可对 plan 加 --target；其余实例仍不算已执行。
python3 scripts/auto_test.py execution-plan --profile web \
  --target test/unit_test/service/migration_v38_fts_web_test.dart \
  --output "$REPORT_DIR/fts-web-plan.json"
```

准备仓库固定 SDK/锁定依赖及可正常启动 Chrome 的宿主，必要时用 `CHROME_EXECUTABLE`
指定路径。浏览器必须允许 Flutter 测试服务和本地调试 socket；只有版本查询成功不能
证明浏览器用例已运行。两个 SQLite Web 目标共用固定的
`SQLITE_WASM_URL=/fixtures/sqlite3.wasm`，由 Flutter 测试静态服务提供 Git 跟踪的
`test/fixtures/sqlite3.wasm` → `web/sqlite3.wasm`，不下载外部替代文件。
缺浏览器或启动失败为 `ENV_MISSING`，已选择目标的意外 skip 仍阻断。宿主 `HttpOverrides`
不拦截浏览器 XHR；新增联网代码必须显式使用合成 HTTP 替身，不能依赖 VM 的禁网钩子。

### Browser SQLite probe preparation

`browser_sqlite_storage_bridge_chrome_test.dart` 和
`web_writer_startup_busy_chrome_test.dart` 使用现有多文档 SQLite probe。
统一执行器为每个独立 Chrome 批次调用 `ci_prepare_chrome.sh --browser-sqlite-probe`，
从当前源码编译 JS，并注入本次编译产物的 SRI、原始 preparation receipt 摘要及
counter 脚本 SRI。合同不保存人工复制的旧 SRI 或 receipt 常量。
编译日志、源码/编译器指纹、JS 和 receipt 随执行证据保留；编译失败、证据不匹配或
执行期间 served JS 被替换均阻断。冻结计划绑定源码和 symlink 文本，生成 JS 字节由
运行时 receipt 绑定，因此正常准备不会让计划过期。主进程 receipt 与 attempt 同时绑定
准备元数据；归档重放必须验证完整准备证据、命令及 SRI/receipt 关联，删除引用或缺失文件均阻断。

The runner compiles the existing multi-document SQLite probe for each owned Chrome
batch, injects current SRI/receipt digests, and retains compilation evidence. Failed
preparation or changed served bytes blocks the result. Generated JS is bound by the
runtime receipt; the frozen plan binds source and symlink text. Both the main process
receipt and attempt bind preparation metadata. Archive replay requires the complete
preparation evidence, command and SRI/receipt links; removed references or missing files block it.

### Web control fixture Oracle / Chrome

`test/service/web_control_fixture_oracle_test.dart` 的四项 VM 测试归属 `unit`，
由 `pr` / `full` 的 Linux、macOS 分片执行；不属于 `backend`、`web` 或 `web-shell`。
宿主需准备 Node、固定 Flutter SDK 和锁定依赖，不需要运行 Erlang 后端或准备账号。

统一执行器为该目标及下列四个 Chrome 消费目标的每次尝试启动独立的
`web_control_fetch_server.cjs`，使用随机
loopback 端口，验证本次进程的 nonce 身份后注入 `WEB_CONTROL_TEST_ORIGIN`。
无需手动启动服务、保留旧的 65311 端口或导出 origin；调用者的 fixture 端口不会被复用。
目标单独成批，执行器观察服务存活并在成功、失败或中断后清理本次进程。
Node/脚本缺失、启动失败、提前退出或清理失败均不能记为通过；重试使用新的记录集。

| 既有 Chrome 目标 | 平台 |
| --- | --- |
| `test/service/web_control_fetch_chrome_test.dart` | `web` |
| `test/service/web_control_production_wrapper_chrome_test.dart` | `web` |
| `test/service/browser_received_attachment_chrome_test.dart` | `web` |
| `test/service/web_message_content_security_chrome_test.dart` | `web` |

这些目标继续由各自原有 suite/profile 选择；执行器按目标隔离端口、请求记录和清理。
Chrome 目标不能发往 VM，四项 VM Oracle 也不能发往 Chrome。

```bash
# macOS 将 linux 换为 macos；REPORT_DIR 使用上文的仓外独立目录。
python3 scripts/auto_test.py execution-plan --profile pr --platform linux \
  --target test/service/web_control_fixture_oracle_test.dart \
  --output "$REPORT_DIR/oracle-plan.json"
python3 scripts/auto_test.py execution-run --plan "$REPORT_DIR/oracle-plan.json" \
  --artifact-dir "$REPORT_DIR/oracle"
python3 scripts/auto_test.py execution-summary --plan "$REPORT_DIR/oracle-plan.json" \
  --results "$REPORT_DIR/oracle" --output "$REPORT_DIR/oracle-summary.json"
```

精确 target 仍保留 PR gates；只执行本机目标不能代表完整 PR/full 回归通过。

The four VM Oracle cases run in the existing Linux/macOS unit lanes. Each attempt
owns a fresh Node listener, verifies its nonce identity, injects the actual origin,
monitors exit and cleans up the child. No fixed port, external backend or account
is required. The same lifecycle prepares the four existing Chrome consumers listed
above, each in its own browser batch. Their suite/profile ownership is preserved.
The scoped command keeps PR gates and does not certify full regression.

### Web Shell

`web-shell` profile 由合同中的目录前缀接管目标，保留各目标实际平台；完整专项包含
Linux、macOS 和 Chrome 的适用实例。本机兼容脚本选择本机宿主加 `web`，浏览器专属
目标不会发往 VM。`--dry-run` 在 SDK、资产、分析及构建检查前直接生成同一计划。

```bash
python3 scripts/auto_test.py execution-plan --profile web-shell --output "$REPORT_DIR/web-shell-all.json"
bash scripts/verify_web_shell.sh --dry-run --output "$REPORT_DIR/web-shell-local.json"
bash scripts/verify_web_shell.sh --quick --no-server --artifact-dir "$REPORT_DIR/web-shell-quick"
bash scripts/verify_web_shell.sh --no-server --artifact-dir "$REPORT_DIR/web-shell-build"
```

真实运行保留 SDK 检查、Web E2EE JS/WASM 资产检查、模块静态分析，以及未指定 `--quick`
时的 Web 构建；这些前置检查先写日志，再交统一 `execution-run` 执行测试。前置失败
以具体 `web-shell-*` 依赖记录为 `UPSTREAM_FAILED`，仍生成每个选中实例的结果，整体
非零退出。测试失败、零执行、未批准 skip 及运行器非零退出沿用统一判定。
`--quick` 只省略构建和预览，测试范围不变。`--artifact-dir` 必须在仓外，未指定时创建
临时目录；静态/构建日志在该目录，计划、机器事件、结果和汇总在其 `tests/` 子目录。
默认构建后可启动仅绑定 loopback 的预览服务器；`--no-server` 关闭此步骤。
人工浏览器检查不构成自动化像素或业务通过证据，本机专项也不代表其他宿主或完整回归通过。

### 多宿主 / 多产品执行

`--worker-*` 只选择执行分片，不改原计划。宿主分片按其负责套件分配，避免与设备控制器重复。
先冻结 full-plan.json，执行 `execution-gates` 收集一次公共前置证据，再分派 worker。Linux worker 可执行下列命令。macOS 宿主 worker 还需逐项传入其负责的 `--worker-suite`，将 device-single、device-pair、native-ui 留给对应控制器：

```bash
python3 scripts/auto_test.py execution-gates --plan "$REPORT_DIR/full-plan.json" \
  --artifact-dir "$REPORT_DIR/full-gates"
python3 scripts/auto_test.py execution-run --plan "$REPORT_DIR/full-plan.json" \
  --worker-platform linux --worker-product-profile phase1_delivery \
  --artifact-dir "$REPORT_DIR/full-linux"
# 配对控制器不按 platform 拆角色；可同时连接 Android/macOS，按元数据编排。
python3 scripts/auto_test.py execution-run --plan "$REPORT_DIR/full-plan.json" \
  --worker-suite device-pair --worker-product-profile phase1_delivery \
  --artifact-dir "$REPORT_DIR/full-pairs"
```

macOS/浏览器/设备其他套件同样声明分片，每个已选实例应恰有一份结果。跨产品在独立
worktree 准备真实生成物，源提交/执行合同/测试代码保持一致；仅受生成器校验的产品生成物
允许作为构建变体。结果保存已验证的产品产物指纹，错误 profile 或缺 feature 仍阻塞。
`--worker-product-profile full-selected` 不会自动构建/启用 feature。全部结果与前置检查收集后，
用原完整计划 execution-summary，并传入 `--results "$REPORT_DIR/full-gates"` 及各分片目录；分片成功不代表完整回归通过。日志、原始/逐目标事件及进程 receipt 随结果上传，汇总重新核验文件、SHA256、退出码与解析计数，缺证据也会阻塞。

### 跨仓库来源与 UIUX 离线证据 / Cross-repository sources and UIUX offline evidence

普通 CI、可复用 quality/contract 工作流与 UIUX 离线工作流统一读取
`.github/ci-source-lock.json` 的 Backend/Admin 仓库和完整提交 SHA。更新候选时只修改
该锁文件并重新验证；不回退到浮动 main。App 的执行身份使用实际 checkout HEAD，
PR 事件下通常为 GitHub 的 test-merge SHA，不能用 PR head SHA 替代。
各源码消费 job 在运行前核对实际 HEAD 与干净源码状态，并保存 `source-checkout.json`；
它只证明来源组合，不证明真实后端已运行或业务通过。

UIUX 工作流先冻结同一 `full-plan.json`、`offline-plan.json` 与三仓 `candidate.json`。
候选同时记录本次 invocation、GitHub run ID、attempt 与 event；同 SHA 的旧运行或旧
attempt 收据不能自动并入新一轮结果。
因此恢复 UIUX 运行须整次重跑并重新冻结计划；仅重跑失败 jobs 会因沿用旧 attempt 的
候选而被拒绝。
每个 shared-gates / worker 在执行前保存 `source_snapshot.json`，执行后复核源码并用
`source_receipt.json` 绑定原 `gates.json` 或 `results.json`。收据包含产品生成物、
生成器输入、允许的 diff 和文件 hash；下载后的汇总拒绝缺失/重复分区、旧候选、
来源或结果篡改。`source-summary.json` 仅报告来源绑定；其失败也传入两份业务 summary，
不能留下看似通过的 offline 结果。

`phase1_delivery` 保持源码和产品生成物一致；`full-selected` 只允许已有生成器在隔离
checkout 中修改登记的三仓产品生成物和 Backend 产品 manifest。每份生成物仍须逐字节
匹配真实生成器输出，普通源文件、额外未跟踪源文件和隐藏的 index 改动不被允许。
不得将合法产品生成差异扩大成任意 dirty workspace 豁免。
共享 `static-analysis` 同时执行普通 CI 的全仓 Analyzer ratchet；只有 info 而退出 0
的 `dart analyze` 不能单独证明该门通过，基线和阈值保持原样。

`UIUX offline gates` 的 CI 绿只证明 Linux/macOS/Web 的 unit、widget、component、
sqlite-ffi、crypto-ffi、tooling 与 route-smoke，以及三仓来源绑定、共享门禁和原有
38% Linux 覆盖率全部通过。它保留完整计划中的 API、Golden、设备、双端和原生 UI
义务；当前工作流不导入独立专项证据，原 `full-summary.json` 缺证据仍必须为
`BLOCKED` / `INCOMPLETE_EXECUTION` / `complete_regression=false`，不改写为通过。

独立 `offline-ci-summary.json` 只给离线 CI 判定：来源、coverage、offline 的真实
退出码和报告必须全通过；full 的缺失实例必须恰为冻结 full/offline 计划的专项差集，
逐行仍为 `BLOCKED/MISSING_RESULT` 且没有执行记录。full 中离线结果须与 offline
报告一致。真实 FAIL、FLAKY、意外缺失、上游失败、身份或证据异常、无法读取的报告
均使 CI 失败，不能以“专项尚未执行”吞掉。Job Summary 同时展示四份报告；离线 CI
成功不能用作全量验收，full 仍待同计划、同候选的独立专项证据完成。
合入 main 本身不触发该独立工作流；匹配 paths 的 PR 或 workflow_dispatch 才执行。

English: The shared source lock pins Backend/Admin commits across ordinary CI and
UIUX. App identity is the actual checkout commit, including GitHub's PR test merge.
Source-only checkout receipts are not runtime-backend or business acceptance.
UIUX freezes both plans with all three source identities, checks each worker before
and after execution, and binds its product files and original results to that candidate.
Only generator-verified product differences are allowed. Missing, stale, duplicate or
tampered receipts block both summaries. A green `UIUX offline gates` check certifies
only the declared offline instances, shared gates, source binding and unchanged 38%
Linux coverage threshold. The original full report remains BLOCKED with
`complete_regression=false`; only the exact specialist difference may be missing.
Real failures, flaky results, unexpected missing instances and invalid evidence still
fail CI. `offline-ci-summary.json` records this separate scope decision without changing
full-regression acceptance. A merge alone is not an execution receipt.

## PR、覆盖率与门禁

PR 包含逻辑、Widget、模拟集成、SQLite、加密 FFI、工具目标，含原来 `test/unit_test/`
以外的业务目录，以及已声明的离线 Chrome 目标。真实后端、Golden、设备/双端/Patrol
仍有明确专项；full 纳入全部适用目标。无可靠影响映射时，保守执行所选 profile 全目标，
不猜测是否能裁掉测试。

主 CI 冻结计划，`execution-matrix` 按已选实例生成 `(platform, suite)` worker，Linux/macOS
各套件分别执行，`platform=web` 分配到同一矩阵中的 Ubuntu worker，执行前明确检查 Chrome。
浏览器准备失败作为前置结果交给统一运行器，仍保留结果与最终对账。artifact 保留独立目录。
矩阵分区不改变 target/product/role/variant 身份，并集必须覆盖原计划全部已选实例。
该命令拒绝空计划或包含设备、配对、Patrol 的计划，
这些目标继续交给其专项编排器。质量和跨仓契约工作流由主 CI 调用；稳定的
`IMBoy Test Summary` 使用 `if: always()` 对账实例与上游任务。上游不使用 workflow paths
过滤。分支保护应选择该汇总检查，仓库设置需维护者另行配置。

PR 同时执行独立的 Linux `routes` 计划，每条路由各用一个进程，结果经自身
`execution-summary` 对账并作为 `IMBoy Test Summary` 的上游门禁。PR、手动执行和
`main` 推送在测试汇总成功后运行 Android APK/AAB 与无签名 iOS Release 构建；
PR/手动构建使用合成配置和 Android 调试签名，不注入发布用 Firebase/Sentry 配置。
These PR route and native build jobs execute real checks; skipped jobs do not certify success.

### Ubuntu / Debian 兼容验证

现有托管 Linux 与 Web worker、质量/契约/路由门及 Android 构建固定到
`ubuntu-24.04`；动态矩阵的映射在 `execution_runner.host_worker_matrix()`，不能只改 YAML。
这样不会跟随 `ubuntu-latest` 在 2026-10-19 至 2026-11-19
[迁移至 26.04](https://github.blog/changelog/2026-09-17-ubuntu-26-generally-available-and-latest-migration/)。
macOS、Web、Android APK/AAB、iOS 构建及原 38% 覆盖率门槛继续保留。

主 CI 另外增加一个阻塞的 `Debian 13 core compatibility` job：Ubuntu runner 只提供
Docker 宿主，在固定日期与 digest 的 Debian 13 `trixie` 容器内准备 SDK、编译原生 FFI、
执行同一个 `linux-compat` profile。其六个既有目标覆盖 protobuf/帧身份、真实系统
SQLite 的迁移/快照/UID 隔离，以及真实 Rust/vodozemac Olm round-trip 与 ratchet。
这是有意缩小的发行版兼容范围；既有 PR Linux/macOS/Web 矩阵仍是完整 PR 义务。
与现有 host worker 一样，客户端和后端源码并排 checkout 到 `imboyapp` / `imboy`，
供执行器对 `phase1_delivery` 的七个客户端产品生成物做只读核验；不启动后端服务。
The Debian lane preserves the existing product-manifest validation using sibling backend sources.

容器先断言 `/etc/os-release` 为 Debian 13，再安装 Git、CA、curl、jq、tar/xz/unzip/zip/zstd、
Python、C/C++ 构建工具、pkg-config、libGLU 和 `libsqlite3-dev`。Git 必须在 checkout 前可用，
否则 archive fallback 缺少执行器所需的提交与 tracked-file 信息。
`pubspec.yaml` 明确指定 SQLite `source: system`，开发包提供 hook 所需的
`libsqlite3.so`，并依赖真正的 Debian SQLite runtime；不能从 Ubuntu 复制动态库。
既有 Ubuntu Linux worker 和路由 job 通过 `ci_ensure_system_sqlite.sh` 核验开发包安装状态、
实际加载 `libsqlite3.so` 并记录版本；仅缺失时安装，APT 网络等待/重试有界，整个步骤限时五分钟。
包状态不正确或动态库加载失败仍会阻断，既有 SQLite 真实测试继续完整执行。
Ubuntu workers verify the installed package and load the system library; missing packages use bounded installation.

Flutter 使用 `ci.yml` 的精确 `3.50.0` pin，Dart 3.14.0 由其附带并通过 SDK 检查；
`flutter pub get --enforce-lockfile` 保留 Git/path 依赖及 lockfile 校验。
应用与本地 UI 依赖已迁移到独立 Material/Cupertino 包；升级 SDK 时仍须验证公开类型、
主题、本地化及原生构建。Analyzer、文件行数、覆盖率与 Golden 基线保持原样。
CI pins Flutter 3.50.0 / Dart 3.14.0 with standalone Material/Cupertino dependencies.
SDK upgrades must validate public types, themes/localizations and native builds together.
Analyzer, file-size, coverage and Golden baselines remain unchanged.
Debian 单独固定 Rust `1.98.1`，复用 `ci_build_vod.sh` 从解析后的插件源码构建，
不使用 Ubuntu 构建产物。Cargo 依赖沿用现有脚本的解析流程，本次未增加 `--locked`；
固定 Rust 编译器不等于冻结全部 Rust 依赖。SDK/pub 缓存的 key 与路径都有 Debian 13 前缀，原生 build
目录不缓存。记录 OS、glibc、SQLite、SDK 和 Rust 版本，系统包允许同发行版安全更新。
日期镜像与 digest 应一起更新并重跑该 job；Ubuntu 24.04 固定的是发行版，托管镜像内
工具仍可能更新。Android 保留显式 Temurin 17、Gradle 8.14 / AGP 8.11.1，不能依赖默认 Java。

`linux-compat` 仍由 `execution-run` 与 `execution-summary` 核验机器事件、退出码、
零执行和未批准 skip。其独立 `debian-core-evidence` artifact 不混入 `execution-*`
或 Linux coverage；`IMBoy Test Summary` 的 `needs` 包含 Debian job，失败/取消/跳过
会阻断汇总及后续构建，不因缩小测试集而放宽现有质量门禁。

```bash
python3 scripts/auto_test.py execution-plan --profile linux-compat --output "$REPORT_DIR/linux-compat-plan.json"
python3 scripts/auto_test.py execution-run --plan "$REPORT_DIR/linux-compat-plan.json" --artifact-dir "$REPORT_DIR/linux-compat"
python3 scripts/auto_test.py execution-summary --plan "$REPORT_DIR/linux-compat-plan.json" --results "$REPORT_DIR/linux-compat" --output "$REPORT_DIR/linux-compat-summary.json"
```

These commands verify the current userspace only. A Debian container shares the Ubuntu host's
kernel and does not certify Debian boot/systemd, GPU, native desktop packaging or devices.
A complete Debian VM check needs a separately maintained Debian VM/self-hosted runner with
explicit custom labels; `debian-latest` is not a standard GitHub-hosted runner label.
Before upgrading to Ubuntu 26.04, run the existing gates, browser checks and Android builds on
that explicit image in a candidate PR; changing only the core compatibility lane is insufficient.

`--coverage` 给已声明可统计的实例增加收集参数，与业务测试同次执行，不重新选文件。
CI 覆盖率仍只收集 Linux 分片，Chrome worker 不开启覆盖率，也不额外重跑目标。
路由、后端、Golden、设备和工具不混入宿主覆盖率。原 38% 门槛保留，实际扩大范围后的
覆盖率须在环境完整的 runner 核验，不自动降低门槛。CI 在全部 Linux worker 结束后，
先对账每个 coverage_eligible 实例，再核验原始进程、实际 `--coverage` 参数、LCOV 路径与
SHA-256，最后按源文件/行合并，原阈值只检查一次。缺 worker、某个 worker 没开启收集、
证据漂移、非零退出或未批准 skip 都会阻止覆盖率检查通过，即使剩余 LCOV 已超过阈值。

```bash
python3 scripts/auto_test.py execution-run --plan "$REPORT_DIR/pr-plan.json" \
  --worker-platform linux --coverage --artifact-dir "$REPORT_DIR/coverage-linux"
python3 scripts/auto_test.py execution-coverage \
  --plan "$REPORT_DIR/pr-plan.json" --results "$REPORT_DIR/coverage-linux" --platform linux \
  --output "$REPORT_DIR/coverage/lcov.info" --minimum 38
```

合并目录同时保存 `lcov.summary.json`，列出应有/已核验实例、缺失证据及百分比。
`execution-coverage --input <lcov>` 保留为单份文件的数值测量命令，不证明执行计划完整。
覆盖率范围只涵盖指定平台；其他平台和非统计目标仍由最终 `execution-summary` 对账。

`test/uiux/contract/font_contract_test.dart` 的五个用例保持完整，主归属为 component，
在 PR/full 的 macOS 上执行。它验证现有 macOS 授权字体、CJK 字形、FontLoader 及错误分支，
没有像素比较，因而不要求 Golden 图片基线。执行前从 `golden_font_loader.dart` 读取既有
登记并核对本地字体 SHA-256；缺文件或不匹配报告 ENV_MISSING。Linux 为 PLATFORM_NA，
不删除 macOS 义务。登记格式变化要求同步审查适配器，禁止分发、下载替代系统字体或添加 skip。

抽屉非像素布局用例同样使用已校验文本字体，但从当前 `.dart_tool/package_config.json`
定位已锁定 Flutter SDK 与 cupertino_icons 图标资产，以适应 CI 的不同安装路径；缺文件仍阻断。
Pixel goldens retain the registered absolute icon paths and manifest checks. Non-pixel drawer layout
resolves real icon fonts from the active SDK and locked package, with missing assets still blocking.

原框架、SQLite、E2EE 脚本保留；框架/SQLite 的 `--checks-only` 复用其静态合同，测试由
计划执行一次。Moment/E2EE/component/性能断言不再因多个 CI 步骤重复执行相同实例。
错误码/protobuf 契约保留；`regen_protobuf.sh --check` 在临时目录生成后比较，不覆盖工作区。

宿主 Flutter 进程每批最多 64 个目标，限制每个进程承担的加载工作量；纯 unit/widget/component
使用 Flutter 默认并发，SQLite、加密、后端及路由保留串行/进程隔离要求。分批不改变选择、
执行实例身份、覆盖率范围或重试规则，
每批结果分别保存后统一对账、合并覆盖率。每个进程仍有 900 秒预算；超时会终止本次创建的
POSIX 进程组并冻结日志，保留已产生的机器事件，结果仍为阻塞。进程组监督当前支持 Linux/macOS；
不具备该能力的宿主在启动前阻塞。执行日志会显示批次、平台及目标数，便于定位执行进度。

## 新增测试

1. 放入合适家族，检查真实依赖是否适合该 runner。
2. `git add -N -- path/to/new_test.dart` 或正常精确暂存，使其进入 Git 发现范围；CI 扫提交中的
   全部跟踪文件，ignored/未跟踪临时产物不冒充测试。
3. 运行 `execution-check` 和 `execution-plan`，合法规则会自动纳入新文件。
4. 新家族或特殊目标在 rules/overrides 声明依据、平台、依赖、产品；配对另含角色与编排。
5. 审查 ownership.md 的新增接管、移入专项与归属变化；不得登记 disabled 绕过执行。

未知目录、多主规则命中、悬空路径/profile、无真实 runner、无主执行者的 included-test、
空计划均失败。支持目录中新增真实测试不能伪装成 helper。清单有效不是业务通过。
profile 的目录前缀必须指向至少一个已归属可执行目标；合法前缀下的新文件自动进入计划。
需要阶段控制的 kill-replay 必须声明现有 controller 和证据 verifier，不能回落成普通单设备命令。

## 状态与计数

| reason_code | 含义 | 处理 |
|---|---|---|
| PLATFORM_NA | 该平台不适用 | 其他适用平台义务仍保留 |
| OUT_OF_SCOPE | 本次 profile/显式过滤未选择 | 不计本次已选通过；filtered full 不称完整 |
| ENV_MISSING | 缺 SDK/设备/后端/账号/密钥/库/基线/构建 | BLOCKED |
| UPSTREAM_FAILED | 前置失败、取消或缺前置证据 | BLOCKED，附具体依赖 |
| UNEXPECTED_SKIP | 已选且适用却发生未批准 skip | BLOCKED，退出 0 也不通过 |

缺结果、运行器异常、零执行、不完整事件、重复或过期证据另有精确原因码。
聚合 CI job 失败/取消只证明该 job 未成功，不能推断它的所有子门禁都失败。
汇总保留已核验的独立门禁结果；没有独立收据的子门禁记为缺证据，具体聚合 job 的
failure/cancelled 仍使最终结果阻断。这里的 missing 不等于该子门禁没有运行。
状态与原因分开。结果保存 commit/profile/suite/target/platform/product_profile/role/variant、
selected/status/reason_code/upstream、计数、日志、证据和全部尝试。
`executed = passed + failed + skipped`；`actually_run = passed + failed`。隐藏加载/setup 不充数。实例汇总使用最后一次尝试的计数；完整 attempts 保留每次计数，重试工作量须单独对 attempts 求和。
由 suite 路径和 reporter 元数据确认的 loading 伪用例，即使加载失败后变成非隐藏事件，
也不计入业务用例数量。浏览器启动失败记为 `BLOCKED/ENV_MISSING`，须修复环境后再运行；
编译和未识别的加载错误仍使目标失败，不能因为实际运行数量为零而忽略。Reporter loading
events are not business cases; zero business execution never certifies a pass.
执行进程启动前，运行器直接测量宿主 euid/egid、Linux `/proc/self/status` 的 CapEff
与 `/proc/1/comm`；非 Linux 明确记为不适用。固定白名单 context 不接受 ENV 自报，
不包含 PID、时间、容器 ID 或 nonce。原件和启动前 SHA-256 绑定 process receipt、attempt
及 related evidence；六字段 fingerprint 中的 `config_sha256` 为保存的 instance 与 context
联合哈希。下载汇总核验原件、schema、进程/attempt 一致性并重算哈希；context 缺失或漂移
必须 BLOCKED，旧版无 context 的成功记录不能用于新候选。冻结 instance 只允许现有合法
coverage 运行开关差异；不同 context 的尝试不可合并，同 context 基础设施恢复仍记 FLAKY。
The runner measures inherited OS execution identity before spawning, binds its raw context to each
receipt, and verifies it after artifact relocation; environment claims cannot substitute for measurements.

断言失败不重试洗绿；基础设施重试保留尝试，恢复后仍是 FLAKY。未批准部分 skip 也阻断，
不增加兜底 skip 白名单。存量硬编码 skip 需修复或建立可核验的适用合同。
联系人 RTC gate 在 phase1_delivery 与 full-selected 两个真实构建中执行；依赖已编译 RTC 回调的断言仅在 RTC 构建注册，full-selected 的产物核验保证该分支不会被缺 feature 的构建跳过。

## 多靶批次失败归因 / Batch failure attribution

flutter-machine 宿主批次把多个 target 交给一个 `flutter test --machine` 进程（默认上限
`HOST_BATCH_MAX_TARGETS = 64`，实验可用 `IMBOY_EXECUTION_HOST_BATCH_MAX` 收紧，1..64）。
进程级事实（`start`/`done`/无法归属的 `error` 事件、退出码）属于**批次收据**，绝不属于
任何单个 target；单个 target 的裁决只来自它自己的按 suite 归属事件切片。

批量规模实测（2026-12-01，macOS arm64 本机，合成小微靶，每档两跑）：

| 目标数 | wall（两次） | 每靶摊销 |
|---|---|---|
| 1 | 4.0s / 3.7s | ~3.9s |
| 8 | 7.5s / 8.6s | ~1.0s |
| 16 | 12.7s / 11.8s | ~0.77s |
| 32 | 24.0s / 20.4s | ~0.69s |
| 64 | 42.8s / 44.3s | ~0.68s |

进程固定启动底座 ≈3.5-4s；摊销收益在 16-32 靶后边际递减（0.77→0.68s/靶）。
真实重靶 CI 反馈（2026-12-02，macOS 26 Intel，PR #109 CI run
46778158586）：64-target component batch 触发 `execute_process(timeout=900)`
的 `RUNNER_TIMEOUT` / exit 124；已完成的 825 个测试用例均成功，没有业务断言失败，
但未完成的目标必须保持 BLOCKED，不能计为通过。
因此仅 macOS component PR worker 设置 `IMBOY_EXECUTION_HOST_BATCH_MAX=16`：
只改变 Flutter 测试子进程的分组，不删减冻结计划中的 target、平台、断言或重试合同；
其他 worker 与全局默认仍为 64。工具测试验证 64 个目标在该覆盖值下分成
4 个 16-target 批次，顺序和身份完整保留。

- 2026-11-28 PR #93 macOS component 实证（run 46134626620）：1 例 `TimeoutException after
  0:00:02` → 进程 exit 1 → 旧逻辑把批级 `done success:false` 注入每个靶流 → 63 个健康靶
  被判 `FAIL/RUNNER_REPORTED_FAILURE`（全程 `counts.failed` 实为 1）。现行实现已改为：
  多靶批切片为纯靶流 + `batch-observation.jsonl`（进程级证据，sha256 钉住），按
  `parse_batch_observation` 复算裁决。
- 归因裁决：进程异常（exit≠0、done 缺失/失败、无法归属的错误或未终结 test 事件）必须被
  至少一个**持有自身失败证据**的靶解释（`attribution_complete`）；无法解释时全批
  `BLOCKED/RUNNER_CRASH` 走有界重试，绝不洗绿。切片内 `testStart`/`testDone` 不配对 =
  `RUNNER_CRASH`；从未启动的靶保持 `ZERO_EXECUTED` 阻断，由补验计划接手。
- 原始事实零篡改：每个 attempt 永远记录真实 `process_exit_code`；parsed 从存证切片
  确定性复算（汇总端 `verify_result_files` 以批口径复算并逐字节比对，另复算批观察与
  跨行归因集合；兄弟切片缺失或被篡改即 `ARTIFACT_EVIDENCE_MISSING_OR_INVALID` 阻断）。
- 重试自然收窄：批内 infra 靶进入下一 attempt 时退化为单靶批（进程事实完全可归属），
  业务断言失败永不重试，恢复后按既有合同记 FLAKY。
- 单靶批与全部专项合同（route-smoke、W09、web-control、browser-sqlite、python-unittest、
  coordinator、pair、patrol/junit）沿用单靶进程观察语义，行为逐字节不变。

## 定向补验 / Targeted re-verification

对同一冻结 SHA 的失败/阻断/未执行/证据不完整义务，用现有入口生成机器可读补验计划
（不新增子命令）：

```bash
python3 scripts/auto_test.py execution-plan \
  --from-summary <prior-summary.json> --parent-plan <prior-plan.json> \
  --output reverify-plan.json
python3 scripts/auto_test.py execution-run --plan reverify-plan.json --artifact-dir ...
python3 scripts/auto_test.py execution-summary --plan reverify-plan.json \
  --results ... --output reverify-summary.json
```

- 派生计划 `{kind: reverify, parent: <完整父计划>, ...}`：父计划先经与新鲜计划相同的
  全量快照复算校验；子集只允许收窄（`selected ⊆ parent.selected`），实例合同不可变异，
  `reverify.parent_plan_sha256` 绑定父计划规范 JSON 摘要。
- 只重选未认证义务（状态非 PASS 的父计划已选实例）；跨 SHA 场景拒绝生成——源已变更
  时必须跑新计划，绝不把旧 SHA 的补验当回归。
- 补验摘要恒为 `scope: reverify`、`complete_regression: false`：部分补验永远不得宣称
  full 回归通过；完整回归只能由新鲜全量计划认证。
- 中断恢复：补验计划可重复执行（幂等）；部分结果在 reconciliation 里仍是 MISSING_RESULT
  阻断，不吞义务。

## 环境合同

### 宿主、FFI、产品

使用仓库固定 Flutter/Dart，先 `python3 scripts/check_sdk_compatibility.py` 再 `flutter pub get --enforce-lockfile`。冻结计划后只运行 `.github/scripts/ci_patch_path_deps.sh --check`，不在执行阶段改写依赖源码。
CI 的依赖准备复用 `ci_retry_build_downloads.sh`：`flutter pub get` 返回 69 且出现明确 Git DNS 失败，
或 Git clone 同时出现完整的 GnuTLS/OpenSSL 接收中断或 curl 18 截断证据、early EOF 与 invalid index-pack 时，最多执行三次，间隔 10/20 秒。
参数、锁文件校验与最终失败码保持不变；认证、证书、校验和及依赖解析错误不因此重试。
这只恢复执行前的依赖下载，不重跑测试或改变 FLAKY 判定。
CI uses bounded retries for observed Git transport failures during package preparation, preserves
arguments and final failure codes, and never retries test assertions through this helper.
Android APK/AAB 的 Maven Central 429 重试边界见
[构建说明](../build-and-release.md#ci-maven-下载限流--ci-maven-download-rate-limiting)。
iOS 配置阶段的 Specs Git 传输重试见
[CocoaPods 边界](../build-and-release.md#ci-cocoapods-specs-下载中断--ci-cocoapods-specs-transport-failures)。
Build download retries do not count as business test execution or Native QR acceptance evidence.
专用测试 checkout 可用 `.github/scripts/ci_gen_env.sh` 生成合成 loopback 配置，不复制真实配置。
SQLite FFI 需可加载的宿主动态库；Linux 需让动态加载器找到 `libsqlite3.so`，例如安装
`libsqlite3-dev`。加密库沿用 `.github/scripts/ci_build_vod.sh` 按锁定插件构建，
`FRB_DART_LOAD_EXTERNAL_LIBRARY_NATIVE_LIB_DIR` 指向库目录；真实加载仍需机器事件验证。
FTS v38 草稿的宿主、Chrome/WASM 和原生 SQLCipher 三类验收及注册前阻塞，见
[SQLite 迁移验证矩阵](../sqlite-migration-test-matrix.md#消息-fts-v38-的注册前验证--message-fts-v38-admission)。
原生草稿使用合成临时库，属于显式 offline 目标；它不需要后端账号，但仍要求合格设备和
真实加密驱动。The FTS draft's offline classification removes backend prerequisites, not native driver obligations.
框架产品合同需要并排 `imboy`、`imboyadmin` 源码（可指定 `IMBOY_BACKEND_ROOT`）；只读源码
不连接服务。当前 profile 以 manifest/生成物校验为准；额外 feature 需对应隔离构建，
不能仅添加 dart-define 冒充 full-selected。

### 隔离后端

`backend-contract` 按冻结产品配对真实 App 生成物与后端运行档：phase1_delivery 对应
`phase1_delivery`，full-selected 对应后端 manifest 的公开运行档 `standard`。产品 `required_features` 只要求编译；
目标 `required_features` 另要求运行时启用。备份合同保留两个产品分支，只有 full-selected
分支追加 e2ee 运行要求（`required_features_by_product` 展开到冻结实例，身份不增加 variant）。
隔离 opt-in、合成账号/签名材料、literal-loopback 及原前置门全部通过后，启动前直接读取
`/api/v1/app/manifest`（禁代理、禁重定向，3 秒 socket 超时、1 MiB 上限），核对已验证
App 七产物的 schema/hash/编译能力、冻结运行档及目标运行能力。manifest 原件及启动前
SHA 绑定 invocation、process receipt、attempt 与 related evidence；启动前再核原件，普通
batch 不以结束后动态采样覆盖。产品指纹只合并 canonical 服务身份，不含 generated_at、
原件路径或原件 SHA。下载核验完全离线，缺失、篡改或身份错误必须 BLOCKED，收据搬迁
仍有效；同身份基础设施恢复保持 FLAKY。manifest 只证明服务公开的合同身份，部署的
release/image/进程/数据归属仍须独立受控部署收据，不能据此证明任意二进制。


先准备可丢弃后端、数据库、合成账号/消息/群组；API/WS 必须显式提供字面 loopback 地址，
不能退回生产地址。Android 真机可为隔离服务建立明确端口转发。

```bash
export IMBOY_TEST_ISOLATED=true
export IMBOY_APP_ENV=local
export IMBOY_API_BASE_URL_OVERRIDE=http://127.0.0.1:9800
export IMBOY_WS_URL_OVERRIDE=ws://127.0.0.1:9800/api/v1/ws
# 从本地隔离 fixture 配置注入，不在文档中填写真实值：
# IMBOY_TEST_PHONE / IMBOY_TEST_PASSWORD
# IMBOY_SOLIDIFIED_KEY_OVERRIDE / IMBOY_SOLIDIFIED_KEY_IV_OVERRIDE
```

写操作另需允许合成数据写入，按目标 required_env 准备会话/群组/成员/peer 身份。
WS 缺密钥、账号、后端在执行前阻塞；运行时 skip 也不能变绿。

### Native QR 登录验收 / Native QR acceptance

Native QR 的合成组件测试与真实集成入口属于不同证据等级。
`test/unit_test/service/qr_login_persistence_test.dart` 使用合成 HTTP/SSE、内存偏好与安全存储替身；
其成功不能证明真实后端、Keychain、冷启动或 WebSocket 已通过。
首批真实 Native 入口限定 macOS 宽屏与隔离后端；没有把这些目标加入离线 `pr` profile。

| 入口 / Entry | 验证范围 / Scope |
| --- | --- |
| `integration_test/passport/web_login_acceptance_test.dart`，`AT-WL01`–`AT-WL07` | 每个 variant 独立 App 进程，避免前置密码登录留下的单例状态掩盖 QR 问题。 |
| 同一入口的 `AT-WL06` | 页面自动出码；API 模拟扫码者调用真实 scan/confirm；App 自己轮询领取；同一 QR token 的真实安全存储写读、资料、生产受保护 HTTP、自动真实 WS 握手。 |
| `integration_test/passport/native_qr_session_lifecycle_test.dart` | 同一 owned storage 的 `prepare` → `restore-logout` → `post-logout` 三进程恢复与本地退出持久性。 |

`AT-WL06` 的扫码者使用独立 DID 和显式 Android 平台标识，但仍是 API 测试客户端，
**不能写成真实手机相机扫码通过**。App 端保留真实设备 ID、Native OS、生产 HTTP/WS 与存储。
测试仅观察 App 的 status 领取响应，不额外领取一次性 QR 结果；不会替产品生成初始二维码、
注入资料、换用密码登录 token 或手动打开 WebSocket。资料、HTTP 与握手分别出结果，
有效 QR 凭据下的资料缺失不能阻止另外两项取证，也不能放宽成“有 UID 就通过”。

环境沿用上文 loopback、`APP_ENV=local`、签名材料与隔离账号合同，另需：

```bash
export IMBOY_EXECUTION_DEVICE_MACOS=macos
export TEST_ALLOW_BUSINESS_WRITES=true
export NQR_RUN_TAG="nqr-$(date -u +%Y%m%dT%H%M%SZ)"
# 显式提供 TEST_PHONE、TEST_PASSWORD、TEST_EXPECTED_UID、
# TEST_EXPECTED_NICKNAME、TEST_EXPECTED_AVATAR；资料期望必须非空。
# 此入口使用 type=account；TEST_PHONE 在这里承载隔离账号别名。
# 生命周期三个阶段还需固定以下两个值：
export NQR_CLIENT_SHA="$(git rev-parse HEAD)"
# NQR_BACKEND_SHA 必须来自已核实的实际部署收据，而非仅取源码 main。
```

后端必须实际部署包含 Native OS/DID token 合同的版本（至少包含后端 PR #72），
账号资料、设备注册和签名版本须匹配。写入范围包括 QR session、扫码登录和目标设备注册；
退出按真实页面行为执行。不得使用生产账号或把 `IMBOY_TEST_ISOLATED=true` 本身当成隔离证明。
测试不会自动部署后端，也不会创建合成账号。`NQR_CLIENT_SHA` / `NQR_BACKEND_SHA` 只防阶段间声明漂移；
它们不是运行二进制来源的证明，仍须归档 runner 源码指纹、产品指纹及实际后端部署收据。

使用既有执行器，报告目录在仓外。下列是已准备环境下的执行示例，不是执行证明：

```bash
python3 scripts/auto_test.py execution-plan --profile device-single --platform macos \
  --product-profile phase1_delivery \
  --target integration_test/passport/web_login_acceptance_test.dart \
  --variant AT-WL06 --output "$REPORT_DIR/native-qr-login-plan.json"
python3 scripts/auto_test.py execution-run --plan "$REPORT_DIR/native-qr-login-plan.json" \
  --artifact-dir "$REPORT_DIR/native-qr-login"

# 生命周期：先只运行 prepare，确认成功且旧 App PID 已退出后，
# 将 variant 与对应计划/报告名中的 prepare 改为 restore-logout，
# 最后改为 post-logout，依次执行。
# 三阶段保持同一 NQR_RUN_TAG、账号、客户端 SHA、后端部署与产品配置。
python3 scripts/auto_test.py execution-plan --profile device-single --platform macos \
  --product-profile phase1_delivery \
  --target integration_test/passport/native_qr_session_lifecycle_test.dart \
  --variant prepare --output "$REPORT_DIR/native-qr-prepare-plan.json"
python3 scripts/auto_test.py execution-run --plan "$REPORT_DIR/native-qr-prepare-plan.json" \
  --artifact-dir "$REPORT_DIR/native-qr-prepare"
```

`--variant` 是筛选器，不是阶段依赖编排器；不要把一次全 variant 批跑当成受控重启。
生命周期复用 `isolateH2NativeStorage` 的 owned scope、真实 Keychain/prefs/SQLCipher，
恢复时不会先调用退出或清缓存。成功收据仅保存身份/凭据摘要、阶段、SHA 声明与 PID；
后一阶段要求匹配且在 1 小时内的前序收据，并只读检查旧 PID 已不存在。
准备与恢复之间不能卸载 App、换 scope 或清理 owned storage；各阶段仍须正常 dispose App 并关闭 DB。
最后一次冷启动验证已退出后才清理 owned scope。
归档各阶段原始机器事件、退出码及脱敏收据；prepare 成功不是整条恢复/退出验收成功。
这证明独立进程冷启动；强制终止需要另行记录专用 App PID 的终止方式和恢复证据，不能由重复 `app.main()` 推导。

| 判定 / Verdict | 必要条件 / Required evidence |
| --- | --- |
| PASS | 所选检查点确实执行，真实响应与当前凭据/设备一致，断言成功；生命周期阶段与来源证据完整。 |
| FAIL | 环境完整而自动出码、资料、凭据、导航、HTTP、自动握手或真实退出行为不符合断言。不能通过测试主动补状态消除失败。 |
| BLOCKED | 缺环境、签名/账号未就绪、缺前序收据、旧进程仍活跃或无法验证等使目标行为未被执行。运行时环境中止由 unexpected skip 保留为 BLOCKED，零执行与全跳过均不能 PASS。 |

HTTP 正例使用生产 `/api/v1/user_device/page`，核对实际请求的 QR token、DID 与 Native OS。
负例用独立传输保留正确设备签名，只移除或替换 Authorization，避免 App 的 401 拦截器主动退出：
无 Authorization 应为 HTTP 401 / code 401；畸形 token 应为 HTTP 401 / code 706。
HTTP 200 / code 902 是先行设备签名门失败，不能代替 token 鉴权负例通过。
自动 WS 的 connected 必须来自 App 自己等待真实 channel ready 后的状态；此检查尚不证明业务帧往返。

下列验收仍需独立执行并保留证据，不能由上述目标的 PASS 代替：

- **真实手机确认**：相机扫码、确认账号/目标设备、成功页“已登录”与“我知道了”返回；错误账号、取消和过期码拒绝。
- **WS 业务往返与重连**：第二个隔离账号/服务端帧追踪证明同一 Native 身份真实收发；不以本地 connected 状态替代业务消息。
- **设备/token 撤销**：先证明同一未过期 token 可访问 HTTP/WS，再从另一活跃设备删除 Native DID；核对在线连接关闭、旧 HTTP 401/code 401、新 WS 握手 HTTP 401 且 `x-token-error: device_revoked`。保留另一设备正例/后端健康证据。`kick` 仅断开连接，不能代替删除或撤销。
- **撤销后同 DID 再登录**：新 token 可用，旧 token 仍必须拒绝，单独检验设备重新注册后的旧凭据复活风险。
- **退出后的服务器凭据状态**：本地退出清除 UID/token/资料及关闭 socket，并不证明服务器已撤销旧 token；必须重放退出前的旧 token 核验。不要用无 token 请求、fixture teardown 或测试额外 delete 来冒充产品退出行为。
- **有效期与账户隔离**：有效期内跨进程恢复和 token 真正过期后的处理分别执行；保留 A→B 及迟到响应不回填旧账户的真实证据。

The macOS targets use the real application, native namespaced storage and an isolated
backend. Each AT-WL case has its own process. AT-WL06 uses an API-driven scanner identity;
it does not exercise a phone camera. The test observes the App's single-use QR claim and
checks credential persistence, a nonempty fixture profile, protected HTTP and an automatic
real WebSocket handshake without repairing application state. These are separate checkpoints.

Run the lifecycle variants explicitly in order with one owned scope and unchanged source,
product and backend identity. A preceding successful receipt and an absent old PID are
required before the next process. Cleanup follows the post-logout assertions. Declared SHAs
bind stages but do not attest the deployed binaries. Preserve runner/deployment receipts,
machine events and exit codes. Missing prerequisites or skipped checks remain BLOCKED;
application mismatches are FAIL. No result here establishes forced-kill recovery, physical
camera scanning, WebSocket message roundtrips, revocation or server-side logout invalidation.
Those require the separate scenarios above, including replay of the original token after
device deletion, re-registration and logout. Never substitute fixture cleanup or a missing
token request for product revocation evidence.

### 设备、双端、Patrol

显式配置 `IMBOY_TEST_DEVICE` 或 `IMBOY_EXECUTION_DEVICE_ANDROID/IOS/MACOS`；发现时核对平台，
Android 沿用真机约束。配对角色配置 `IMBOY_EXECUTION_DEVICE_SENDER/RECEIVER/FINAL`，RTC
配置 `CALLER/CALLEE`；角色凭证用 `IMBOY_<ROLE>_TEST_PHONE/TEST_PASSWORD`，不能误用同一身份。
跨端向量沿用 Android sender → macOS receiver → Android final；RTC 双端并发并先等接收就绪。
前置角色失败会阻塞依赖角色。j16c 消息注入和 j28b 旧客户端原本依赖仓库外 fixture，需提供
`IMBOY_DND_PAIR_DRIVER` / `IMBOY_DND_PAIR_DRIVER_SHA256` 或
`IMBOY_LEGACY_PAIR_DRIVER` / `IMBOY_LEGACY_PAIR_DRIVER_SHA256`。路径必须是现存 Python
脚本的绝对路径且哈希一致，脚本在同一隔离环境中接收 `--target`、`--primary-log`、
`--orchestration`，输出标准 machine 事件；缺脚本/哈希为 ENV_MISSING。主目标和 companion
都通过才可签发该角色通过，不能用旧单端日志替代对端证据。Patrol 独立读取本次 JUnit，旧 XML、仅启动成功、零 Dart 用例、
意外 skip 都不通过。iOS 原生工程仍遵守保留区规则。

### Golden

设置 `IMBOY_GOLDEN_ENVIRONMENT` 指向环境 JSON，声明 platform/frameworkRevision/engineRevision、
fonts 文件 SHA-256，及 baselines 按 target 列出的基线文件 SHA-256。`baselines` 始终只接受
仓内文件；普通 `fonts` 也限于仓内。实际 import 闭包使用 `golden_font_loader.dart` 的目标
（当前 p1/p2/p3 及 `test/enterprise_oa/t15_enterprise_layout_test.dart`）必须额外绑定
该 loader 真正加载的全部字体，不能用无关仓内字体替代：

- 文本字体使用 `kGoldenFontAssets` 已登记的精确绝对路径、SHA-256 和非空许可说明。
  manifest 的 `fonts` 必须包含该路径且哈希与源码一致。
- 图标字体从 `kGoldenIconFontAssets` 严格读取 literal path/family，并按路径去重。
  manifest 的 `fonts` 必须包含全部实际路径，由基线维护者固定各文件 SHA-256。
  当前是 MaterialIcons 和 Cupertino 两个文件；后者注册两个 family。
- 只有这些已登记的精确路径可作为仓外字体；任意路径、别名或仓内 symlink 越界均不获例外。
  缺文本/图标文件、字节与哈希不符、清单漏项或登记格式不明确均为 ENV_MISSING。
  执行器不复制、下载或提交系统字体，也不允许图标缺失后静默降级为方块。
- 使用该 loader 的 Golden 还校验真实 `flutter --version --machine` 的 frameworkVersion
  与 `kFlutterVersionPin` 一致，并核对清单的 frameworkRevision/engineRevision。
  当前专项登记为 Flutter 3.50.0；普通 PR 使用 3.50.0，PR 成功不能证明该像素环境就绪。
  原有本机字体路径和专项准备见 [专项 fixture 说明](specialist-fixtures.md)。

预检通过只证明声明的输入当前可用，像素通过仍须实际比较已批准基线并核验机器事件。
CI 不能直接跳过后算通过。回归不生成/更新基线。显式 `flutter test <target> --update-goldens`
只用于基线维护，产物须人工审查，该命令成功不是像素回归通过。

验收三目标、MC owned session/coordinator、租约及专项 fixture 的字段与解除步骤，见
[专项 fixture 与证据合同](specialist-fixtures.md)。

## 手动工作流与修改后验证

`integration_test.yml` 仅手动，默认生成计划；执行需带 `imboy-test` 标签的隔离 self-hosted
runner；多产品执行可预配置 `IMBOY_EXECUTION_WORKTREE` 为同一提交的独立产品 worktree，防止 checkout 覆盖已准备的生成物。该目录仍接受完整源码/产品指纹校验。完整配对拓扑将 platform 选为 `all`，所选 product 必须与该 runner 预先准备的生成物一致。环境不齐不恢复自动触发。已不存在脚本的旧 YAML automation 入口由此接替。
离线 Web 由主 PR 矩阵负责执行；手动工作流的 `profile=web` 仅作已准备 runner 上的专项重跑，
不改变真实后端、Golden、设备/双端/Patrol 的隔离环境合同与手动执行用途。
手动 Golden 先用 SDK 检查的 `--dart-only` 核验源码钉版一致性与 Dart 依赖约束，再由统一 Golden preflight 核验实际 Flutter 钉版、framework/engine 和基线环境；其他 profile 仍执行完整 SDK 检查。
修改后运行对应工具、归属和业务验证，回复分别报告静态清单、工具、Flutter、后端契约、
设备/双端、完整回归等级。缺环境时继续独立验证，列出解除条件，不把模拟 runner 当业务验证。
