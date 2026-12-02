# Scripts Agent Rules

本文件是 `scripts/**` 的局部工程合同。修改本目录前同时阅读根级 `CLAUDE.md` 和本文件；修改测试代码时还要阅读 `test/CLAUDE.md` 与 `docs/testing/execution.md`。

## Ownership

1. `scripts/` 根目录只允许稳定、可被开发者或 CI 直接调用的命令入口及明确必要的配置。
2. 新的内部实现放入职责目录；不得把内部 helper、临时探针或测试代码直接放到根目录。
3. `scripts/auto_test.py` 是唯一统一测试计划/执行入口；`scripts/auto_test_lib/` 只放执行实现，不放 `*_test.py`。
4. buildapp 的运行时 helper 放在 `scripts/build/buildapp/`；buildapp 测试、fixture 和 runner 放在 `test/tooling/buildapp/`。
5. 脚本自身的测试统一放在 `test/tooling/<domain>/`，并纳入 `test/auto_test/execution_contract.json` 的既有 tooling 规则。
6. `scripts/quality/` 的基线与门禁是受控质量资产；不得手工改基线或为使 CI 变绿而放宽门禁。
7. GitHub Actions 专用辅助程序留在 `.github/scripts/`；不要与本地稳定 CLI 混放。

## Change protocol

- 移动、重命名或删除脚本前，检索并核对所有调用方：Shell、Python/Dart imports、Make/配置、GitHub Actions、GitCode、Lefthook、文档和脚本内部相对路径。
- 同步更新 `test/auto_test/execution_contract.json`、命令参考、权威操作文档和 CI path filters。
- 若入口对外使用，优先保留旧路径的兼容包装器；不能留下指向已删除路径的死包装器。
- 不因名称相似而合并不同职责的检查器、门禁或测试。
- 删除一次性工具前，必须证明没有有效调用方、没有尚需复验的验收证据，并记录替代方案或删除理由。
- 归档优先于删除，但归档工具不得进入默认 CI、安装、构建或发布流程。
- 不改变业务行为、签名/发布策略、测试 profile、凭据策略或产品功能来完成目录整理。

## Safety and portability

- 测试数据库、账号、设备和服务必须使用明确隔离的测试配置；禁止生产默认值和生产回退。
- 不提交真实凭据、客户资源、设备标识或生产数据。
- Shell 入口必须保持项目声明的平台兼容性，尤其 macOS 自带 Bash 3.2；不要依赖 Bash 4+ 数组语义。
- 使用参数数组和明确的工作目录；避免拼接命令字符串或依赖调用者当前目录。
- 生成物、临时日志、截图和报告默认放在仓外或明确的 build 输出目录。

## Required validation

根据改动范围至少执行：

- `python3 scripts/checks/check_script_layout.py`
- `python3 scripts/auto_test.py execution-check`
- `python3 scripts/auto_test.py execution-plan --profile tooling`
- 对应的 tooling 测试、buildapp 测试和 shell/Python 语法检查
- 受影响的 GitHub Actions / GitCode workflow 和文档路径检查

最终 PR 必须报告真实执行的命令、退出码、未执行项目及原因；不能把静态阅读或 API 写入当作测试通过。
