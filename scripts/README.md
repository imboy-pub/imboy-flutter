# Scripts

本目录只保留稳定命令入口和这些入口所需的内部实现。新增脚本前先判断它是公开命令、内部实现还是测试代码；不要仅按语言或文件扩展名分类。

## 稳定入口

| 用途 | 入口 |
|---|---|
| 自动化测试计划、执行和证据 | `auto_test.py` |
| 统一测试兼容入口 | `run_test_suite.sh` |
| pre-push 门禁 | `pre_push_gate.sh` |
| SQLite 迁移门禁 | `run_sqlite_migration_gate.sh` |
| Android / iOS / Play 构建 | `build_android_apk.sh`、`build_ios.sh`、`build_play_aab.sh` |
| 多客户白标构建 | `buildapp.sh` |
| Web Shell 验证 | `verify_web_shell.sh` |
| 架构、依赖和交付检查 | `check_*.dart`、`check_*.py`、`check_*.sh` |
| 专项 QA / 设备验证 | `oa_*_gate.py`、`oneclick_login_e2e.sh`、`qa_personal_history_web.mjs`、`mc22_owned_coordinator.py` |
| 代码生成 | `apply_brand.dart`、`generate_error_code.dart`、`regen_protobuf.sh` |

公开入口的现有路径是兼容契约。重构内部实现时优先保持入口不变；确需改名时，必须同步迁移调用方和文档，并评估是否需要兼容包装器。

## 内部目录

| 目录 | 职责 |
|---|---|
| `auto_test_lib/` | 统一测试执行器的实现模块，不放测试用例 |
| `build/buildapp/` | buildapp 的内部工具：Scheme、App Group、PNG 和收据证据处理 |
| `checks/` | 脚本目录治理及仓库脚本布局检查 |
| `quality/` | analyzer、文件规模等质量门及其基线；基线只能由对应脚本更新 |
| `../test/tooling/` | 所有脚本自身的单元测试、合同测试、buildapp 测试与 fixtures |

## 测试和构建文档

- [测试执行合同](../docs/testing/execution.md)
- [测试目录规则](../test/CLAUDE.md)
- [构建与发布](../docs/build-and-release.md)
- [客户白标构建](../docs/build/customer-build.md)
- [质量门说明](./quality/README.md)

## 规则

- `scripts/` 根目录只放稳定命令入口、必要配置和本导航文件；新增根文件必须先更新白名单与本页。
- `*_test.py`、测试 fixture 和测试 runner 放在 `test/tooling/`，不得放进 `scripts/` 或 `auto_test_lib/`。
- 测试计划和业务测试归属以 `test/auto_test/execution_contract.json` 为准；不要另建第二套 runner 或手工测试清单。
- CI 专用脚本放在 `.github/scripts/`，不搬入本目录。
- Flutter 官方 `integration_test/`、`test_driver/` 和 Dart 项目工具 `tool/` 保持原位置。
- 具体约束见 [AGENTS.md](./AGENTS.md)。
