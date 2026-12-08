# IMBoy ECC 使用案例 / Flutter

 > 本文是可直接复制到 Codex 会话的 ECC 使用案例库。每个案例均可独立复制，以 `$skill-name` 开头。本文先定义可复用的 A/B/C 公共模板，再列出仓库专属约束和 ECC 场景案例。执行时组合“公共档位模板 + 场景专项内容 + 仓库专属约束”；避免在每个案例重复完整流程。C 档支持前后端联调、仅前端、仅后端三种测试模式。
>
> **使用约定**
> - 在已安装 ECC 的 Codex 会话中，复制单个案例的完整代码块执行。
> - 先确认当前工作目录和目标仓库；跨仓案例需明确各仓库实际 checkout 路径。
> - 仓库内 AGENTS.md、CLAUDE.md、项目架构文档、测试执行合同和安全规则优先于 ECC 通用建议。
> - 提示词中的“只读”案例不得修改文件；实施案例仅允许修改当前任务必需文件。
> - 默认不得 commit、push、合并、部署、执行生产写入或接触真实用户数据；需要时另行授权。
> - 不得通过删除/弱化测试、扩大 skip、关闭门禁或伪造证据制造 PASS。
> - 报告实际执行的命令、退出码、结果、未执行项和证据位置；未执行不得声称通过。
> - A/B 档必须覆盖 Backend、Flutter、Admin 的业务链路、接口/数据契约、联调和验收；只修改确有必要的仓库，但评估所有实际消费者。
> - C 档必须明确选择前后端联调测试、仅前端测试或仅后端测试之一；不得以 Mock 或单仓测试冒充端到端验收。
> - 客户场景必须读取 docs/reference/feature-status.md、CLAUDE.md、DESIGN.md 和当前生成的功能 manifest；区分源码存在、编译选入、服务端运行时开关、真实设备验收四个层次。
> - 当前一期音视频只选入已登录 App 用户的一对一 rtc；rtc_group 需独立编译选入且同时通过运行时开关，本次组合未选入；访客和 Web 坐席音视频不随之开放。
> - SQLite 迁移唯一真源为 lib/service/migrations/manifest_all.dart；assets/migrations/*.sql 与 embedded 常量是生成物，不得直接编辑。
>
> **案例编号全局唯一**：ECC-001 至 ECC-133。七个仓库按职责分配；四个产品仓与三个独立基础设施仓分层维护，后端主仓提供统一索引。

## 本仓库范围

本文件包含 Flutter 工程案例 13 个，以及 Flutter 客户场景复刻/功能迭代案例 15 个；合计 28 个（ECC-002、023–034、090–101、117–118、124）。

> **时间估算说明**：时间为单个案例的一次 A/B/C 模式执行预算，包含仓库阅读、代码分析、必要实施及相关验证；不是保证完成时间。A/B/C 只能选择一种执行。30 分钟及以上建议安排 ZCODE 闲时任务。遇到缺少设备、数据库、凭据、外部服务或需求决策时，应报告 BLOCKED/NOT RUN，不能为了符合预算而跳过验证。复杂度按当前仓库结构与案例提示词范围估算，实际会随工作树状态、测试环境和缺陷数量变化。
## 三档位公共提示词（所有 ECC 案例共用）

### 使用方式

执行任一 A/B/C 案例时，必须组合：本文对应公共档位模板、该 ECC 案例的业务场景/Skills/专项检查项，以及本文仓库专属约束。不得只复制场景专项内容而忽略公共模板。当前仓库是任务发起方和本仓库实现主责方，不代表任务可以缩减为单端任务。只修改确有必要的仓库，但必须评估 Backend、Flutter、Admin 所有实际消费者。三仓使用同一业务目标和验收口径，不要求无关仓库产生无意义改动。

### A · 新增功能：全栈业务交付

**适用目标：** 新增完整业务能力或扩展已有能力，交付范围覆盖适用的前端、后端、接口/数据契约、联调和验收。

**输入信息：** 业务场景与需求、用户角色/权限、目标流程、业务规则/状态机、涉及端和模块、参考 Issue/PR/文档、数据规模及验收指标。信息不足时列出阻塞项；涉及产品决策、安全边界或破坏兼容的选择不得自行假设。

**执行要求：**
1. 读取三个仓库相关的 main 或明确指定基线、HEAD、工作区状态、AGENTS.md/CLAUDE.md、架构/模块地图、接口合同和测试合同；保护已有未提交改动。
2. 盘点现有功能，明确 CURRENT/TARGET/LOCKED/UNKNOWN/NOT_VERIFIED，先复用，不重复造 API、数据模型、组件或状态管理。
3. 建立用户旅程、业务不变量、状态机、正常/异常路径、权限和数据归属；绘制实际三仓提供方/消费方矩阵。
4. 实施前核对 REST/WS、请求响应字段、类型/可空性、错误码、枚举、分页、时间、ID、事件/ACK、数据库与本地存储、迁移和旧版本兼容。契约真源以 Backend 实际路由/实现、OpenAPI/协议和三端对齐文档为准；没有必要的契约变化应说明复用现有定义。
5. 按依赖顺序协作：Backend 负责服务端业务、权限、REST/WS、数据库；Flutter 负责 App 页面、状态、Repository、本地数据和平台适配；Admin 负责管理页面、管理 API 消费、模块边界和管理交互。各仓只修改自身职责范围。
6. 先写能区分正确/错误行为的测试，再实施。涉及公共 API/WS、数据库结构、权限语义、E2EE、安全边界或破坏兼容的变化，先提交方案并请求确认。
7. 完成真实联调：客户端请求、认证授权、业务处理、持久化、响应解析、页面/本地状态、事件/ACK/多端同步（适用时）；验证权限拒绝、非法输入、重复提交、超时、重试、并发和恢复。
8. 运行各仓适用的单测、集成、契约、静态检查及 E2E/真机测试。Mock 可辅助验证，不得替代真实服务端联调。

**交付物：** 需求与用户旅程、三仓职责/影响矩阵、接口和数据契约、迁移兼容说明、各端改动文件、测试矩阵与真实命令/退出码、联调证据、风险及未验证项。

**验收标准：** 需求行为逐项有实现或不适用证据；提供方与消费者契约一致；数据、权限和状态正确；相关测试及门禁通过；适用的真实端到端链路通过。未执行的设备、外部服务、人工验收标记 BLOCKED/NOT RUN/NOT VERIFIED，不得宣称完整交付。

### B · 优化现有功能：全栈链路治理

**适用目标：** 修复缺陷、优化体验/性能/可靠性/安全，或独立复审旧 AI 模型生成的实现。不得为了重写而重写。

**输入信息：** 业务场景、当前问题、复现步骤、期望行为、涉及端/模块、Issue/PR、兼容与安全约束、验收指标。

**执行要求：**
1. 读取三个仓库相关基线和规则，保护工作区；还原实际链路：用户入口→前端状态→REST/WS→Backend Handler→Logic→DS→Repo→数据库→响应/事件→客户端状态（按功能裁剪，不得臆造不存在的环节）。
2. 标记 CURRENT/TARGET/LOCKED/UNKNOWN/NOT_VERIFIED，记录改动前行为、契约、数据、权限、错误、测试和性能基线。
3. 独立核验真实实现，不信任旧模型自评、注释或测试数量；每项发现提供文件/行号、证据、复现、根因、影响、风险和受影响消费者。
4. 判定根因属于前端、后端、契约、数据库还是跨端状态；列明必须修改和只需回归的仓库。
5. 优先增加/修正失败测试，再实施最小行为保持修复。检查字段/可空性漂移、序列化、查询与持久化不一致、权限绕过、缓存/竞态、幂等/重试、副作用、异常吞掉和历史兼容。
6. 契约变化必须同步评估所有实际消费者、版本兼容、迁移、回滚和部署顺序；公共 API/WS、数据库、权限、E2EE、安全或用户可见语义变化先请求确认。
7. 完成跨端契约回归和适用真实联调；未修改的消费者也必须有适用的兼容验证。
8. 性能优化应以可重复的相同环境对比指标；不得通过丢数据、跳过 ACK、放宽安全、降低测试阈值或隐藏异常换取指标。

**交付物：** 完整调用链、改动前基线、问题/根因证据、三仓影响矩阵、最小修复、契约/迁移说明、改动前后测试和性能对比、联调证据、遗留风险。

**验收标准：** 原问题可复现且根因已解决；目标行为正确；接口及数据语义兼容；所有实际消费者通过适用回归；真实联调通过；没有未批准行为变化。未验证事项明确列出。

### C · 测试功能：先选测试模式

**必须选择且只选择一种模式：C1 前后端联调测试、C2 仅前端测试、C3 仅后端测试。** 输入未指定时先询问，不得自行猜测。默认只测试、不修改业务实现；发现缺陷先保留复现证据和最小修复建议，另行授权后才实施。

#### C1 · 前后端联调测试

**适用场景：** 完整业务验收、真实 REST/WS、数据库与客户端一致性、多端同步、权限及故障恢复。

**输入信息：** Backend/客户端版本与地址、API/WS 契约、隔离环境、合成账号/数据、角色权限、测试步骤和业务断言。

**关键要求：** 使用真实服务端和客户端请求；验证认证授权、数据隔离、持久化、响应解析、UI/本地状态、事件/ACK（适用时）；覆盖正常、拒绝、非法输入、重复、并发、超时、重试和恢复。Mock 不得代替真实联调。

**交付物：** 版本/环境清单、契约对照、用例及逐项结果、脱敏请求响应/日志、数据库和客户端状态证据、缺陷复现及责任仓库。

**验收标准：** 真实请求完成目标流程，服务端数据和客户端状态一致，权限及异常行为符合合同；关键断言有可复核证据。未执行的真机或外部服务测试不得 PASS。

#### C2 · 仅前端测试

**适用场景：** 后端不可用或明确不在范围内；验证 Flutter/Admin 页面、组件、状态管理、本地数据、API 适配和交互。

**输入信息：** 前端仓库/平台、模块/页面、真实 API/WS 契约、Mock/Stub/Fixture、设备/浏览器、预期交互与状态。

**关键要求：** Mock 必须忠实真实契约；覆盖加载/成功/空/错误/超时/重试/权限、表单、路由、并发、重复提交、组件销毁/过期响应和本地状态。Flutter 另核对 feature gate、迁移和平台差异；Admin 另核对 public.ts、EntityId、缓存及 RBAC 展示。不得把 Mock 结果作为后端证据。

**交付物：** 测试范围、需求到用例映射、Mock 与契约对照、命令/退出码、报告/截图、缺陷及待联调事项。

**验收标准：** 适用的前端单测/组件/Widget/E2E 通过，交互与状态正确；真实网络、后端和服务端持久化明确标记 NOT VERIFIED。

#### C3 · 仅后端测试

**适用场景：** REST/WS、业务逻辑、数据库/事务/迁移、权限、安全、幂等、并发、消息可靠性和恢复。

**输入信息：** Backend 版本、路由/API/WS 契约、隔离数据库/环境、合成数据、角色权限矩阵、业务状态机和断言。

**关键要求：** 从真实路由和 Handler 验证，遵守 Handler→Logic→DS→Repo；覆盖正常/异常/边界/非法输入、权限、真实持久化、事务、错误码、兼容、重复/并发/恢复；WS 核对 Action 注册、路由、事件和 ACK。Mock Repo 不得冒充数据库集成证据，禁止生产数据。

**交付物：** 调用链和测试资产矩阵、API/WS 契约结果、数据库/事务证据、命令/退出码/测试数量、缺陷复现和受影响消费者。

**验收标准：** 适用 EUnit、Common Test、API/数据库集成及契约测试通过，权限和数据不变量正确；客户端真实联调标记 NOT VERIFIED。

#### C 档共用纪律

复用已有测试和 TEST-ID；不得复制重复用例、删断言、扩大 skip、降低阈值或伪造 PASS。逐项报告 PASS/FAIL/BLOCKED/NOT RUN/NOT APPLICABLE，记录真实命令、退出码、数量和证据。不得输出密码、JWT、私钥或敏感数据。测试通过不自动等于业务验收通过。
## Flutter 仓库专属执行约束

- 技术栈：Flutter 3.50.0 / Dart 3.13+、Riverpod、go_router、MVVM + Repository、Dio、WebSocket/WebRTC、SQLite/SQLCipher。
- Flutter 负责 App 页面、客户端状态、Repository/API/WS 消费、本地数据和适用平台体验；Backend 和 Admin 内部实现由各自仓库负责。
- API/WS 以 Backend 实际路由和契约为准；不得编造字段、枚举、错误码或状态。TSID 使用原生 64 位整数语义；普通消息 ID 是不透明字符串；消息排序使用服务端序列字段。
- 时间、分页、响应信封、重试和 ACK 按字段/端点合同处理；不得通过重试写请求制造重复副作用。
- 功能开放必须检查编译期产品面、manifest、本地硬关闭、远程 feature gate、用户权限和业务前置条件。不得手改 generated_product_features.dart 等生成物。
- SQLite 迁移唯一真源为 lib/service/migrations/manifest_all.dart；不得直接编辑生成 SQL/embedded 常量。验证旧库升级、数据保留和恢复。
- 测试遵循 docs/testing/execution.md，统一使用 scripts/auto_test.py execution-*；scripts/run_test_suite.sh 仅兼容转发。区分 Mock、backend-contract、真实设备和 full 回归；offline CI 不能代表 full 通过。
- 按适用平台验证 Android/iOS/macOS/Web；遵守 DESIGN.md、无障碍、深色模式和真机要求。交付明确平台覆盖及未验证事项。
## 案例清单

### 项目理解与架构分析

#### ECC-002 · Flutter 多端架构梳理

**预计执行时间：45 分钟**（单次执行；包含代码阅读、定向实施/分析与相关验证）

**Skills：** `codebase-onboarding`

```text
$codebase-onboarding

只读分析 imboy-flutter。梳理 Android、iOS、macOS、Web 架构，重点分析 Riverpod、go_router、MVVM、Repository、SQLite/SQLCipher、WebSocket、WebRTC、E2EE 和平台适配。输出真实入口、模块地图、关键调用链、现有硬约束和技术债，不创建文件。
```

### Flutter 多端客户端

#### ECC-023 · 新增聊天消息功能

**预计执行时间：60 分钟**（单次执行；包含代码阅读、定向实施/分析与相关验证）

**Skills：** `dart-flutter-patterns` · `tdd-workflow`

```text
$dart-flutter-patterns $tdd-workflow

在 imboy-flutter 新增指定聊天消息功能。先检查 messaging 模块、MessagingFacade、MessageRepository、消息模型和 UI 组件。遵循 Riverpod、Repository 和模块公开边界。先写测试再实现，复用已有能力，完成后运行对应测试。
```

#### ECC-024 · Riverpod 状态管理治理

**预计执行时间：45 分钟**（单次执行；包含代码阅读、定向实施/分析与相关验证）

**Skills：** `flutter-dart-code-review` · `change-impact`

```text
$flutter-dart-code-review $change-impact

审计 Riverpod 状态管理。检查 Provider 生命周期、重复请求、无效刷新、异步竞态、状态污染和跨账号状态泄漏。找出可复现问题，提出最小改进方案；未经授权不做全局重构。
```

#### ECC-025 · SQLite 数据库迁移

**预计执行时间：60 分钟**（单次执行；包含代码阅读、定向实施/分析与相关验证）

**Skills：** `change-impact` · `tdd-workflow` · `test-collaboration`

```text
$change-impact $tdd-workflow $test-collaboration

审查或实施 SQLite 数据库迁移。以 lib/service/migrations/manifest_all.dart 为唯一真源，检查版本升级、降级、旧数据保留、账号隔离、事务中断和重放。运行对应 sqlite migration gate，不维护旁路迁移副本。
```

#### ECC-026 · E2EE 密钥备份与恢复

**预计执行时间：90 分钟**（单次执行；包含代码阅读、定向实施/分析与相关验证）

**Skills：** `security-review` · `test-collaboration`

```text
$security-review $test-collaboration

审计 E2EE 密钥备份、恢复、导入、导出和设备切换流程。检查密钥生命周期、加密边界、错误恢复、敏感日志和账号隔离。列出真实代码路径与测试缺口，不读取、打印或修改真实密钥和用户数据。
```

#### ECC-027 · WebSocket 重连和消息 ACK

**预计执行时间：60 分钟**（单次执行；包含代码阅读、定向实施/分析与相关验证）

**Skills：** `change-impact` · `tdd-workflow`

```text
$change-impact $tdd-workflow

分析客户端 WebSocket 断线重连、登录恢复、消息 ACK、重复消息去重和离线同步。覆盖网络切换、应用后台恢复、设备切换和连接连续失败场景。优先复用现有服务和测试框架，先补回归测试。
```

[Flutter #87 模型对照实验](experiments/flutter-87/README.md)提供固定的握手任务、五项独立验收和历史版本校准。

#### ECC-028 · 附件上传断点续传

**预计执行时间：90 分钟**（单次执行；包含代码阅读、定向实施/分析与相关验证）

**Skills：** `tdd-workflow` · `module-regression`

```text
$tdd-workflow $module-regression

审查附件上传任务持久化检查点和恢复逻辑。检查任务重启、重复上传、网络中断、文件变化、账号切换及服务端确认。复用 attachment_upload_task 机制，不重复实现任务队列。
```

#### ECC-029 · 四平台行为差异

**预计执行时间：60 分钟**（单次执行；包含代码阅读、定向实施/分析与相关验证）

**Skills：** `test-collaboration` · `parallel-execution-optimizer`

```text
$test-collaboration $parallel-execution-optimizer

分析 Android、iOS、macOS、Web 测试覆盖。按系统权限、SQLite、WebSocket、WebRTC、文件系统和推送拆分测试义务。使用 test/auto_test/execution_contract.json 生成精确矩阵。缺设备或环境标记 BLOCKED，不得判定 PASS。
```

#### ECC-030 · Widget 无障碍检查

**预计执行时间：20 分钟**（单次执行；包含代码阅读、定向实施/分析与相关验证）

**Skills：** `flutter-dart-code-review` · `test-collaboration`

```text
$flutter-dart-code-review $test-collaboration

检查核心聊天、联系人、群组、登录页面的 Semantics、焦点顺序、键盘操作、屏幕阅读器和触控目标。结合 DESIGN.md 和现有 UI 测试约束，输出真实问题及回归用例。
```

#### ECC-031 · 路由与登录守卫

**预计执行时间：45 分钟**（单次执行；包含代码阅读、定向实施/分析与相关验证）

**Skills：** `dart-flutter-patterns` · `tdd-workflow`

```text
$dart-flutter-patterns $tdd-workflow

审计 go_router 路由、登录状态、权限守卫、深链接和退出登录跳转。验证未登录访问、Token 失效、账号切换、页面恢复和非法路由。优先扩展已有路由体系，不引入第二套路由机制。
```

#### ECC-032 · PR/Full 测试计划

**预计执行时间：60 分钟**（单次执行；包含代码阅读、定向实施/分析与相关验证）

**Skills：** `test-collaboration` · `verification-loop`

```text
$test-collaboration $verification-loop

分析 test/auto_test/execution_contract.json 和 docs/testing/execution.md。为当前变更生成精确 PR 验证计划，列出目标、平台、依赖、命令、预期证据和阻塞条件。不得用 all_tests.dart 或零执行结果冒充全量回归。
```

#### ECC-033 · Flutter 模块边界治理

**预计执行时间：60 分钟**（单次执行；包含代码阅读、定向实施/分析与相关验证）

**Skills：** `module-governance` · `module-regression`

```text
$module-governance $module-regression

审计 lib/modules、lib/page 和 infrastructure 依赖边界。检查 public.dart、Facade、Repository Port 和第三方依赖使用。结合 scripts/check_boundaries.dart 找出实际违规，给出按风险排序的治理计划。
```

#### ECC-034 · Flutter 多端发布验收

**预计执行时间：90 分钟**（单次执行；包含代码阅读、定向实施/分析与相关验证）

**Skills：** `production-audit` · `deployment-patterns`

```text
$production-audit $deployment-patterns

审计 Android、iOS、macOS、Web 发布链路。检查 SDK 锁定、构建配置、签名、依赖、版本号、产物、平台差异和回滚方案。区分 CI 已验证、本地已验证和尚未验证内容。不得执行发布。
```


## IMBoy 客户端业务场景复刻（Flutter）

> 本组面向客户业务场景复刻。每个场景提供三条独立提示词：A 新增功能；B 优化现有功能（重点适用于新模型复审旧 AI 代码）；C 测试现有功能。将提示词中的“客户”替换为具体客户、行业、角色和目标流程。



#### ECC-090 · 客户聊天 App 复刻方案

**预计执行时间（单选一种模式）：A 新增功能 90 分钟 · B 优化现有功能 60 分钟 · C 测试现有功能 45 分钟**

**场景：** 个人即时通讯客户端体验

**A · 新增功能 · `product-capability` + `orch-add-feature` + `dart-flutter-patterns` + `tdd-workflow`**

```text
$product-capability $orch-add-feature $dart-flutter-patterns $tdd-workflow
执行前必须读取本文“A · 新增功能”公共模板，并与本案例专项内容组合；本代码块提供 Skills、场景输入和专项要求，不重复公共流程。

业务场景：客户聊天 App 复刻方案（个人即时通讯客户端体验）。客户信息：[填写客户行业、用户角色、业务目标、关键流程、特殊业务规则、数据规模和验收指标]。本次范围：[填写具体端、模块、功能切片]。

任务：为该场景新增功能。

先核对当前仓库 HEAD、工作区状态、AGENTS.md/CLAUDE.md、DESIGN.md、docs/reference/feature-status.md、docs/README.md、API/WS/数据契约、真实代码和测试。以当前编译 profile、服务端运行时 feature gate 和真实设备证据区分 CURRENT、PLANNED、LOCKED、UNKNOWN、NOT_VERIFIED；不能把入口、源码或测试存在等同于功能已开放或端到端交付。

当前代码/测试定位锚点：lib/modules/messaging/、lib/page/chat/、lib/page/conversation/；integration_test/chat/、integration_test/two_client/、integration_test/demo_flow/dual_account_message_flow_test.dart。重点核对消息收发、ACK、离线同步、会话列表和多账号/多设备一致性。

读取该场景对应的领域概念、路由/接口、数据模型、Flutter/Admin 消费入口和现有测试，先做能力盘点：哪些可直接复用、哪些可通过配置组合、哪些确实缺失。不得重复造轮子或把未开放能力当作已交付。

为真正缺失的能力形成 capability contract：角色与权限、用户旅程、状态机、输入输出、数据归属、API/WS、迁移兼容、失败恢复、观测和验收标准。客户输入不完整时列出阻塞问题并停在方案阶段；需求明确时按 orch-add-feature 的计划门禁执行，先写失败测试再实现最小差异。Riverpod、MVVM/Repository、public.dart、SQLite migration manifest、WebSocket/WebRTC、DESIGN.md 和平台差异。

运行相关定向测试和契约/架构门禁。只修改批准范围，不 commit、不 push、不合并、不部署。
```

**B · 优化现有功能 / 新模型复审旧 AI 代码 · `brownfield-retrospective` + `flutter-dart-code-review` + `tdd-workflow` + `verification-loop`**

```text
$brownfield-retrospective $flutter-dart-code-review $tdd-workflow $verification-loop
执行前必须读取本文“B · 优化现有功能”公共模板，并与本案例专项内容组合；本代码块提供 Skills、场景输入和专项要求，不重复公共流程。

业务场景：客户聊天 App 复刻方案（个人即时通讯客户端体验）。客户信息：[填写客户行业、用户角色、业务目标、关键流程、特殊业务规则、数据规模和验收指标]。本次范围：[填写具体端、模块、功能切片]。

任务：优化现有功能，重点用于新一代 AI 模型复审和改进旧 AI 模型生成的代码。

先核对当前仓库 HEAD、工作区状态、AGENTS.md/CLAUDE.md、DESIGN.md、docs/reference/feature-status.md、docs/README.md、API/WS/数据契约、真实代码和测试。以当前编译 profile、服务端运行时 feature gate 和真实设备证据区分 CURRENT、PLANNED、LOCKED、UNKNOWN、NOT_VERIFIED；不能把入口、源码或测试存在等同于功能已开放或端到端交付。

当前代码/测试定位锚点：lib/modules/messaging/、lib/page/chat/、lib/page/conversation/；integration_test/chat/、integration_test/two_client/、integration_test/demo_flow/dual_account_message_flow_test.dart。重点核对消息收发、ACK、离线同步、会话列表和多账号/多设备一致性。

按 brownfield-retrospective 的 slice-first 方法，把范围限制在约 15 个文件或 2000 行以内。不要信任旧模型自评、注释或现有测试完整性；独立重建真实行为、调用链、数据流、权限边界、失败路径、并发/竞态、资源生命周期和跨端契约，建立改动前测试/性能/错误行为基线。

重点检查：逻辑正确性、边界条件、异常处理、幂等与重试、安全、性能热点、重复/过度抽象、可维护性和跨端一致性；特别排查只改响应未改查询/持久化、只修主路径漏掉其他分支、字段/可空性漂移、异常吞掉、UI-only 权限、mock 通过但真实路径失败、测试与实现共享错误假设等 AI 常见盲点。

每项发现提供文件/行号、证据、影响、风险和最小修复方案。优先行为保持型优化；先新增/修正测试证明问题，再做最小改动。涉及公共 API/WS、数据库结构、E2EE、权限语义或用户可见行为变化时先请求确认。Riverpod、MVVM/Repository、public.dart、SQLite migration manifest、WebSocket/WebRTC、DESIGN.md 和平台差异。

先在会话中输出基线和差距清单；不要自动创建 docs/retro 或重复报告。对范围内明确且行为保持的改进可以实施；完成后运行相关测试、静态检查和 diff review，报告改动前后证据与未验证项。不 commit、不 push、不合并、不部署。
```

**C · 测试现有功能 · `test-collaboration` + `ai-regression-testing` + `verification-loop`**

```text
$test-collaboration $ai-regression-testing $verification-loop
执行前必须读取本文“C · 测试功能”公共模板，并与本案例专项内容组合；本代码块提供 Skills、场景输入和专项要求，不重复公共流程。

业务场景：客户聊天 App 复刻方案（个人即时通讯客户端体验）。客户信息：[填写客户行业、用户角色、业务目标、关键流程、特殊业务规则、数据规模和验收指标]。本次范围：[填写具体端、模块、功能切片]。

任务：测试现有功能，独立验证旧 AI 模型生成的实现。

先核对当前仓库 HEAD、工作区状态、AGENTS.md/CLAUDE.md、DESIGN.md、docs/reference/feature-status.md、docs/README.md、API/WS/数据契约、真实代码和测试。以当前编译 profile、服务端运行时 feature gate 和真实设备证据区分 CURRENT、PLANNED、LOCKED、UNKNOWN、NOT_VERIFIED；不能把入口、源码或测试存在等同于功能已开放或端到端交付。

当前代码/测试定位锚点：lib/modules/messaging/、lib/page/chat/、lib/page/conversation/；integration_test/chat/、integration_test/two_client/、integration_test/demo_flow/dual_account_message_flow_test.dart。重点核对消息收发、ACK、离线同步、会话列表和多账号/多设备一致性。

先不要修改业务实现。盘点该场景已有单元、集成、契约、E2E、平台/设备测试和 CI 门禁，建立“需求/不变量 → 测试资产或 TEST-ID → 命令 → 证据”矩阵。覆盖正常路径、权限拒绝、非法输入、边界值、重复请求、并发、超时、故障恢复、旧数据兼容和跨端行为。

针对 AI 生成代码特别检查 mock/sandbox 与真实路径不一致、数据库查询/写入字段遗漏、序列化遗漏、仅测 happy path、异常吞掉、重试重复副作用和测试 fixture 迎合实现。只新增有区分力的测试，不复制重复用例、不降低阈值、不扩大 skip。docs/testing/execution.md、test/auto_test/execution_contract.json 和现有单元/Widget/集成测试；缺少真机标 BLOCKED。

逐项报告 PASS/FAIL/BLOCKED/NOT RUN、真实命令、退出码、测试数量和证据位置。发现缺陷先提供复现和最小修复建议；未经授权不修改业务代码。不得把未执行或环境缺失标记为 PASS。
```

#### ECC-091 · 客户社群 App 复刻方案

**预计执行时间（单选一种模式）：A 新增功能 90 分钟 · B 优化现有功能 60 分钟 · C 测试现有功能 45 分钟**

**场景：** 群组协作客户端体验

**A · 新增功能 · `product-capability` + `orch-add-feature` + `dart-flutter-patterns` + `tdd-workflow`**

```text
$product-capability $orch-add-feature $dart-flutter-patterns $tdd-workflow
执行前必须读取本文“A · 新增功能”公共模板，并与本案例专项内容组合；本代码块提供 Skills、场景输入和专项要求，不重复公共流程。

业务场景：客户社群 App 复刻方案（群组协作客户端体验）。客户信息：[填写客户行业、用户角色、业务目标、关键流程、特殊业务规则、数据规模和验收指标]。本次范围：[填写具体端、模块、功能切片]。

任务：为该场景新增功能。

先核对当前仓库 HEAD、工作区状态、AGENTS.md/CLAUDE.md、DESIGN.md、docs/reference/feature-status.md、docs/README.md、API/WS/数据契约、真实代码和测试。以当前编译 profile、服务端运行时 feature gate 和真实设备证据区分 CURRENT、PLANNED、LOCKED、UNKNOWN、NOT_VERIFIED；不能把入口、源码或测试存在等同于功能已开放或端到端交付。

当前代码/测试定位锚点：lib/modules/group_collab/、lib/page/group/、lib/page/contact/；integration_test/group/、integration_test/demo_flow/group_collaboration_flow_test.dart、group_creation_management_flow_test.dart、group_member_role_flow_test.dart。重点核对群创建、成员权限、邀请/退出、群公告、日程、任务和投票。

读取该场景对应的领域概念、路由/接口、数据模型、Flutter/Admin 消费入口和现有测试，先做能力盘点：哪些可直接复用、哪些可通过配置组合、哪些确实缺失。不得重复造轮子或把未开放能力当作已交付。

为真正缺失的能力形成 capability contract：角色与权限、用户旅程、状态机、输入输出、数据归属、API/WS、迁移兼容、失败恢复、观测和验收标准。客户输入不完整时列出阻塞问题并停在方案阶段；需求明确时按 orch-add-feature 的计划门禁执行，先写失败测试再实现最小差异。Riverpod、MVVM/Repository、public.dart、SQLite migration manifest、WebSocket/WebRTC、DESIGN.md 和平台差异。

运行相关定向测试和契约/架构门禁。只修改批准范围，不 commit、不 push、不合并、不部署。
```

**B · 优化现有功能 / 新模型复审旧 AI 代码 · `brownfield-retrospective` + `flutter-dart-code-review` + `tdd-workflow` + `verification-loop`**

```text
$brownfield-retrospective $flutter-dart-code-review $tdd-workflow $verification-loop
执行前必须读取本文“B · 优化现有功能”公共模板，并与本案例专项内容组合；本代码块提供 Skills、场景输入和专项要求，不重复公共流程。

业务场景：客户社群 App 复刻方案（群组协作客户端体验）。客户信息：[填写客户行业、用户角色、业务目标、关键流程、特殊业务规则、数据规模和验收指标]。本次范围：[填写具体端、模块、功能切片]。

任务：优化现有功能，重点用于新一代 AI 模型复审和改进旧 AI 模型生成的代码。

先核对当前仓库 HEAD、工作区状态、AGENTS.md/CLAUDE.md、DESIGN.md、docs/reference/feature-status.md、docs/README.md、API/WS/数据契约、真实代码和测试。以当前编译 profile、服务端运行时 feature gate 和真实设备证据区分 CURRENT、PLANNED、LOCKED、UNKNOWN、NOT_VERIFIED；不能把入口、源码或测试存在等同于功能已开放或端到端交付。

当前代码/测试定位锚点：lib/modules/group_collab/、lib/page/group/、lib/page/contact/；integration_test/group/、integration_test/demo_flow/group_collaboration_flow_test.dart、group_creation_management_flow_test.dart、group_member_role_flow_test.dart。重点核对群创建、成员权限、邀请/退出、群公告、日程、任务和投票。

按 brownfield-retrospective 的 slice-first 方法，把范围限制在约 15 个文件或 2000 行以内。不要信任旧模型自评、注释或现有测试完整性；独立重建真实行为、调用链、数据流、权限边界、失败路径、并发/竞态、资源生命周期和跨端契约，建立改动前测试/性能/错误行为基线。

重点检查：逻辑正确性、边界条件、异常处理、幂等与重试、安全、性能热点、重复/过度抽象、可维护性和跨端一致性；特别排查只改响应未改查询/持久化、只修主路径漏掉其他分支、字段/可空性漂移、异常吞掉、UI-only 权限、mock 通过但真实路径失败、测试与实现共享错误假设等 AI 常见盲点。

每项发现提供文件/行号、证据、影响、风险和最小修复方案。优先行为保持型优化；先新增/修正测试证明问题，再做最小改动。涉及公共 API/WS、数据库结构、E2EE、权限语义或用户可见行为变化时先请求确认。Riverpod、MVVM/Repository、public.dart、SQLite migration manifest、WebSocket/WebRTC、DESIGN.md 和平台差异。

先在会话中输出基线和差距清单；不要自动创建 docs/retro 或重复报告。对范围内明确且行为保持的改进可以实施；完成后运行相关测试、静态检查和 diff review，报告改动前后证据与未验证项。不 commit、不 push、不合并、不部署。
```

**C · 测试现有功能 · `test-collaboration` + `ai-regression-testing` + `verification-loop`**

```text
$test-collaboration $ai-regression-testing $verification-loop
执行前必须读取本文“C · 测试功能”公共模板，并与本案例专项内容组合；本代码块提供 Skills、场景输入和专项要求，不重复公共流程。

业务场景：客户社群 App 复刻方案（群组协作客户端体验）。客户信息：[填写客户行业、用户角色、业务目标、关键流程、特殊业务规则、数据规模和验收指标]。本次范围：[填写具体端、模块、功能切片]。

任务：测试现有功能，独立验证旧 AI 模型生成的实现。

先核对当前仓库 HEAD、工作区状态、AGENTS.md/CLAUDE.md、DESIGN.md、docs/reference/feature-status.md、docs/README.md、API/WS/数据契约、真实代码和测试。以当前编译 profile、服务端运行时 feature gate 和真实设备证据区分 CURRENT、PLANNED、LOCKED、UNKNOWN、NOT_VERIFIED；不能把入口、源码或测试存在等同于功能已开放或端到端交付。

当前代码/测试定位锚点：lib/modules/group_collab/、lib/page/group/、lib/page/contact/；integration_test/group/、integration_test/demo_flow/group_collaboration_flow_test.dart、group_creation_management_flow_test.dart、group_member_role_flow_test.dart。重点核对群创建、成员权限、邀请/退出、群公告、日程、任务和投票。

先不要修改业务实现。盘点该场景已有单元、集成、契约、E2E、平台/设备测试和 CI 门禁，建立“需求/不变量 → 测试资产或 TEST-ID → 命令 → 证据”矩阵。覆盖正常路径、权限拒绝、非法输入、边界值、重复请求、并发、超时、故障恢复、旧数据兼容和跨端行为。

针对 AI 生成代码特别检查 mock/sandbox 与真实路径不一致、数据库查询/写入字段遗漏、序列化遗漏、仅测 happy path、异常吞掉、重试重复副作用和测试 fixture 迎合实现。只新增有区分力的测试，不复制重复用例、不降低阈值、不扩大 skip。docs/testing/execution.md、test/auto_test/execution_contract.json 和现有单元/Widget/集成测试；缺少真机标 BLOCKED。

逐项报告 PASS/FAIL/BLOCKED/NOT RUN、真实命令、退出码、测试数量和证据位置。发现缺陷先提供复现和最小修复建议；未经授权不修改业务代码。不得把未执行或环境缺失标记为 PASS。
```

#### ECC-092 · 客户内容频道 App 复刻方案

**预计执行时间（单选一种模式）：A 新增功能 90 分钟 · B 优化现有功能 60 分钟 · C 测试现有功能 45 分钟**

**场景：** 频道订阅客户端体验

**A · 新增功能 · `product-capability` + `orch-add-feature` + `dart-flutter-patterns` + `tdd-workflow`**

```text
$product-capability $orch-add-feature $dart-flutter-patterns $tdd-workflow
执行前必须读取本文“A · 新增功能”公共模板，并与本案例专项内容组合；本代码块提供 Skills、场景输入和专项要求，不重复公共流程。

业务场景：客户内容频道 App 复刻方案（频道订阅客户端体验）。客户信息：[填写客户行业、用户角色、业务目标、关键流程、特殊业务规则、数据规模和验收指标]。本次范围：[填写具体端、模块、功能切片]。

任务：为该场景新增功能。

先核对当前仓库 HEAD、工作区状态、AGENTS.md/CLAUDE.md、DESIGN.md、docs/reference/feature-status.md、docs/README.md、API/WS/数据契约、真实代码和测试。以当前编译 profile、服务端运行时 feature gate 和真实设备证据区分 CURRENT、PLANNED、LOCKED、UNKNOWN、NOT_VERIFIED；不能把入口、源码或测试存在等同于功能已开放或端到端交付。

当前代码/测试定位锚点：lib/modules/channel_content/、lib/page/channel/；integration_test/channel/、integration_test/demo_flow/channel_creator_flow_test.dart、paid_channel_flow_test.dart、channel_readonly_flow_test.dart。核对频道发布、订阅、评论、订单/付费与只读访问边界。

读取该场景对应的领域概念、路由/接口、数据模型、Flutter/Admin 消费入口和现有测试，先做能力盘点：哪些可直接复用、哪些可通过配置组合、哪些确实缺失。不得重复造轮子或把未开放能力当作已交付。

为真正缺失的能力形成 capability contract：角色与权限、用户旅程、状态机、输入输出、数据归属、API/WS、迁移兼容、失败恢复、观测和验收标准。客户输入不完整时列出阻塞问题并停在方案阶段；需求明确时按 orch-add-feature 的计划门禁执行，先写失败测试再实现最小差异。Riverpod、MVVM/Repository、public.dart、SQLite migration manifest、WebSocket/WebRTC、DESIGN.md 和平台差异。

运行相关定向测试和契约/架构门禁。只修改批准范围，不 commit、不 push、不合并、不部署。
```

**B · 优化现有功能 / 新模型复审旧 AI 代码 · `brownfield-retrospective` + `flutter-dart-code-review` + `tdd-workflow` + `verification-loop`**

```text
$brownfield-retrospective $flutter-dart-code-review $tdd-workflow $verification-loop
执行前必须读取本文“B · 优化现有功能”公共模板，并与本案例专项内容组合；本代码块提供 Skills、场景输入和专项要求，不重复公共流程。

业务场景：客户内容频道 App 复刻方案（频道订阅客户端体验）。客户信息：[填写客户行业、用户角色、业务目标、关键流程、特殊业务规则、数据规模和验收指标]。本次范围：[填写具体端、模块、功能切片]。

任务：优化现有功能，重点用于新一代 AI 模型复审和改进旧 AI 模型生成的代码。

先核对当前仓库 HEAD、工作区状态、AGENTS.md/CLAUDE.md、DESIGN.md、docs/reference/feature-status.md、docs/README.md、API/WS/数据契约、真实代码和测试。以当前编译 profile、服务端运行时 feature gate 和真实设备证据区分 CURRENT、PLANNED、LOCKED、UNKNOWN、NOT_VERIFIED；不能把入口、源码或测试存在等同于功能已开放或端到端交付。

当前代码/测试定位锚点：lib/modules/channel_content/、lib/page/channel/；integration_test/channel/、integration_test/demo_flow/channel_creator_flow_test.dart、paid_channel_flow_test.dart、channel_readonly_flow_test.dart。核对频道发布、订阅、评论、订单/付费与只读访问边界。

按 brownfield-retrospective 的 slice-first 方法，把范围限制在约 15 个文件或 2000 行以内。不要信任旧模型自评、注释或现有测试完整性；独立重建真实行为、调用链、数据流、权限边界、失败路径、并发/竞态、资源生命周期和跨端契约，建立改动前测试/性能/错误行为基线。

重点检查：逻辑正确性、边界条件、异常处理、幂等与重试、安全、性能热点、重复/过度抽象、可维护性和跨端一致性；特别排查只改响应未改查询/持久化、只修主路径漏掉其他分支、字段/可空性漂移、异常吞掉、UI-only 权限、mock 通过但真实路径失败、测试与实现共享错误假设等 AI 常见盲点。

每项发现提供文件/行号、证据、影响、风险和最小修复方案。优先行为保持型优化；先新增/修正测试证明问题，再做最小改动。涉及公共 API/WS、数据库结构、E2EE、权限语义或用户可见行为变化时先请求确认。Riverpod、MVVM/Repository、public.dart、SQLite migration manifest、WebSocket/WebRTC、DESIGN.md 和平台差异。

先在会话中输出基线和差距清单；不要自动创建 docs/retro 或重复报告。对范围内明确且行为保持的改进可以实施；完成后运行相关测试、静态检查和 diff review，报告改动前后证据与未验证项。不 commit、不 push、不合并、不部署。
```

**C · 测试现有功能 · `test-collaboration` + `ai-regression-testing` + `verification-loop`**

```text
$test-collaboration $ai-regression-testing $verification-loop
执行前必须读取本文“C · 测试功能”公共模板，并与本案例专项内容组合；本代码块提供 Skills、场景输入和专项要求，不重复公共流程。

业务场景：客户内容频道 App 复刻方案（频道订阅客户端体验）。客户信息：[填写客户行业、用户角色、业务目标、关键流程、特殊业务规则、数据规模和验收指标]。本次范围：[填写具体端、模块、功能切片]。

任务：测试现有功能，独立验证旧 AI 模型生成的实现。

先核对当前仓库 HEAD、工作区状态、AGENTS.md/CLAUDE.md、DESIGN.md、docs/reference/feature-status.md、docs/README.md、API/WS/数据契约、真实代码和测试。以当前编译 profile、服务端运行时 feature gate 和真实设备证据区分 CURRENT、PLANNED、LOCKED、UNKNOWN、NOT_VERIFIED；不能把入口、源码或测试存在等同于功能已开放或端到端交付。

当前代码/测试定位锚点：lib/modules/channel_content/、lib/page/channel/；integration_test/channel/、integration_test/demo_flow/channel_creator_flow_test.dart、paid_channel_flow_test.dart、channel_readonly_flow_test.dart。核对频道发布、订阅、评论、订单/付费与只读访问边界。

先不要修改业务实现。盘点该场景已有单元、集成、契约、E2E、平台/设备测试和 CI 门禁，建立“需求/不变量 → 测试资产或 TEST-ID → 命令 → 证据”矩阵。覆盖正常路径、权限拒绝、非法输入、边界值、重复请求、并发、超时、故障恢复、旧数据兼容和跨端行为。

针对 AI 生成代码特别检查 mock/sandbox 与真实路径不一致、数据库查询/写入字段遗漏、序列化遗漏、仅测 happy path、异常吞掉、重试重复副作用和测试 fixture 迎合实现。只新增有区分力的测试，不复制重复用例、不降低阈值、不扩大 skip。docs/testing/execution.md、test/auto_test/execution_contract.json 和现有单元/Widget/集成测试；缺少真机标 BLOCKED。

逐项报告 PASS/FAIL/BLOCKED/NOT RUN、真实命令、退出码、测试数量和证据位置。发现缺陷先提供复现和最小修复建议；未经授权不修改业务代码。不得把未执行或环境缺失标记为 PASS。
```

#### ECC-093 · 客户动态社区 App 复刻方案

**预计执行时间（单选一种模式）：A 新增功能 90 分钟 · B 优化现有功能 60 分钟 · C 测试现有功能 45 分钟**

**场景：** 朋友圈客户端体验

**A · 新增功能 · `product-capability` + `orch-add-feature` + `dart-flutter-patterns` + `tdd-workflow`**

```text
$product-capability $orch-add-feature $dart-flutter-patterns $tdd-workflow
执行前必须读取本文“A · 新增功能”公共模板，并与本案例专项内容组合；本代码块提供 Skills、场景输入和专项要求，不重复公共流程。

业务场景：客户动态社区 App 复刻方案（朋友圈客户端体验）。客户信息：[填写客户行业、用户角色、业务目标、关键流程、特殊业务规则、数据规模和验收指标]。本次范围：[填写具体端、模块、功能切片]。

任务：为该场景新增功能。

先核对当前仓库 HEAD、工作区状态、AGENTS.md/CLAUDE.md、DESIGN.md、docs/reference/feature-status.md、docs/README.md、API/WS/数据契约、真实代码和测试。以当前编译 profile、服务端运行时 feature gate 和真实设备证据区分 CURRENT、PLANNED、LOCKED、UNKNOWN、NOT_VERIFIED；不能把入口、源码或测试存在等同于功能已开放或端到端交付。

当前代码/测试定位锚点：lib/modules/moment_social/、lib/page/moment/；integration_test/moment/、integration_test/micro_community/、integration_test/demo_flow/moments_flow_test.dart。区分朋友圈与微社区的内容、可见性、互动、删除和举报流程。

读取该场景对应的领域概念、路由/接口、数据模型、Flutter/Admin 消费入口和现有测试，先做能力盘点：哪些可直接复用、哪些可通过配置组合、哪些确实缺失。不得重复造轮子或把未开放能力当作已交付。

为真正缺失的能力形成 capability contract：角色与权限、用户旅程、状态机、输入输出、数据归属、API/WS、迁移兼容、失败恢复、观测和验收标准。客户输入不完整时列出阻塞问题并停在方案阶段；需求明确时按 orch-add-feature 的计划门禁执行，先写失败测试再实现最小差异。Riverpod、MVVM/Repository、public.dart、SQLite migration manifest、WebSocket/WebRTC、DESIGN.md 和平台差异。

运行相关定向测试和契约/架构门禁。只修改批准范围，不 commit、不 push、不合并、不部署。
```

**B · 优化现有功能 / 新模型复审旧 AI 代码 · `brownfield-retrospective` + `flutter-dart-code-review` + `tdd-workflow` + `verification-loop`**

```text
$brownfield-retrospective $flutter-dart-code-review $tdd-workflow $verification-loop
执行前必须读取本文“B · 优化现有功能”公共模板，并与本案例专项内容组合；本代码块提供 Skills、场景输入和专项要求，不重复公共流程。

业务场景：客户动态社区 App 复刻方案（朋友圈客户端体验）。客户信息：[填写客户行业、用户角色、业务目标、关键流程、特殊业务规则、数据规模和验收指标]。本次范围：[填写具体端、模块、功能切片]。

任务：优化现有功能，重点用于新一代 AI 模型复审和改进旧 AI 模型生成的代码。

先核对当前仓库 HEAD、工作区状态、AGENTS.md/CLAUDE.md、DESIGN.md、docs/reference/feature-status.md、docs/README.md、API/WS/数据契约、真实代码和测试。以当前编译 profile、服务端运行时 feature gate 和真实设备证据区分 CURRENT、PLANNED、LOCKED、UNKNOWN、NOT_VERIFIED；不能把入口、源码或测试存在等同于功能已开放或端到端交付。

当前代码/测试定位锚点：lib/modules/moment_social/、lib/page/moment/；integration_test/moment/、integration_test/micro_community/、integration_test/demo_flow/moments_flow_test.dart。区分朋友圈与微社区的内容、可见性、互动、删除和举报流程。

按 brownfield-retrospective 的 slice-first 方法，把范围限制在约 15 个文件或 2000 行以内。不要信任旧模型自评、注释或现有测试完整性；独立重建真实行为、调用链、数据流、权限边界、失败路径、并发/竞态、资源生命周期和跨端契约，建立改动前测试/性能/错误行为基线。

重点检查：逻辑正确性、边界条件、异常处理、幂等与重试、安全、性能热点、重复/过度抽象、可维护性和跨端一致性；特别排查只改响应未改查询/持久化、只修主路径漏掉其他分支、字段/可空性漂移、异常吞掉、UI-only 权限、mock 通过但真实路径失败、测试与实现共享错误假设等 AI 常见盲点。

每项发现提供文件/行号、证据、影响、风险和最小修复方案。优先行为保持型优化；先新增/修正测试证明问题，再做最小改动。涉及公共 API/WS、数据库结构、E2EE、权限语义或用户可见行为变化时先请求确认。Riverpod、MVVM/Repository、public.dart、SQLite migration manifest、WebSocket/WebRTC、DESIGN.md 和平台差异。

先在会话中输出基线和差距清单；不要自动创建 docs/retro 或重复报告。对范围内明确且行为保持的改进可以实施；完成后运行相关测试、静态检查和 diff review，报告改动前后证据与未验证项。不 commit、不 push、不合并、不部署。
```

**C · 测试现有功能 · `test-collaboration` + `ai-regression-testing` + `verification-loop`**

```text
$test-collaboration $ai-regression-testing $verification-loop
执行前必须读取本文“C · 测试功能”公共模板，并与本案例专项内容组合；本代码块提供 Skills、场景输入和专项要求，不重复公共流程。

业务场景：客户动态社区 App 复刻方案（朋友圈客户端体验）。客户信息：[填写客户行业、用户角色、业务目标、关键流程、特殊业务规则、数据规模和验收指标]。本次范围：[填写具体端、模块、功能切片]。

任务：测试现有功能，独立验证旧 AI 模型生成的实现。

先核对当前仓库 HEAD、工作区状态、AGENTS.md/CLAUDE.md、DESIGN.md、docs/reference/feature-status.md、docs/README.md、API/WS/数据契约、真实代码和测试。以当前编译 profile、服务端运行时 feature gate 和真实设备证据区分 CURRENT、PLANNED、LOCKED、UNKNOWN、NOT_VERIFIED；不能把入口、源码或测试存在等同于功能已开放或端到端交付。

当前代码/测试定位锚点：lib/modules/moment_social/、lib/page/moment/；integration_test/moment/、integration_test/micro_community/、integration_test/demo_flow/moments_flow_test.dart。区分朋友圈与微社区的内容、可见性、互动、删除和举报流程。

先不要修改业务实现。盘点该场景已有单元、集成、契约、E2E、平台/设备测试和 CI 门禁，建立“需求/不变量 → 测试资产或 TEST-ID → 命令 → 证据”矩阵。覆盖正常路径、权限拒绝、非法输入、边界值、重复请求、并发、超时、故障恢复、旧数据兼容和跨端行为。

针对 AI 生成代码特别检查 mock/sandbox 与真实路径不一致、数据库查询/写入字段遗漏、序列化遗漏、仅测 happy path、异常吞掉、重试重复副作用和测试 fixture 迎合实现。只新增有区分力的测试，不复制重复用例、不降低阈值、不扩大 skip。docs/testing/execution.md、test/auto_test/execution_contract.json 和现有单元/Widget/集成测试；缺少真机标 BLOCKED。

逐项报告 PASS/FAIL/BLOCKED/NOT RUN、真实命令、退出码、测试数量和证据位置。发现缺陷先提供复现和最小修复建议；未经授权不修改业务代码。不得把未执行或环境缺失标记为 PASS。
```

#### ECC-094 · 客户登录/扫码登录/多账号体验

**预计执行时间（单选一种模式）：A 新增功能 90 分钟 · B 优化现有功能 60 分钟 · C 测试现有功能 45 分钟**

**场景：** 登录、账号和设备

**A · 新增功能 · `product-capability` + `orch-add-feature` + `dart-flutter-patterns` + `tdd-workflow`**

```text
$product-capability $orch-add-feature $dart-flutter-patterns $tdd-workflow
执行前必须读取本文“A · 新增功能”公共模板，并与本案例专项内容组合；本代码块提供 Skills、场景输入和专项要求，不重复公共流程。

业务场景：客户登录/扫码登录/多账号体验（登录、账号和设备）。客户信息：[填写客户行业、用户角色、业务目标、关键流程、特殊业务规则、数据规模和验收指标]。本次范围：[填写具体端、模块、功能切片]。

任务：为该场景新增功能。

先核对当前仓库 HEAD、工作区状态、AGENTS.md/CLAUDE.md、DESIGN.md、docs/reference/feature-status.md、docs/README.md、API/WS/数据契约、真实代码和测试。以当前编译 profile、服务端运行时 feature gate 和真实设备证据区分 CURRENT、PLANNED、LOCKED、UNKNOWN、NOT_VERIFIED；不能把入口、源码或测试存在等同于功能已开放或端到端交付。

当前代码/测试定位锚点：lib/modules/identity/、lib/page/passport/、lib/page/qrcode/、lib/page/scanner/；integration_test/auth/、integration_test/passport/、integration_test/scanner/、test/auto_test/specs/passport-login.json、passport-signup.json。核对密码/扫码/OIDC 等真实认证路径、多账号隔离、设备会话和登录失败恢复。

读取该场景对应的领域概念、路由/接口、数据模型、Flutter/Admin 消费入口和现有测试，先做能力盘点：哪些可直接复用、哪些可通过配置组合、哪些确实缺失。不得重复造轮子或把未开放能力当作已交付。

为真正缺失的能力形成 capability contract：角色与权限、用户旅程、状态机、输入输出、数据归属、API/WS、迁移兼容、失败恢复、观测和验收标准。客户输入不完整时列出阻塞问题并停在方案阶段；需求明确时按 orch-add-feature 的计划门禁执行，先写失败测试再实现最小差异。Riverpod、MVVM/Repository、public.dart、SQLite migration manifest、WebSocket/WebRTC、DESIGN.md 和平台差异。

运行相关定向测试和契约/架构门禁。只修改批准范围，不 commit、不 push、不合并、不部署。
```

**B · 优化现有功能 / 新模型复审旧 AI 代码 · `brownfield-retrospective` + `flutter-dart-code-review` + `tdd-workflow` + `verification-loop`**

```text
$brownfield-retrospective $flutter-dart-code-review $tdd-workflow $verification-loop
执行前必须读取本文“B · 优化现有功能”公共模板，并与本案例专项内容组合；本代码块提供 Skills、场景输入和专项要求，不重复公共流程。

业务场景：客户登录/扫码登录/多账号体验（登录、账号和设备）。客户信息：[填写客户行业、用户角色、业务目标、关键流程、特殊业务规则、数据规模和验收指标]。本次范围：[填写具体端、模块、功能切片]。

任务：优化现有功能，重点用于新一代 AI 模型复审和改进旧 AI 模型生成的代码。

先核对当前仓库 HEAD、工作区状态、AGENTS.md/CLAUDE.md、DESIGN.md、docs/reference/feature-status.md、docs/README.md、API/WS/数据契约、真实代码和测试。以当前编译 profile、服务端运行时 feature gate 和真实设备证据区分 CURRENT、PLANNED、LOCKED、UNKNOWN、NOT_VERIFIED；不能把入口、源码或测试存在等同于功能已开放或端到端交付。

当前代码/测试定位锚点：lib/modules/identity/、lib/page/passport/、lib/page/qrcode/、lib/page/scanner/；integration_test/auth/、integration_test/passport/、integration_test/scanner/、test/auto_test/specs/passport-login.json、passport-signup.json。核对密码/扫码/OIDC 等真实认证路径、多账号隔离、设备会话和登录失败恢复。

按 brownfield-retrospective 的 slice-first 方法，把范围限制在约 15 个文件或 2000 行以内。不要信任旧模型自评、注释或现有测试完整性；独立重建真实行为、调用链、数据流、权限边界、失败路径、并发/竞态、资源生命周期和跨端契约，建立改动前测试/性能/错误行为基线。

重点检查：逻辑正确性、边界条件、异常处理、幂等与重试、安全、性能热点、重复/过度抽象、可维护性和跨端一致性；特别排查只改响应未改查询/持久化、只修主路径漏掉其他分支、字段/可空性漂移、异常吞掉、UI-only 权限、mock 通过但真实路径失败、测试与实现共享错误假设等 AI 常见盲点。

每项发现提供文件/行号、证据、影响、风险和最小修复方案。优先行为保持型优化；先新增/修正测试证明问题，再做最小改动。涉及公共 API/WS、数据库结构、E2EE、权限语义或用户可见行为变化时先请求确认。Riverpod、MVVM/Repository、public.dart、SQLite migration manifest、WebSocket/WebRTC、DESIGN.md 和平台差异。

先在会话中输出基线和差距清单；不要自动创建 docs/retro 或重复报告。对范围内明确且行为保持的改进可以实施；完成后运行相关测试、静态检查和 diff review，报告改动前后证据与未验证项。不 commit、不 push、不合并、不部署。
```

**C · 测试现有功能 · `test-collaboration` + `ai-regression-testing` + `verification-loop`**

```text
$test-collaboration $ai-regression-testing $verification-loop
执行前必须读取本文“C · 测试功能”公共模板，并与本案例专项内容组合；本代码块提供 Skills、场景输入和专项要求，不重复公共流程。

业务场景：客户登录/扫码登录/多账号体验（登录、账号和设备）。客户信息：[填写客户行业、用户角色、业务目标、关键流程、特殊业务规则、数据规模和验收指标]。本次范围：[填写具体端、模块、功能切片]。

任务：测试现有功能，独立验证旧 AI 模型生成的实现。

先核对当前仓库 HEAD、工作区状态、AGENTS.md/CLAUDE.md、DESIGN.md、docs/reference/feature-status.md、docs/README.md、API/WS/数据契约、真实代码和测试。以当前编译 profile、服务端运行时 feature gate 和真实设备证据区分 CURRENT、PLANNED、LOCKED、UNKNOWN、NOT_VERIFIED；不能把入口、源码或测试存在等同于功能已开放或端到端交付。

当前代码/测试定位锚点：lib/modules/identity/、lib/page/passport/、lib/page/qrcode/、lib/page/scanner/；integration_test/auth/、integration_test/passport/、integration_test/scanner/、test/auto_test/specs/passport-login.json、passport-signup.json。核对密码/扫码/OIDC 等真实认证路径、多账号隔离、设备会话和登录失败恢复。

先不要修改业务实现。盘点该场景已有单元、集成、契约、E2E、平台/设备测试和 CI 门禁，建立“需求/不变量 → 测试资产或 TEST-ID → 命令 → 证据”矩阵。覆盖正常路径、权限拒绝、非法输入、边界值、重复请求、并发、超时、故障恢复、旧数据兼容和跨端行为。

针对 AI 生成代码特别检查 mock/sandbox 与真实路径不一致、数据库查询/写入字段遗漏、序列化遗漏、仅测 happy path、异常吞掉、重试重复副作用和测试 fixture 迎合实现。只新增有区分力的测试，不复制重复用例、不降低阈值、不扩大 skip。docs/testing/execution.md、test/auto_test/execution_contract.json 和现有单元/Widget/集成测试；缺少真机标 BLOCKED。

逐项报告 PASS/FAIL/BLOCKED/NOT RUN、真实命令、退出码、测试数量和证据位置。发现缺陷先提供复现和最小修复建议；未经授权不修改业务代码。不得把未执行或环境缺失标记为 PASS。
```

#### ECC-095 · 客户消息互动与效率工具

**预计执行时间（单选一种模式）：A 新增功能 90 分钟 · B 优化现有功能 60 分钟 · C 测试现有功能 45 分钟**

**场景：** 聊天消息丰富交互

**A · 新增功能 · `product-capability` + `orch-add-feature` + `dart-flutter-patterns` + `tdd-workflow`**

```text
$product-capability $orch-add-feature $dart-flutter-patterns $tdd-workflow
执行前必须读取本文“A · 新增功能”公共模板，并与本案例专项内容组合；本代码块提供 Skills、场景输入和专项要求，不重复公共流程。

业务场景：客户消息互动与效率工具（聊天消息丰富交互）。客户信息：[填写客户行业、用户角色、业务目标、关键流程、特殊业务规则、数据规模和验收指标]。本次范围：[填写具体端、模块、功能切片]。

任务：为该场景新增功能。

先核对当前仓库 HEAD、工作区状态、AGENTS.md/CLAUDE.md、DESIGN.md、docs/reference/feature-status.md、docs/README.md、API/WS/数据契约、真实代码和测试。以当前编译 profile、服务端运行时 feature gate 和真实设备证据区分 CURRENT、PLANNED、LOCKED、UNKNOWN、NOT_VERIFIED；不能把入口、源码或测试存在等同于功能已开放或端到端交付。

当前代码/测试定位锚点：lib/modules/enterprise/、lib/modules/enterprise_oa/、lib/modules/organization/、lib/page/workspace/；integration_test/enterprise/、integration_test/workspace/、test/organization/。核对组织目录、成员、OA 登录、工作台、工作空间权限与本地存储隔离。

读取该场景对应的领域概念、路由/接口、数据模型、Flutter/Admin 消费入口和现有测试，先做能力盘点：哪些可直接复用、哪些可通过配置组合、哪些确实缺失。不得重复造轮子或把未开放能力当作已交付。

为真正缺失的能力形成 capability contract：角色与权限、用户旅程、状态机、输入输出、数据归属、API/WS、迁移兼容、失败恢复、观测和验收标准。客户输入不完整时列出阻塞问题并停在方案阶段；需求明确时按 orch-add-feature 的计划门禁执行，先写失败测试再实现最小差异。Riverpod、MVVM/Repository、public.dart、SQLite migration manifest、WebSocket/WebRTC、DESIGN.md 和平台差异。

运行相关定向测试和契约/架构门禁。只修改批准范围，不 commit、不 push、不合并、不部署。
```

**B · 优化现有功能 / 新模型复审旧 AI 代码 · `brownfield-retrospective` + `flutter-dart-code-review` + `tdd-workflow` + `verification-loop`**

```text
$brownfield-retrospective $flutter-dart-code-review $tdd-workflow $verification-loop
执行前必须读取本文“B · 优化现有功能”公共模板，并与本案例专项内容组合；本代码块提供 Skills、场景输入和专项要求，不重复公共流程。

业务场景：客户消息互动与效率工具（聊天消息丰富交互）。客户信息：[填写客户行业、用户角色、业务目标、关键流程、特殊业务规则、数据规模和验收指标]。本次范围：[填写具体端、模块、功能切片]。

任务：优化现有功能，重点用于新一代 AI 模型复审和改进旧 AI 模型生成的代码。

先核对当前仓库 HEAD、工作区状态、AGENTS.md/CLAUDE.md、DESIGN.md、docs/reference/feature-status.md、docs/README.md、API/WS/数据契约、真实代码和测试。以当前编译 profile、服务端运行时 feature gate 和真实设备证据区分 CURRENT、PLANNED、LOCKED、UNKNOWN、NOT_VERIFIED；不能把入口、源码或测试存在等同于功能已开放或端到端交付。

当前代码/测试定位锚点：lib/modules/enterprise/、lib/modules/enterprise_oa/、lib/modules/organization/、lib/page/workspace/；integration_test/enterprise/、integration_test/workspace/、test/organization/。核对组织目录、成员、OA 登录、工作台、工作空间权限与本地存储隔离。

按 brownfield-retrospective 的 slice-first 方法，把范围限制在约 15 个文件或 2000 行以内。不要信任旧模型自评、注释或现有测试完整性；独立重建真实行为、调用链、数据流、权限边界、失败路径、并发/竞态、资源生命周期和跨端契约，建立改动前测试/性能/错误行为基线。

重点检查：逻辑正确性、边界条件、异常处理、幂等与重试、安全、性能热点、重复/过度抽象、可维护性和跨端一致性；特别排查只改响应未改查询/持久化、只修主路径漏掉其他分支、字段/可空性漂移、异常吞掉、UI-only 权限、mock 通过但真实路径失败、测试与实现共享错误假设等 AI 常见盲点。

每项发现提供文件/行号、证据、影响、风险和最小修复方案。优先行为保持型优化；先新增/修正测试证明问题，再做最小改动。涉及公共 API/WS、数据库结构、E2EE、权限语义或用户可见行为变化时先请求确认。Riverpod、MVVM/Repository、public.dart、SQLite migration manifest、WebSocket/WebRTC、DESIGN.md 和平台差异。

先在会话中输出基线和差距清单；不要自动创建 docs/retro 或重复报告。对范围内明确且行为保持的改进可以实施；完成后运行相关测试、静态检查和 diff review，报告改动前后证据与未验证项。不 commit、不 push、不合并、不部署。
```

**C · 测试现有功能 · `test-collaboration` + `ai-regression-testing` + `verification-loop`**

```text
$test-collaboration $ai-regression-testing $verification-loop
执行前必须读取本文“C · 测试功能”公共模板，并与本案例专项内容组合；本代码块提供 Skills、场景输入和专项要求，不重复公共流程。

业务场景：客户消息互动与效率工具（聊天消息丰富交互）。客户信息：[填写客户行业、用户角色、业务目标、关键流程、特殊业务规则、数据规模和验收指标]。本次范围：[填写具体端、模块、功能切片]。

任务：测试现有功能，独立验证旧 AI 模型生成的实现。

先核对当前仓库 HEAD、工作区状态、AGENTS.md/CLAUDE.md、DESIGN.md、docs/reference/feature-status.md、docs/README.md、API/WS/数据契约、真实代码和测试。以当前编译 profile、服务端运行时 feature gate 和真实设备证据区分 CURRENT、PLANNED、LOCKED、UNKNOWN、NOT_VERIFIED；不能把入口、源码或测试存在等同于功能已开放或端到端交付。

当前代码/测试定位锚点：lib/modules/enterprise/、lib/modules/enterprise_oa/、lib/modules/organization/、lib/page/workspace/；integration_test/enterprise/、integration_test/workspace/、test/organization/。核对组织目录、成员、OA 登录、工作台、工作空间权限与本地存储隔离。

先不要修改业务实现。盘点该场景已有单元、集成、契约、E2E、平台/设备测试和 CI 门禁，建立“需求/不变量 → 测试资产或 TEST-ID → 命令 → 证据”矩阵。覆盖正常路径、权限拒绝、非法输入、边界值、重复请求、并发、超时、故障恢复、旧数据兼容和跨端行为。

针对 AI 生成代码特别检查 mock/sandbox 与真实路径不一致、数据库查询/写入字段遗漏、序列化遗漏、仅测 happy path、异常吞掉、重试重复副作用和测试 fixture 迎合实现。只新增有区分力的测试，不复制重复用例、不降低阈值、不扩大 skip。docs/testing/execution.md、test/auto_test/execution_contract.json 和现有单元/Widget/集成测试；缺少真机标 BLOCKED。

逐项报告 PASS/FAIL/BLOCKED/NOT RUN、真实命令、退出码、测试数量和证据位置。发现缺陷先提供复现和最小修复建议；未经授权不修改业务代码。不得把未执行或环境缺失标记为 PASS。
```

#### ECC-096 · 客户媒体/位置消息场景

**预计执行时间（单选一种模式）：A 新增功能 90 分钟 · B 优化现有功能 60 分钟 · C 测试现有功能 45 分钟**

**场景：** 多媒体与位置共享

**A · 新增功能 · `product-capability` + `orch-add-feature` + `dart-flutter-patterns` + `tdd-workflow`**

```text
$product-capability $orch-add-feature $dart-flutter-patterns $tdd-workflow
执行前必须读取本文“A · 新增功能”公共模板，并与本案例专项内容组合；本代码块提供 Skills、场景输入和专项要求，不重复公共流程。

业务场景：客户媒体/位置消息场景（多媒体与位置共享）。客户信息：[填写客户行业、用户角色、业务目标、关键流程、特殊业务规则、数据规模和验收指标]。本次范围：[填写具体端、模块、功能切片]。

任务：为该场景新增功能。

先核对当前仓库 HEAD、工作区状态、AGENTS.md/CLAUDE.md、DESIGN.md、docs/reference/feature-status.md、docs/README.md、API/WS/数据契约、真实代码和测试。以当前编译 profile、服务端运行时 feature gate 和真实设备证据区分 CURRENT、PLANNED、LOCKED、UNKNOWN、NOT_VERIFIED；不能把入口、源码或测试存在等同于功能已开放或端到端交付。

当前代码/测试定位锚点：lib/modules/attachments/、lib/page/camera/、lib/page/chat/、lib/service/geo_regions/；integration_test/attachment_lifecycle_v5_test.dart、integration_test/uiux/location_recovery_native_test.dart、integration_test/uiux/location_poi_response_gate.dart。核对图片/文件上传下载、断点续传、附件授权、位置消息和宿主地区 SDK adapter。

读取该场景对应的领域概念、路由/接口、数据模型、Flutter/Admin 消费入口和现有测试，先做能力盘点：哪些可直接复用、哪些可通过配置组合、哪些确实缺失。不得重复造轮子或把未开放能力当作已交付。

为真正缺失的能力形成 capability contract：角色与权限、用户旅程、状态机、输入输出、数据归属、API/WS、迁移兼容、失败恢复、观测和验收标准。客户输入不完整时列出阻塞问题并停在方案阶段；需求明确时按 orch-add-feature 的计划门禁执行，先写失败测试再实现最小差异。Riverpod、MVVM/Repository、public.dart、SQLite migration manifest、WebSocket/WebRTC、DESIGN.md 和平台差异。

运行相关定向测试和契约/架构门禁。只修改批准范围，不 commit、不 push、不合并、不部署。
```

**B · 优化现有功能 / 新模型复审旧 AI 代码 · `brownfield-retrospective` + `flutter-dart-code-review` + `tdd-workflow` + `verification-loop`**

```text
$brownfield-retrospective $flutter-dart-code-review $tdd-workflow $verification-loop
执行前必须读取本文“B · 优化现有功能”公共模板，并与本案例专项内容组合；本代码块提供 Skills、场景输入和专项要求，不重复公共流程。

业务场景：客户媒体/位置消息场景（多媒体与位置共享）。客户信息：[填写客户行业、用户角色、业务目标、关键流程、特殊业务规则、数据规模和验收指标]。本次范围：[填写具体端、模块、功能切片]。

任务：优化现有功能，重点用于新一代 AI 模型复审和改进旧 AI 模型生成的代码。

先核对当前仓库 HEAD、工作区状态、AGENTS.md/CLAUDE.md、DESIGN.md、docs/reference/feature-status.md、docs/README.md、API/WS/数据契约、真实代码和测试。以当前编译 profile、服务端运行时 feature gate 和真实设备证据区分 CURRENT、PLANNED、LOCKED、UNKNOWN、NOT_VERIFIED；不能把入口、源码或测试存在等同于功能已开放或端到端交付。

当前代码/测试定位锚点：lib/modules/attachments/、lib/page/camera/、lib/page/chat/、lib/service/geo_regions/；integration_test/attachment_lifecycle_v5_test.dart、integration_test/uiux/location_recovery_native_test.dart、integration_test/uiux/location_poi_response_gate.dart。核对图片/文件上传下载、断点续传、附件授权、位置消息和宿主地区 SDK adapter。

按 brownfield-retrospective 的 slice-first 方法，把范围限制在约 15 个文件或 2000 行以内。不要信任旧模型自评、注释或现有测试完整性；独立重建真实行为、调用链、数据流、权限边界、失败路径、并发/竞态、资源生命周期和跨端契约，建立改动前测试/性能/错误行为基线。

重点检查：逻辑正确性、边界条件、异常处理、幂等与重试、安全、性能热点、重复/过度抽象、可维护性和跨端一致性；特别排查只改响应未改查询/持久化、只修主路径漏掉其他分支、字段/可空性漂移、异常吞掉、UI-only 权限、mock 通过但真实路径失败、测试与实现共享错误假设等 AI 常见盲点。

每项发现提供文件/行号、证据、影响、风险和最小修复方案。优先行为保持型优化；先新增/修正测试证明问题，再做最小改动。涉及公共 API/WS、数据库结构、E2EE、权限语义或用户可见行为变化时先请求确认。Riverpod、MVVM/Repository、public.dart、SQLite migration manifest、WebSocket/WebRTC、DESIGN.md 和平台差异。

先在会话中输出基线和差距清单；不要自动创建 docs/retro 或重复报告。对范围内明确且行为保持的改进可以实施；完成后运行相关测试、静态检查和 diff review，报告改动前后证据与未验证项。不 commit、不 push、不合并、不部署。
```

**C · 测试现有功能 · `test-collaboration` + `ai-regression-testing` + `verification-loop`**

```text
$test-collaboration $ai-regression-testing $verification-loop
执行前必须读取本文“C · 测试功能”公共模板，并与本案例专项内容组合；本代码块提供 Skills、场景输入和专项要求，不重复公共流程。

业务场景：客户媒体/位置消息场景（多媒体与位置共享）。客户信息：[填写客户行业、用户角色、业务目标、关键流程、特殊业务规则、数据规模和验收指标]。本次范围：[填写具体端、模块、功能切片]。

任务：测试现有功能，独立验证旧 AI 模型生成的实现。

先核对当前仓库 HEAD、工作区状态、AGENTS.md/CLAUDE.md、DESIGN.md、docs/reference/feature-status.md、docs/README.md、API/WS/数据契约、真实代码和测试。以当前编译 profile、服务端运行时 feature gate 和真实设备证据区分 CURRENT、PLANNED、LOCKED、UNKNOWN、NOT_VERIFIED；不能把入口、源码或测试存在等同于功能已开放或端到端交付。

当前代码/测试定位锚点：lib/modules/attachments/、lib/page/camera/、lib/page/chat/、lib/service/geo_regions/；integration_test/attachment_lifecycle_v5_test.dart、integration_test/uiux/location_recovery_native_test.dart、integration_test/uiux/location_poi_response_gate.dart。核对图片/文件上传下载、断点续传、附件授权、位置消息和宿主地区 SDK adapter。

先不要修改业务实现。盘点该场景已有单元、集成、契约、E2E、平台/设备测试和 CI 门禁，建立“需求/不变量 → 测试资产或 TEST-ID → 命令 → 证据”矩阵。覆盖正常路径、权限拒绝、非法输入、边界值、重复请求、并发、超时、故障恢复、旧数据兼容和跨端行为。

针对 AI 生成代码特别检查 mock/sandbox 与真实路径不一致、数据库查询/写入字段遗漏、序列化遗漏、仅测 happy path、异常吞掉、重试重复副作用和测试 fixture 迎合实现。只新增有区分力的测试，不复制重复用例、不降低阈值、不扩大 skip。docs/testing/execution.md、test/auto_test/execution_contract.json 和现有单元/Widget/集成测试；缺少真机标 BLOCKED。

逐项报告 PASS/FAIL/BLOCKED/NOT RUN、真实命令、退出码、测试数量和证据位置。发现缺陷先提供复现和最小修复建议；未经授权不修改业务代码。不得把未执行或环境缺失标记为 PASS。
```

#### ECC-097 · 一对一音视频与群通话能力边界

**预计执行时间（单选一种模式）：A 新增功能 150 分钟 · B 优化现有功能 105 分钟 · C 测试现有功能 75 分钟**

**场景：** 音视频客户端

**A · 新增功能 · `product-capability` + `orch-add-feature` + `dart-flutter-patterns` + `tdd-workflow`**

```text
$product-capability $orch-add-feature $dart-flutter-patterns $tdd-workflow
执行前必须读取本文“A · 新增功能”公共模板，并与本案例专项内容组合；本代码块提供 Skills、场景输入和专项要求，不重复公共流程。

业务场景：客户一对一音视频与群通话能力边界（音视频客户端）。客户信息：[填写客户行业、用户角色、业务目标、关键流程、特殊业务规则、数据规模和验收指标]。本次范围：[填写具体端、模块、功能切片]。

任务：为该场景新增功能。

先核对当前仓库 HEAD、工作区状态、AGENTS.md/CLAUDE.md、DESIGN.md、docs/reference/feature-status.md、docs/README.md、API/WS/数据契约、真实代码和测试。以当前编译 profile、服务端运行时 feature gate 和真实设备证据区分 CURRENT、PLANNED、LOCKED、UNKNOWN、NOT_VERIFIED；不能把入口、源码或测试存在等同于功能已开放或端到端交付。

当前代码/测试定位锚点：lib/page/live_room/、lib/page/chat/、lib/page/contact/、当前 RTC service 与 provider 的真实目录；integration_test/rtc/、integration_test/rtc/rtc_negative_matrix_test.dart、rtc_relay_realdevice_test.dart。真实媒体链路必须双端真机验证；不得把模拟呼叫状态通过当作媒体验收。

当前功能边界必须以 docs/reference/feature-status.md 和生成 manifest 为准：一期组合只开放已登录 App 用户的一对一 rtc；群通话需要独立编译选入 rtc_group 且同时启用父功能 rtc，本次组合未选入 rtc_group；访客和 Web 坐席音视频不随之开放。不得把群通话代码、路由或测试存在等同于当前已交付。核验好友/黑名单约束、聊天/联系人入口、呼叫状态机、权限关闭时拒接与清理、LiveKit 媒体链路和双端真实设备结果；缺设备或媒体环境时标 BLOCKED。

读取该场景对应的领域概念、路由/接口、数据模型、Flutter/Admin 消费入口和现有测试，先做能力盘点：哪些可直接复用、哪些可通过配置组合、哪些确实缺失。不得重复造轮子或把未开放能力当作已交付。

为真正缺失的能力形成 capability contract：角色与权限、用户旅程、状态机、输入输出、数据归属、API/WS、迁移兼容、失败恢复、观测和验收标准。客户输入不完整时列出阻塞问题并停在方案阶段；需求明确时按 orch-add-feature 的计划门禁执行，先写失败测试再实现最小差异。Riverpod、MVVM/Repository、public.dart、SQLite migration manifest、WebSocket/WebRTC、DESIGN.md 和平台差异。

运行相关定向测试和契约/架构门禁。只修改批准范围，不 commit、不 push、不合并、不部署。
```

**B · 优化现有功能 / 新模型复审旧 AI 代码 · `brownfield-retrospective` + `flutter-dart-code-review` + `tdd-workflow` + `verification-loop`**

```text
$brownfield-retrospective $flutter-dart-code-review $tdd-workflow $verification-loop
执行前必须读取本文“B · 优化现有功能”公共模板，并与本案例专项内容组合；本代码块提供 Skills、场景输入和专项要求，不重复公共流程。

业务场景：客户一对一音视频与群通话能力边界（音视频客户端）。客户信息：[填写客户行业、用户角色、业务目标、关键流程、特殊业务规则、数据规模和验收指标]。本次范围：[填写具体端、模块、功能切片]。

任务：优化现有功能，重点用于新一代 AI 模型复审和改进旧 AI 模型生成的代码。

先核对当前仓库 HEAD、工作区状态、AGENTS.md/CLAUDE.md、DESIGN.md、docs/reference/feature-status.md、docs/README.md、API/WS/数据契约、真实代码和测试。以当前编译 profile、服务端运行时 feature gate 和真实设备证据区分 CURRENT、PLANNED、LOCKED、UNKNOWN、NOT_VERIFIED；不能把入口、源码或测试存在等同于功能已开放或端到端交付。

当前代码/测试定位锚点：lib/page/live_room/、lib/page/chat/、lib/page/contact/、当前 RTC service 与 provider 的真实目录；integration_test/rtc/、integration_test/rtc/rtc_negative_matrix_test.dart、rtc_relay_realdevice_test.dart。真实媒体链路必须双端真机验证；不得把模拟呼叫状态通过当作媒体验收。

当前功能边界必须以 docs/reference/feature-status.md 和生成 manifest 为准：一期组合只开放已登录 App 用户的一对一 rtc；群通话需要独立编译选入 rtc_group 且同时启用父功能 rtc，本次组合未选入 rtc_group；访客和 Web 坐席音视频不随之开放。不得把群通话代码、路由或测试存在等同于当前已交付。核验好友/黑名单约束、聊天/联系人入口、呼叫状态机、权限关闭时拒接与清理、LiveKit 媒体链路和双端真实设备结果；缺设备或媒体环境时标 BLOCKED。

按 brownfield-retrospective 的 slice-first 方法，把范围限制在约 15 个文件或 2000 行以内。不要信任旧模型自评、注释或现有测试完整性；独立重建真实行为、调用链、数据流、权限边界、失败路径、并发/竞态、资源生命周期和跨端契约，建立改动前测试/性能/错误行为基线。

重点检查：逻辑正确性、边界条件、异常处理、幂等与重试、安全、性能热点、重复/过度抽象、可维护性和跨端一致性；特别排查只改响应未改查询/持久化、只修主路径漏掉其他分支、字段/可空性漂移、异常吞掉、UI-only 权限、mock 通过但真实路径失败、测试与实现共享错误假设等 AI 常见盲点。

每项发现提供文件/行号、证据、影响、风险和最小修复方案。优先行为保持型优化；先新增/修正测试证明问题，再做最小改动。涉及公共 API/WS、数据库结构、E2EE、权限语义或用户可见行为变化时先请求确认。Riverpod、MVVM/Repository、public.dart、SQLite migration manifest、WebSocket/WebRTC、DESIGN.md 和平台差异。

先在会话中输出基线和差距清单；不要自动创建 docs/retro 或重复报告。对范围内明确且行为保持的改进可以实施；完成后运行相关测试、静态检查和 diff review，报告改动前后证据与未验证项。不 commit、不 push、不合并、不部署。
```

**C · 测试现有功能 · `test-collaboration` + `ai-regression-testing` + `verification-loop`**

```text
$test-collaboration $ai-regression-testing $verification-loop
执行前必须读取本文“C · 测试功能”公共模板，并与本案例专项内容组合；本代码块提供 Skills、场景输入和专项要求，不重复公共流程。

业务场景：客户一对一音视频与群通话能力边界（音视频客户端）。客户信息：[填写客户行业、用户角色、业务目标、关键流程、特殊业务规则、数据规模和验收指标]。本次范围：[填写具体端、模块、功能切片]。

任务：测试现有功能，独立验证旧 AI 模型生成的实现。

先核对当前仓库 HEAD、工作区状态、AGENTS.md/CLAUDE.md、DESIGN.md、docs/reference/feature-status.md、docs/README.md、API/WS/数据契约、真实代码和测试。以当前编译 profile、服务端运行时 feature gate 和真实设备证据区分 CURRENT、PLANNED、LOCKED、UNKNOWN、NOT_VERIFIED；不能把入口、源码或测试存在等同于功能已开放或端到端交付。

当前代码/测试定位锚点：lib/page/live_room/、lib/page/chat/、lib/page/contact/、当前 RTC service 与 provider 的真实目录；integration_test/rtc/、integration_test/rtc/rtc_negative_matrix_test.dart、rtc_relay_realdevice_test.dart。真实媒体链路必须双端真机验证；不得把模拟呼叫状态通过当作媒体验收。

当前功能边界必须以 docs/reference/feature-status.md 和生成 manifest 为准：一期组合只开放已登录 App 用户的一对一 rtc；群通话需要独立编译选入 rtc_group 且同时启用父功能 rtc，本次组合未选入 rtc_group；访客和 Web 坐席音视频不随之开放。不得把群通话代码、路由或测试存在等同于当前已交付。核验好友/黑名单约束、聊天/联系人入口、呼叫状态机、权限关闭时拒接与清理、LiveKit 媒体链路和双端真实设备结果；缺设备或媒体环境时标 BLOCKED。

先不要修改业务实现。盘点该场景已有单元、集成、契约、E2E、平台/设备测试和 CI 门禁，建立“需求/不变量 → 测试资产或 TEST-ID → 命令 → 证据”矩阵。覆盖正常路径、权限拒绝、非法输入、边界值、重复请求、并发、超时、故障恢复、旧数据兼容和跨端行为。

针对 AI 生成代码特别检查 mock/sandbox 与真实路径不一致、数据库查询/写入字段遗漏、序列化遗漏、仅测 happy path、异常吞掉、重试重复副作用和测试 fixture 迎合实现。只新增有区分力的测试，不复制重复用例、不降低阈值、不扩大 skip。docs/testing/execution.md、test/auto_test/execution_contract.json 和现有单元/Widget/集成测试；缺少真机标 BLOCKED。

逐项报告 PASS/FAIL/BLOCKED/NOT RUN、真实命令、退出码、测试数量和证据位置。发现缺陷先提供复现和最小修复建议；未经授权不修改业务代码。不得把未执行或环境缺失标记为 PASS。
```

#### ECC-098 · 客户安全聊天和密钥管理 UI

**预计执行时间（单选一种模式）：A 新增功能 150 分钟 · B 优化现有功能 105 分钟 · C 测试现有功能 75 分钟**

**场景：** 端到端加密客户端体验

**A · 新增功能 · `product-capability` + `orch-add-feature` + `dart-flutter-patterns` + `tdd-workflow`**

```text
$product-capability $orch-add-feature $dart-flutter-patterns $tdd-workflow
执行前必须读取本文“A · 新增功能”公共模板，并与本案例专项内容组合；本代码块提供 Skills、场景输入和专项要求，不重复公共流程。

业务场景：客户安全聊天和密钥管理 UI（端到端加密客户端体验）。客户信息：[填写客户行业、用户角色、业务目标、关键流程、特殊业务规则、数据规模和验收指标]。本次范围：[填写具体端、模块、功能切片]。

任务：为该场景新增功能。

先核对当前仓库 HEAD、工作区状态、AGENTS.md/CLAUDE.md、DESIGN.md、docs/reference/feature-status.md、docs/README.md、API/WS/数据契约、真实代码和测试。以当前编译 profile、服务端运行时 feature gate 和真实设备证据区分 CURRENT、PLANNED、LOCKED、UNKNOWN、NOT_VERIFIED；不能把入口、源码或测试存在等同于功能已开放或端到端交付。

当前代码/测试定位锚点：lib/modules/security_privacy/、lib/modules/messaging/；integration_test/e2ee_release/、integration_test/e2ee_cross_platform_interop_test.dart、integration_test/e2ee_cross_platform_group_interop_test.dart、integration_test/settings/。核对设备绑定、密钥备份/恢复、跨平台互操作、密文传输和本地密钥保护。

读取该场景对应的领域概念、路由/接口、数据模型、Flutter/Admin 消费入口和现有测试，先做能力盘点：哪些可直接复用、哪些可通过配置组合、哪些确实缺失。不得重复造轮子或把未开放能力当作已交付。

为真正缺失的能力形成 capability contract：角色与权限、用户旅程、状态机、输入输出、数据归属、API/WS、迁移兼容、失败恢复、观测和验收标准。客户输入不完整时列出阻塞问题并停在方案阶段；需求明确时按 orch-add-feature 的计划门禁执行，先写失败测试再实现最小差异。Riverpod、MVVM/Repository、public.dart、SQLite migration manifest、WebSocket/WebRTC、DESIGN.md 和平台差异。

运行相关定向测试和契约/架构门禁。只修改批准范围，不 commit、不 push、不合并、不部署。
```

**B · 优化现有功能 / 新模型复审旧 AI 代码 · `brownfield-retrospective` + `flutter-dart-code-review` + `tdd-workflow` + `verification-loop`**

```text
$brownfield-retrospective $flutter-dart-code-review $tdd-workflow $verification-loop
执行前必须读取本文“B · 优化现有功能”公共模板，并与本案例专项内容组合；本代码块提供 Skills、场景输入和专项要求，不重复公共流程。

业务场景：客户安全聊天和密钥管理 UI（端到端加密客户端体验）。客户信息：[填写客户行业、用户角色、业务目标、关键流程、特殊业务规则、数据规模和验收指标]。本次范围：[填写具体端、模块、功能切片]。

任务：优化现有功能，重点用于新一代 AI 模型复审和改进旧 AI 模型生成的代码。

先核对当前仓库 HEAD、工作区状态、AGENTS.md/CLAUDE.md、DESIGN.md、docs/reference/feature-status.md、docs/README.md、API/WS/数据契约、真实代码和测试。以当前编译 profile、服务端运行时 feature gate 和真实设备证据区分 CURRENT、PLANNED、LOCKED、UNKNOWN、NOT_VERIFIED；不能把入口、源码或测试存在等同于功能已开放或端到端交付。

当前代码/测试定位锚点：lib/modules/security_privacy/、lib/modules/messaging/；integration_test/e2ee_release/、integration_test/e2ee_cross_platform_interop_test.dart、integration_test/e2ee_cross_platform_group_interop_test.dart、integration_test/settings/。核对设备绑定、密钥备份/恢复、跨平台互操作、密文传输和本地密钥保护。

按 brownfield-retrospective 的 slice-first 方法，把范围限制在约 15 个文件或 2000 行以内。不要信任旧模型自评、注释或现有测试完整性；独立重建真实行为、调用链、数据流、权限边界、失败路径、并发/竞态、资源生命周期和跨端契约，建立改动前测试/性能/错误行为基线。

重点检查：逻辑正确性、边界条件、异常处理、幂等与重试、安全、性能热点、重复/过度抽象、可维护性和跨端一致性；特别排查只改响应未改查询/持久化、只修主路径漏掉其他分支、字段/可空性漂移、异常吞掉、UI-only 权限、mock 通过但真实路径失败、测试与实现共享错误假设等 AI 常见盲点。

每项发现提供文件/行号、证据、影响、风险和最小修复方案。优先行为保持型优化；先新增/修正测试证明问题，再做最小改动。涉及公共 API/WS、数据库结构、E2EE、权限语义或用户可见行为变化时先请求确认。Riverpod、MVVM/Repository、public.dart、SQLite migration manifest、WebSocket/WebRTC、DESIGN.md 和平台差异。

先在会话中输出基线和差距清单；不要自动创建 docs/retro 或重复报告。对范围内明确且行为保持的改进可以实施；完成后运行相关测试、静态检查和 diff review，报告改动前后证据与未验证项。不 commit、不 push、不合并、不部署。
```

**C · 测试现有功能 · `test-collaboration` + `ai-regression-testing` + `verification-loop`**

```text
$test-collaboration $ai-regression-testing $verification-loop
执行前必须读取本文“C · 测试功能”公共模板，并与本案例专项内容组合；本代码块提供 Skills、场景输入和专项要求，不重复公共流程。

业务场景：客户安全聊天和密钥管理 UI（端到端加密客户端体验）。客户信息：[填写客户行业、用户角色、业务目标、关键流程、特殊业务规则、数据规模和验收指标]。本次范围：[填写具体端、模块、功能切片]。

任务：测试现有功能，独立验证旧 AI 模型生成的实现。

先核对当前仓库 HEAD、工作区状态、AGENTS.md/CLAUDE.md、DESIGN.md、docs/reference/feature-status.md、docs/README.md、API/WS/数据契约、真实代码和测试。以当前编译 profile、服务端运行时 feature gate 和真实设备证据区分 CURRENT、PLANNED、LOCKED、UNKNOWN、NOT_VERIFIED；不能把入口、源码或测试存在等同于功能已开放或端到端交付。

当前代码/测试定位锚点：lib/modules/security_privacy/、lib/modules/messaging/；integration_test/e2ee_release/、integration_test/e2ee_cross_platform_interop_test.dart、integration_test/e2ee_cross_platform_group_interop_test.dart、integration_test/settings/。核对设备绑定、密钥备份/恢复、跨平台互操作、密文传输和本地密钥保护。

先不要修改业务实现。盘点该场景已有单元、集成、契约、E2E、平台/设备测试和 CI 门禁，建立“需求/不变量 → 测试资产或 TEST-ID → 命令 → 证据”矩阵。覆盖正常路径、权限拒绝、非法输入、边界值、重复请求、并发、超时、故障恢复、旧数据兼容和跨端行为。

针对 AI 生成代码特别检查 mock/sandbox 与真实路径不一致、数据库查询/写入字段遗漏、序列化遗漏、仅测 happy path、异常吞掉、重试重复副作用和测试 fixture 迎合实现。只新增有区分力的测试，不复制重复用例、不降低阈值、不扩大 skip。docs/testing/execution.md、test/auto_test/execution_contract.json 和现有单元/Widget/集成测试；缺少真机标 BLOCKED。

逐项报告 PASS/FAIL/BLOCKED/NOT RUN、真实命令、退出码、测试数量和证据位置。发现缺陷先提供复现和最小修复建议；未经授权不修改业务代码。不得把未执行或环境缺失标记为 PASS。
```

#### ECC-099 · 客户企业通讯录和协作工作台

**预计执行时间（单选一种模式）：A 新增功能 90 分钟 · B 优化现有功能 60 分钟 · C 测试现有功能 45 分钟**

**场景：** 组织与工作台体验

**A · 新增功能 · `product-capability` + `orch-add-feature` + `dart-flutter-patterns` + `tdd-workflow`**

```text
$product-capability $orch-add-feature $dart-flutter-patterns $tdd-workflow
执行前必须读取本文“A · 新增功能”公共模板，并与本案例专项内容组合；本代码块提供 Skills、场景输入和专项要求，不重复公共流程。

业务场景：客户企业通讯录和协作工作台（组织与工作台体验）。客户信息：[填写客户行业、用户角色、业务目标、关键流程、特殊业务规则、数据规模和验收指标]。本次范围：[填写具体端、模块、功能切片]。

任务：为该场景新增功能。

先核对当前仓库 HEAD、工作区状态、AGENTS.md/CLAUDE.md、DESIGN.md、docs/reference/feature-status.md、docs/README.md、API/WS/数据契约、真实代码和测试。以当前编译 profile、服务端运行时 feature gate 和真实设备证据区分 CURRENT、PLANNED、LOCKED、UNKNOWN、NOT_VERIFIED；不能把入口、源码或测试存在等同于功能已开放或端到端交付。

当前代码/测试定位锚点：lib/modules/enterprise/、lib/modules/enterprise_app/、lib/modules/organization/、lib/page/workspace/；integration_test/enterprise/、integration_test/workspace/、test/enterprise/、test/enterprise_app/。核对通讯录同步、成员范围、工作台入口、应用凭据和组织/工作空间权限。

读取该场景对应的领域概念、路由/接口、数据模型、Flutter/Admin 消费入口和现有测试，先做能力盘点：哪些可直接复用、哪些可通过配置组合、哪些确实缺失。不得重复造轮子或把未开放能力当作已交付。

为真正缺失的能力形成 capability contract：角色与权限、用户旅程、状态机、输入输出、数据归属、API/WS、迁移兼容、失败恢复、观测和验收标准。客户输入不完整时列出阻塞问题并停在方案阶段；需求明确时按 orch-add-feature 的计划门禁执行，先写失败测试再实现最小差异。Riverpod、MVVM/Repository、public.dart、SQLite migration manifest、WebSocket/WebRTC、DESIGN.md 和平台差异。

运行相关定向测试和契约/架构门禁。只修改批准范围，不 commit、不 push、不合并、不部署。
```

**B · 优化现有功能 / 新模型复审旧 AI 代码 · `brownfield-retrospective` + `flutter-dart-code-review` + `tdd-workflow` + `verification-loop`**

```text
$brownfield-retrospective $flutter-dart-code-review $tdd-workflow $verification-loop
执行前必须读取本文“B · 优化现有功能”公共模板，并与本案例专项内容组合；本代码块提供 Skills、场景输入和专项要求，不重复公共流程。

业务场景：客户企业通讯录和协作工作台（组织与工作台体验）。客户信息：[填写客户行业、用户角色、业务目标、关键流程、特殊业务规则、数据规模和验收指标]。本次范围：[填写具体端、模块、功能切片]。

任务：优化现有功能，重点用于新一代 AI 模型复审和改进旧 AI 模型生成的代码。

先核对当前仓库 HEAD、工作区状态、AGENTS.md/CLAUDE.md、DESIGN.md、docs/reference/feature-status.md、docs/README.md、API/WS/数据契约、真实代码和测试。以当前编译 profile、服务端运行时 feature gate 和真实设备证据区分 CURRENT、PLANNED、LOCKED、UNKNOWN、NOT_VERIFIED；不能把入口、源码或测试存在等同于功能已开放或端到端交付。

当前代码/测试定位锚点：lib/modules/enterprise/、lib/modules/enterprise_app/、lib/modules/organization/、lib/page/workspace/；integration_test/enterprise/、integration_test/workspace/、test/enterprise/、test/enterprise_app/。核对通讯录同步、成员范围、工作台入口、应用凭据和组织/工作空间权限。

按 brownfield-retrospective 的 slice-first 方法，把范围限制在约 15 个文件或 2000 行以内。不要信任旧模型自评、注释或现有测试完整性；独立重建真实行为、调用链、数据流、权限边界、失败路径、并发/竞态、资源生命周期和跨端契约，建立改动前测试/性能/错误行为基线。

重点检查：逻辑正确性、边界条件、异常处理、幂等与重试、安全、性能热点、重复/过度抽象、可维护性和跨端一致性；特别排查只改响应未改查询/持久化、只修主路径漏掉其他分支、字段/可空性漂移、异常吞掉、UI-only 权限、mock 通过但真实路径失败、测试与实现共享错误假设等 AI 常见盲点。

每项发现提供文件/行号、证据、影响、风险和最小修复方案。优先行为保持型优化；先新增/修正测试证明问题，再做最小改动。涉及公共 API/WS、数据库结构、E2EE、权限语义或用户可见行为变化时先请求确认。Riverpod、MVVM/Repository、public.dart、SQLite migration manifest、WebSocket/WebRTC、DESIGN.md 和平台差异。

先在会话中输出基线和差距清单；不要自动创建 docs/retro 或重复报告。对范围内明确且行为保持的改进可以实施；完成后运行相关测试、静态检查和 diff review，报告改动前后证据与未验证项。不 commit、不 push、不合并、不部署。
```

**C · 测试现有功能 · `test-collaboration` + `ai-regression-testing` + `verification-loop`**

```text
$test-collaboration $ai-regression-testing $verification-loop
执行前必须读取本文“C · 测试功能”公共模板，并与本案例专项内容组合；本代码块提供 Skills、场景输入和专项要求，不重复公共流程。

业务场景：客户企业通讯录和协作工作台（组织与工作台体验）。客户信息：[填写客户行业、用户角色、业务目标、关键流程、特殊业务规则、数据规模和验收指标]。本次范围：[填写具体端、模块、功能切片]。

任务：测试现有功能，独立验证旧 AI 模型生成的实现。

先核对当前仓库 HEAD、工作区状态、AGENTS.md/CLAUDE.md、DESIGN.md、docs/reference/feature-status.md、docs/README.md、API/WS/数据契约、真实代码和测试。以当前编译 profile、服务端运行时 feature gate 和真实设备证据区分 CURRENT、PLANNED、LOCKED、UNKNOWN、NOT_VERIFIED；不能把入口、源码或测试存在等同于功能已开放或端到端交付。

当前代码/测试定位锚点：lib/modules/enterprise/、lib/modules/enterprise_app/、lib/modules/organization/、lib/page/workspace/；integration_test/enterprise/、integration_test/workspace/、test/enterprise/、test/enterprise_app/。核对通讯录同步、成员范围、工作台入口、应用凭据和组织/工作空间权限。

先不要修改业务实现。盘点该场景已有单元、集成、契约、E2E、平台/设备测试和 CI 门禁，建立“需求/不变量 → 测试资产或 TEST-ID → 命令 → 证据”矩阵。覆盖正常路径、权限拒绝、非法输入、边界值、重复请求、并发、超时、故障恢复、旧数据兼容和跨端行为。

针对 AI 生成代码特别检查 mock/sandbox 与真实路径不一致、数据库查询/写入字段遗漏、序列化遗漏、仅测 happy path、异常吞掉、重试重复副作用和测试 fixture 迎合实现。只新增有区分力的测试，不复制重复用例、不降低阈值、不扩大 skip。docs/testing/execution.md、test/auto_test/execution_contract.json 和现有单元/Widget/集成测试；缺少真机标 BLOCKED。

逐项报告 PASS/FAIL/BLOCKED/NOT RUN、真实命令、退出码、测试数量和证据位置。发现缺陷先提供复现和最小修复建议；未经授权不修改业务代码。不得把未执行或环境缺失标记为 PASS。
```

#### ECC-100 · 客户客服 App/坐席端复刻方案

**预计执行时间（单选一种模式）：A 新增功能 150 分钟 · B 优化现有功能 105 分钟 · C 测试现有功能 75 分钟**

**场景：** 客服坐席工作台

**A · 新增功能 · `product-capability` + `orch-add-feature` + `dart-flutter-patterns` + `tdd-workflow`**

```text
$product-capability $orch-add-feature $dart-flutter-patterns $tdd-workflow
执行前必须读取本文“A · 新增功能”公共模板，并与本案例专项内容组合；本代码块提供 Skills、场景输入和专项要求，不重复公共流程。

业务场景：客户客服 App/坐席端复刻方案（客服坐席工作台）。客户信息：[填写客户行业、用户角色、业务目标、关键流程、特殊业务规则、数据规模和验收指标]。本次范围：[填写具体端、模块、功能切片]。

任务：为该场景新增功能。

先核对当前仓库 HEAD、工作区状态、AGENTS.md/CLAUDE.md、DESIGN.md、docs/reference/feature-status.md、docs/README.md、API/WS/数据契约、真实代码和测试。以当前编译 profile、服务端运行时 feature gate 和真实设备证据区分 CURRENT、PLANNED、LOCKED、UNKNOWN、NOT_VERIFIED；不能把入口、源码或测试存在等同于功能已开放或端到端交付。

当前代码/测试定位锚点：lib/modules/customer_service/、lib/modules/talk_record/、lib/page/chat/；integration_test/customer_service/、test/customer_service/、integration_test/talk_record_owned_capture_test.dart、talk_record_owned_lifecycle_test.dart。核对访客/坐席身份、会话状态、SSE、附件和录音生命周期。

读取该场景对应的领域概念、路由/接口、数据模型、Flutter/Admin 消费入口和现有测试，先做能力盘点：哪些可直接复用、哪些可通过配置组合、哪些确实缺失。不得重复造轮子或把未开放能力当作已交付。

为真正缺失的能力形成 capability contract：角色与权限、用户旅程、状态机、输入输出、数据归属、API/WS、迁移兼容、失败恢复、观测和验收标准。客户输入不完整时列出阻塞问题并停在方案阶段；需求明确时按 orch-add-feature 的计划门禁执行，先写失败测试再实现最小差异。Riverpod、MVVM/Repository、public.dart、SQLite migration manifest、WebSocket/WebRTC、DESIGN.md 和平台差异。

运行相关定向测试和契约/架构门禁。只修改批准范围，不 commit、不 push、不合并、不部署。
```

**B · 优化现有功能 / 新模型复审旧 AI 代码 · `brownfield-retrospective` + `flutter-dart-code-review` + `tdd-workflow` + `verification-loop`**

```text
$brownfield-retrospective $flutter-dart-code-review $tdd-workflow $verification-loop
执行前必须读取本文“B · 优化现有功能”公共模板，并与本案例专项内容组合；本代码块提供 Skills、场景输入和专项要求，不重复公共流程。

业务场景：客户客服 App/坐席端复刻方案（客服坐席工作台）。客户信息：[填写客户行业、用户角色、业务目标、关键流程、特殊业务规则、数据规模和验收指标]。本次范围：[填写具体端、模块、功能切片]。

任务：优化现有功能，重点用于新一代 AI 模型复审和改进旧 AI 模型生成的代码。

先核对当前仓库 HEAD、工作区状态、AGENTS.md/CLAUDE.md、DESIGN.md、docs/reference/feature-status.md、docs/README.md、API/WS/数据契约、真实代码和测试。以当前编译 profile、服务端运行时 feature gate 和真实设备证据区分 CURRENT、PLANNED、LOCKED、UNKNOWN、NOT_VERIFIED；不能把入口、源码或测试存在等同于功能已开放或端到端交付。

当前代码/测试定位锚点：lib/modules/customer_service/、lib/modules/talk_record/、lib/page/chat/；integration_test/customer_service/、test/customer_service/、integration_test/talk_record_owned_capture_test.dart、talk_record_owned_lifecycle_test.dart。核对访客/坐席身份、会话状态、SSE、附件和录音生命周期。

按 brownfield-retrospective 的 slice-first 方法，把范围限制在约 15 个文件或 2000 行以内。不要信任旧模型自评、注释或现有测试完整性；独立重建真实行为、调用链、数据流、权限边界、失败路径、并发/竞态、资源生命周期和跨端契约，建立改动前测试/性能/错误行为基线。

重点检查：逻辑正确性、边界条件、异常处理、幂等与重试、安全、性能热点、重复/过度抽象、可维护性和跨端一致性；特别排查只改响应未改查询/持久化、只修主路径漏掉其他分支、字段/可空性漂移、异常吞掉、UI-only 权限、mock 通过但真实路径失败、测试与实现共享错误假设等 AI 常见盲点。

每项发现提供文件/行号、证据、影响、风险和最小修复方案。优先行为保持型优化；先新增/修正测试证明问题，再做最小改动。涉及公共 API/WS、数据库结构、E2EE、权限语义或用户可见行为变化时先请求确认。Riverpod、MVVM/Repository、public.dart、SQLite migration manifest、WebSocket/WebRTC、DESIGN.md 和平台差异。

先在会话中输出基线和差距清单；不要自动创建 docs/retro 或重复报告。对范围内明确且行为保持的改进可以实施；完成后运行相关测试、静态检查和 diff review，报告改动前后证据与未验证项。不 commit、不 push、不合并、不部署。
```

**C · 测试现有功能 · `test-collaboration` + `ai-regression-testing` + `verification-loop`**

```text
$test-collaboration $ai-regression-testing $verification-loop
执行前必须读取本文“C · 测试功能”公共模板，并与本案例专项内容组合；本代码块提供 Skills、场景输入和专项要求，不重复公共流程。

业务场景：客户客服 App/坐席端复刻方案（客服坐席工作台）。客户信息：[填写客户行业、用户角色、业务目标、关键流程、特殊业务规则、数据规模和验收指标]。本次范围：[填写具体端、模块、功能切片]。

任务：测试现有功能，独立验证旧 AI 模型生成的实现。

先核对当前仓库 HEAD、工作区状态、AGENTS.md/CLAUDE.md、DESIGN.md、docs/reference/feature-status.md、docs/README.md、API/WS/数据契约、真实代码和测试。以当前编译 profile、服务端运行时 feature gate 和真实设备证据区分 CURRENT、PLANNED、LOCKED、UNKNOWN、NOT_VERIFIED；不能把入口、源码或测试存在等同于功能已开放或端到端交付。

当前代码/测试定位锚点：lib/modules/customer_service/、lib/modules/talk_record/、lib/page/chat/；integration_test/customer_service/、test/customer_service/、integration_test/talk_record_owned_capture_test.dart、talk_record_owned_lifecycle_test.dart。核对访客/坐席身份、会话状态、SSE、附件和录音生命周期。

先不要修改业务实现。盘点该场景已有单元、集成、契约、E2E、平台/设备测试和 CI 门禁，建立“需求/不变量 → 测试资产或 TEST-ID → 命令 → 证据”矩阵。覆盖正常路径、权限拒绝、非法输入、边界值、重复请求、并发、超时、故障恢复、旧数据兼容和跨端行为。

针对 AI 生成代码特别检查 mock/sandbox 与真实路径不一致、数据库查询/写入字段遗漏、序列化遗漏、仅测 happy path、异常吞掉、重试重复副作用和测试 fixture 迎合实现。只新增有区分力的测试，不复制重复用例、不降低阈值、不扩大 skip。docs/testing/execution.md、test/auto_test/execution_contract.json 和现有单元/Widget/集成测试；缺少真机标 BLOCKED。

逐项报告 PASS/FAIL/BLOCKED/NOT RUN、真实命令、退出码、测试数量和证据位置。发现缺陷先提供复现和最小修复建议；未经授权不修改业务代码。不得把未执行或环境缺失标记为 PASS。
```

#### ECC-101 · 客户充值/账单/订阅中心复刻

**预计执行时间（单选一种模式）：A 新增功能 150 分钟 · B 优化现有功能 105 分钟 · C 测试现有功能 75 分钟**

**场景：** 钱包与支付客户端

**A · 新增功能 · `product-capability` + `orch-add-feature` + `dart-flutter-patterns` + `tdd-workflow`**

```text
$product-capability $orch-add-feature $dart-flutter-patterns $tdd-workflow
执行前必须读取本文“A · 新增功能”公共模板，并与本案例专项内容组合；本代码块提供 Skills、场景输入和专项要求，不重复公共流程。

业务场景：客户充值/账单/订阅中心复刻（钱包与支付客户端）。客户信息：[填写客户行业、用户角色、业务目标、关键流程、特殊业务规则、数据规模和验收指标]。本次范围：[填写具体端、模块、功能切片]。

任务：为该场景新增功能。

先核对当前仓库 HEAD、工作区状态、AGENTS.md/CLAUDE.md、DESIGN.md、docs/reference/feature-status.md、docs/README.md、API/WS/数据契约、真实代码和测试。以当前编译 profile、服务端运行时 feature gate 和真实设备证据区分 CURRENT、PLANNED、LOCKED、UNKNOWN、NOT_VERIFIED；不能把入口、源码或测试存在等同于功能已开放或端到端交付。

当前代码/测试定位锚点：lib/page/wallet/、lib/page/billing/；integration_test/wallet/、integration_test/full_acceptance/billing/、test/auto_test/specs/wallet-transfer.json、integration_test/demo_flow/wallet_transfer_flow_test.dart。核对钱包余额、充值/提现、账单、支付回调状态和重复操作幂等。

读取该场景对应的领域概念、路由/接口、数据模型、Flutter/Admin 消费入口和现有测试，先做能力盘点：哪些可直接复用、哪些可通过配置组合、哪些确实缺失。不得重复造轮子或把未开放能力当作已交付。

为真正缺失的能力形成 capability contract：角色与权限、用户旅程、状态机、输入输出、数据归属、API/WS、迁移兼容、失败恢复、观测和验收标准。客户输入不完整时列出阻塞问题并停在方案阶段；需求明确时按 orch-add-feature 的计划门禁执行，先写失败测试再实现最小差异。Riverpod、MVVM/Repository、public.dart、SQLite migration manifest、WebSocket/WebRTC、DESIGN.md 和平台差异。

运行相关定向测试和契约/架构门禁。只修改批准范围，不 commit、不 push、不合并、不部署。
```

**B · 优化现有功能 / 新模型复审旧 AI 代码 · `brownfield-retrospective` + `flutter-dart-code-review` + `tdd-workflow` + `verification-loop`**

```text
$brownfield-retrospective $flutter-dart-code-review $tdd-workflow $verification-loop
执行前必须读取本文“B · 优化现有功能”公共模板，并与本案例专项内容组合；本代码块提供 Skills、场景输入和专项要求，不重复公共流程。

业务场景：客户充值/账单/订阅中心复刻（钱包与支付客户端）。客户信息：[填写客户行业、用户角色、业务目标、关键流程、特殊业务规则、数据规模和验收指标]。本次范围：[填写具体端、模块、功能切片]。

任务：优化现有功能，重点用于新一代 AI 模型复审和改进旧 AI 模型生成的代码。

先核对当前仓库 HEAD、工作区状态、AGENTS.md/CLAUDE.md、DESIGN.md、docs/reference/feature-status.md、docs/README.md、API/WS/数据契约、真实代码和测试。以当前编译 profile、服务端运行时 feature gate 和真实设备证据区分 CURRENT、PLANNED、LOCKED、UNKNOWN、NOT_VERIFIED；不能把入口、源码或测试存在等同于功能已开放或端到端交付。

当前代码/测试定位锚点：lib/page/wallet/、lib/page/billing/；integration_test/wallet/、integration_test/full_acceptance/billing/、test/auto_test/specs/wallet-transfer.json、integration_test/demo_flow/wallet_transfer_flow_test.dart。核对钱包余额、充值/提现、账单、支付回调状态和重复操作幂等。

按 brownfield-retrospective 的 slice-first 方法，把范围限制在约 15 个文件或 2000 行以内。不要信任旧模型自评、注释或现有测试完整性；独立重建真实行为、调用链、数据流、权限边界、失败路径、并发/竞态、资源生命周期和跨端契约，建立改动前测试/性能/错误行为基线。

重点检查：逻辑正确性、边界条件、异常处理、幂等与重试、安全、性能热点、重复/过度抽象、可维护性和跨端一致性；特别排查只改响应未改查询/持久化、只修主路径漏掉其他分支、字段/可空性漂移、异常吞掉、UI-only 权限、mock 通过但真实路径失败、测试与实现共享错误假设等 AI 常见盲点。

每项发现提供文件/行号、证据、影响、风险和最小修复方案。优先行为保持型优化；先新增/修正测试证明问题，再做最小改动。涉及公共 API/WS、数据库结构、E2EE、权限语义或用户可见行为变化时先请求确认。Riverpod、MVVM/Repository、public.dart、SQLite migration manifest、WebSocket/WebRTC、DESIGN.md 和平台差异。

先在会话中输出基线和差距清单；不要自动创建 docs/retro 或重复报告。对范围内明确且行为保持的改进可以实施；完成后运行相关测试、静态检查和 diff review，报告改动前后证据与未验证项。不 commit、不 push、不合并、不部署。
```

**C · 测试现有功能 · `test-collaboration` + `ai-regression-testing` + `verification-loop`**

```text
$test-collaboration $ai-regression-testing $verification-loop
执行前必须读取本文“C · 测试功能”公共模板，并与本案例专项内容组合；本代码块提供 Skills、场景输入和专项要求，不重复公共流程。

业务场景：客户充值/账单/订阅中心复刻（钱包与支付客户端）。客户信息：[填写客户行业、用户角色、业务目标、关键流程、特殊业务规则、数据规模和验收指标]。本次范围：[填写具体端、模块、功能切片]。

任务：测试现有功能，独立验证旧 AI 模型生成的实现。

先核对当前仓库 HEAD、工作区状态、AGENTS.md/CLAUDE.md、DESIGN.md、docs/reference/feature-status.md、docs/README.md、API/WS/数据契约、真实代码和测试。以当前编译 profile、服务端运行时 feature gate 和真实设备证据区分 CURRENT、PLANNED、LOCKED、UNKNOWN、NOT_VERIFIED；不能把入口、源码或测试存在等同于功能已开放或端到端交付。

当前代码/测试定位锚点：lib/page/wallet/、lib/page/billing/；integration_test/wallet/、integration_test/full_acceptance/billing/、test/auto_test/specs/wallet-transfer.json、integration_test/demo_flow/wallet_transfer_flow_test.dart。核对钱包余额、充值/提现、账单、支付回调状态和重复操作幂等。

先不要修改业务实现。盘点该场景已有单元、集成、契约、E2E、平台/设备测试和 CI 门禁，建立“需求/不变量 → 测试资产或 TEST-ID → 命令 → 证据”矩阵。覆盖正常路径、权限拒绝、非法输入、边界值、重复请求、并发、超时、故障恢复、旧数据兼容和跨端行为。

针对 AI 生成代码特别检查 mock/sandbox 与真实路径不一致、数据库查询/写入字段遗漏、序列化遗漏、仅测 happy path、异常吞掉、重试重复副作用和测试 fixture 迎合实现。只新增有区分力的测试，不复制重复用例、不降低阈值、不扩大 skip。docs/testing/execution.md、test/auto_test/execution_contract.json 和现有单元/Widget/集成测试；缺少真机标 BLOCKED。

逐项报告 PASS/FAIL/BLOCKED/NOT RUN、真实命令、退出码、测试数量和证据位置。发现缺陷先提供复现和最小修复建议；未经授权不修改业务代码。不得把未执行或环境缺失标记为 PASS。
```

#### ECC-117 · 设备管理与推送体验

**预计执行时间（单选一种模式）：A 新增功能 90 分钟 · B 优化现有功能 60 分钟 · C 测试现有功能 45 分钟**

**场景：** 多设备登录、通知设置和推送排障

**A · 新增功能 · `product-capability` + `orch-add-feature` + `dart-flutter-patterns` + `tdd-workflow`**

```text
$product-capability $orch-add-feature $dart-flutter-patterns $tdd-workflow
执行前必须读取本文“A · 新增功能”公共模板，并与本案例专项内容组合；本代码块提供 Skills、场景输入和专项要求，不重复公共流程。

业务场景：设备管理与推送体验（多设备登录、通知设置和推送排障）。客户信息：[填写客户行业、用户角色、业务目标、关键流程、特殊业务规则、数据规模和验收指标]。本次范围：[填写具体端、模块、功能切片]。

任务：为该场景新增功能。

先核对当前仓库 HEAD、工作区状态、AGENTS.md/CLAUDE.md、DESIGN.md、docs/reference/feature-status.md、docs/README.md、API/WS/数据契约、真实代码和测试。以当前编译 profile、服务端运行时 feature gate 和真实设备证据区分 CURRENT、PLANNED、LOCKED、UNKNOWN、NOT_VERIFIED；不能把入口、源码或测试存在等同于功能已开放或端到端交付。

当前代码/测试定位锚点：lib/service/push_notification_service.dart、message_notifications.dart、notification_provider.dart、jpush_flutter_binding.dart；test/unit_test/service/push_token_lifecycle_test.dart、notification_service_test.dart、jpush_flutter_binding_test.dart、test/deeplink_push_stack_probe_test.dart。核对设备 token 注册/撤销、通知 payload、DND 和深链路由。

读取该场景对应的领域概念、路由/接口、数据模型、Flutter/Admin 消费入口和现有测试，先做能力盘点：哪些可直接复用、哪些可通过配置组合、哪些确实缺失。不得重复造轮子或把未开放能力当作已交付。

为真正缺失的能力形成 capability contract：角色与权限、用户旅程、状态机、输入输出、数据归属、API/WS、迁移兼容、失败恢复、观测和验收标准。客户输入不完整时列出阻塞问题并停在方案阶段；需求明确时按 orch-add-feature 的计划门禁执行，先写失败测试再实现最小差异。Riverpod、MVVM/Repository、public.dart、SQLite migration manifest、WebSocket/WebRTC、DESIGN.md 和平台差异。

运行相关定向测试和契约/架构门禁。只修改批准范围，不 commit、不 push、不合并、不部署。
```

**B · 优化现有功能 / 新模型复审旧 AI 代码 · `brownfield-retrospective` + `flutter-dart-code-review` + `tdd-workflow` + `verification-loop`**

```text
$brownfield-retrospective $flutter-dart-code-review $tdd-workflow $verification-loop
执行前必须读取本文“B · 优化现有功能”公共模板，并与本案例专项内容组合；本代码块提供 Skills、场景输入和专项要求，不重复公共流程。

业务场景：设备管理与推送体验（多设备登录、通知设置和推送排障）。客户信息：[填写客户行业、用户角色、业务目标、关键流程、特殊业务规则、数据规模和验收指标]。本次范围：[填写具体端、模块、功能切片]。

任务：优化现有功能，重点用于新一代 AI 模型复审和改进旧 AI 模型生成的代码。

先核对当前仓库 HEAD、工作区状态、AGENTS.md/CLAUDE.md、DESIGN.md、docs/reference/feature-status.md、docs/README.md、API/WS/数据契约、真实代码和测试。以当前编译 profile、服务端运行时 feature gate 和真实设备证据区分 CURRENT、PLANNED、LOCKED、UNKNOWN、NOT_VERIFIED；不能把入口、源码或测试存在等同于功能已开放或端到端交付。

当前代码/测试定位锚点：lib/service/push_notification_service.dart、message_notifications.dart、notification_provider.dart、jpush_flutter_binding.dart；test/unit_test/service/push_token_lifecycle_test.dart、notification_service_test.dart、jpush_flutter_binding_test.dart、test/deeplink_push_stack_probe_test.dart。核对设备 token 注册/撤销、通知 payload、DND 和深链路由。

按 brownfield-retrospective 的 slice-first 方法，把范围限制在约 15 个文件或 2000 行以内。不要信任旧模型自评、注释或现有测试完整性；独立重建真实行为、调用链、数据流、权限边界、失败路径、并发/竞态、资源生命周期和跨端契约，建立改动前测试/性能/错误行为基线。

重点检查：逻辑正确性、边界条件、异常处理、幂等与重试、安全、性能热点、重复/过度抽象、可维护性和跨端一致性；特别排查只改响应未改查询/持久化、只修主路径漏掉其他分支、字段/可空性漂移、异常吞掉、UI-only 权限、mock 通过但真实路径失败、测试与实现共享错误假设等 AI 常见盲点。

每项发现提供文件/行号、证据、影响、风险和最小修复方案。优先行为保持型优化；先新增/修正测试证明问题，再做最小改动。涉及公共 API/WS、数据库结构、E2EE、权限语义或用户可见行为变化时先请求确认。Riverpod、MVVM/Repository、public.dart、SQLite migration manifest、WebSocket/WebRTC、DESIGN.md 和平台差异。

先在会话中输出基线和差距清单；不要自动创建 docs/retro 或重复报告。对范围内明确且行为保持的改进可以实施；完成后运行相关测试、静态检查和 diff review，报告改动前后证据与未验证项。不 commit、不 push、不合并、不部署。
```

**C · 测试现有功能 · `test-collaboration` + `ai-regression-testing` + `verification-loop`**

```text
$test-collaboration $ai-regression-testing $verification-loop
执行前必须读取本文“C · 测试功能”公共模板，并与本案例专项内容组合；本代码块提供 Skills、场景输入和专项要求，不重复公共流程。

业务场景：设备管理与推送体验（多设备登录、通知设置和推送排障）。客户信息：[填写客户行业、用户角色、业务目标、关键流程、特殊业务规则、数据规模和验收指标]。本次范围：[填写具体端、模块、功能切片]。

任务：测试现有功能，独立验证旧 AI 模型生成的实现。

先核对当前仓库 HEAD、工作区状态、AGENTS.md/CLAUDE.md、DESIGN.md、docs/reference/feature-status.md、docs/README.md、API/WS/数据契约、真实代码和测试。以当前编译 profile、服务端运行时 feature gate 和真实设备证据区分 CURRENT、PLANNED、LOCKED、UNKNOWN、NOT_VERIFIED；不能把入口、源码或测试存在等同于功能已开放或端到端交付。

当前代码/测试定位锚点：lib/service/push_notification_service.dart、message_notifications.dart、notification_provider.dart、jpush_flutter_binding.dart；test/unit_test/service/push_token_lifecycle_test.dart、notification_service_test.dart、jpush_flutter_binding_test.dart、test/deeplink_push_stack_probe_test.dart。核对设备 token 注册/撤销、通知 payload、DND 和深链路由。

先不要修改业务实现。盘点该场景已有单元、集成、契约、E2E、平台/设备测试和 CI 门禁，建立“需求/不变量 → 测试资产或 TEST-ID → 命令 → 证据”矩阵。覆盖正常路径、权限拒绝、非法输入、边界值、重复请求、并发、超时、故障恢复、旧数据兼容和跨端行为。

针对 AI 生成代码特别检查 mock/sandbox 与真实路径不一致、数据库查询/写入字段遗漏、序列化遗漏、仅测 happy path、异常吞掉、重试重复副作用和测试 fixture 迎合实现。只新增有区分力的测试，不复制重复用例、不降低阈值、不扩大 skip。docs/testing/execution.md、test/auto_test/execution_contract.json 和现有单元/Widget/集成测试；缺少真机标 BLOCKED。

逐项报告 PASS/FAIL/BLOCKED/NOT RUN、真实命令、退出码、测试数量和证据位置。发现缺陷先提供复现和最小修复建议；未经授权不修改业务代码。不得把未执行或环境缺失标记为 PASS。
```

#### ECC-118 · 举报、位置与个人数据控制

**预计执行时间（单选一种模式）：A 新增功能 90 分钟 · B 优化现有功能 60 分钟 · C 测试现有功能 45 分钟**

**场景：** 隐私设置、位置授权、举报与账号本地数据控制

**A · 新增功能 · `product-capability` + `orch-add-feature` + `dart-flutter-patterns` + `tdd-workflow`**

```text
$product-capability $orch-add-feature $dart-flutter-patterns $tdd-workflow
执行前必须读取本文“A · 新增功能”公共模板，并与本案例专项内容组合；本代码块提供 Skills、场景输入和专项要求，不重复公共流程。

业务场景：举报、位置与个人数据控制（隐私设置、位置授权、举报与账号本地数据控制）。客户信息：[填写客户行业、用户角色、业务目标、关键流程、特殊业务规则、数据规模和验收指标]。本次范围：[填写具体端、模块、功能切片]。

任务：为该场景新增功能。

先核对当前仓库 HEAD、工作区状态、AGENTS.md/CLAUDE.md、DESIGN.md、docs/reference/feature-status.md、docs/README.md、API/WS/数据契约、真实代码和测试。以当前编译 profile、服务端运行时 feature gate 和真实设备证据区分 CURRENT、PLANNED、LOCKED、UNKNOWN、NOT_VERIFIED；不能把入口、源码或测试存在等同于功能已开放或端到端交付。

当前代码/测试定位锚点：lib/modules/security_privacy/、lib/modules/ops_governance/、lib/modules/social_graph/、lib/service/account_local_data_service.dart、account_local_data_inventory.dart；integration_test/d04_account_deletion_flow_test.dart、integration_test/settings/personal_history_acceptance_test.dart、test/unit_test/service/account_local_data_service_test.dart。核对举报、位置授权、账号本地数据清理/删除、账号切换与个人历史的真实边界。

个人数据与本地生命周期入口：lib/service/account_local_data_inventory.dart、account_local_data_service.dart、account_local_data_ownership.dart、account_local_files.dart、personal_history_key_service.dart、native_personal_history_sync.dart、web_personal_history_sync.dart；回归锚点包括 integration_test/d04_account_deletion_flow_test.dart、integration_test/settings/personal_history_acceptance_test.dart、test/unit_test/service/account_local_data_service_test.dart。核验账号本地数据盘点/清理、临时导出文件归属、加密历史备份/恢复和账号切换的真实支持范围；不得假定所有数据都能恢复、导出或服务端可见，也不得在未授权时触碰真实用户数据。

读取该场景对应的领域概念、路由/接口、数据模型、Flutter/Admin 消费入口和现有测试，先做能力盘点：哪些可直接复用、哪些可通过配置组合、哪些确实缺失。不得重复造轮子或把未开放能力当作已交付。

为真正缺失的能力形成 capability contract：角色与权限、用户旅程、状态机、输入输出、数据归属、API/WS、迁移兼容、失败恢复、观测和验收标准。客户输入不完整时列出阻塞问题并停在方案阶段；需求明确时按 orch-add-feature 的计划门禁执行，先写失败测试再实现最小差异。Riverpod、MVVM/Repository、public.dart、SQLite migration manifest、WebSocket/WebRTC、DESIGN.md 和平台差异。

运行相关定向测试和契约/架构门禁。只修改批准范围，不 commit、不 push、不合并、不部署。
```

**B · 优化现有功能 / 新模型复审旧 AI 代码 · `brownfield-retrospective` + `flutter-dart-code-review` + `tdd-workflow` + `verification-loop`**

```text
$brownfield-retrospective $flutter-dart-code-review $tdd-workflow $verification-loop
执行前必须读取本文“B · 优化现有功能”公共模板，并与本案例专项内容组合；本代码块提供 Skills、场景输入和专项要求，不重复公共流程。

业务场景：举报、位置与个人数据控制（隐私设置、位置授权、举报与账号本地数据控制）。客户信息：[填写客户行业、用户角色、业务目标、关键流程、特殊业务规则、数据规模和验收指标]。本次范围：[填写具体端、模块、功能切片]。

任务：优化现有功能，重点用于新一代 AI 模型复审和改进旧 AI 模型生成的代码。

先核对当前仓库 HEAD、工作区状态、AGENTS.md/CLAUDE.md、DESIGN.md、docs/reference/feature-status.md、docs/README.md、API/WS/数据契约、真实代码和测试。以当前编译 profile、服务端运行时 feature gate 和真实设备证据区分 CURRENT、PLANNED、LOCKED、UNKNOWN、NOT_VERIFIED；不能把入口、源码或测试存在等同于功能已开放或端到端交付。

当前代码/测试定位锚点：lib/modules/security_privacy/、lib/modules/ops_governance/、lib/modules/social_graph/、lib/service/account_local_data_service.dart、account_local_data_inventory.dart；integration_test/d04_account_deletion_flow_test.dart、integration_test/settings/personal_history_acceptance_test.dart、test/unit_test/service/account_local_data_service_test.dart。核对举报、位置授权、账号本地数据清理/删除、账号切换与个人历史的真实边界。

个人数据与本地生命周期入口：lib/service/account_local_data_inventory.dart、account_local_data_service.dart、account_local_data_ownership.dart、account_local_files.dart、personal_history_key_service.dart、native_personal_history_sync.dart、web_personal_history_sync.dart；回归锚点包括 integration_test/d04_account_deletion_flow_test.dart、integration_test/settings/personal_history_acceptance_test.dart、test/unit_test/service/account_local_data_service_test.dart。核验账号本地数据盘点/清理、临时导出文件归属、加密历史备份/恢复和账号切换的真实支持范围；不得假定所有数据都能恢复、导出或服务端可见，也不得在未授权时触碰真实用户数据。

按 brownfield-retrospective 的 slice-first 方法，把范围限制在约 15 个文件或 2000 行以内。不要信任旧模型自评、注释或现有测试完整性；独立重建真实行为、调用链、数据流、权限边界、失败路径、并发/竞态、资源生命周期和跨端契约，建立改动前测试/性能/错误行为基线。

重点检查：逻辑正确性、边界条件、异常处理、幂等与重试、安全、性能热点、重复/过度抽象、可维护性和跨端一致性；特别排查只改响应未改查询/持久化、只修主路径漏掉其他分支、字段/可空性漂移、异常吞掉、UI-only 权限、mock 通过但真实路径失败、测试与实现共享错误假设等 AI 常见盲点。

每项发现提供文件/行号、证据、影响、风险和最小修复方案。优先行为保持型优化；先新增/修正测试证明问题，再做最小改动。涉及公共 API/WS、数据库结构、E2EE、权限语义或用户可见行为变化时先请求确认。Riverpod、MVVM/Repository、public.dart、SQLite migration manifest、WebSocket/WebRTC、DESIGN.md 和平台差异。

先在会话中输出基线和差距清单；不要自动创建 docs/retro 或重复报告。对范围内明确且行为保持的改进可以实施；完成后运行相关测试、静态检查和 diff review，报告改动前后证据与未验证项。不 commit、不 push、不合并、不部署。
```

**C · 测试现有功能 · `test-collaboration` + `ai-regression-testing` + `verification-loop`**

```text
$test-collaboration $ai-regression-testing $verification-loop
执行前必须读取本文“C · 测试功能”公共模板，并与本案例专项内容组合；本代码块提供 Skills、场景输入和专项要求，不重复公共流程。

业务场景：举报、位置与个人数据控制（隐私设置、位置授权、举报与账号本地数据控制）。客户信息：[填写客户行业、用户角色、业务目标、关键流程、特殊业务规则、数据规模和验收指标]。本次范围：[填写具体端、模块、功能切片]。

任务：测试现有功能，独立验证旧 AI 模型生成的实现。

先核对当前仓库 HEAD、工作区状态、AGENTS.md/CLAUDE.md、DESIGN.md、docs/reference/feature-status.md、docs/README.md、API/WS/数据契约、真实代码和测试。以当前编译 profile、服务端运行时 feature gate 和真实设备证据区分 CURRENT、PLANNED、LOCKED、UNKNOWN、NOT_VERIFIED；不能把入口、源码或测试存在等同于功能已开放或端到端交付。

当前代码/测试定位锚点：lib/modules/security_privacy/、lib/modules/ops_governance/、lib/modules/social_graph/、lib/service/account_local_data_service.dart、account_local_data_inventory.dart；integration_test/d04_account_deletion_flow_test.dart、integration_test/settings/personal_history_acceptance_test.dart、test/unit_test/service/account_local_data_service_test.dart。核对举报、位置授权、账号本地数据清理/删除、账号切换与个人历史的真实边界。

个人数据与本地生命周期入口：lib/service/account_local_data_inventory.dart、account_local_data_service.dart、account_local_data_ownership.dart、account_local_files.dart、personal_history_key_service.dart、native_personal_history_sync.dart、web_personal_history_sync.dart；回归锚点包括 integration_test/d04_account_deletion_flow_test.dart、integration_test/settings/personal_history_acceptance_test.dart、test/unit_test/service/account_local_data_service_test.dart。核验账号本地数据盘点/清理、临时导出文件归属、加密历史备份/恢复和账号切换的真实支持范围；不得假定所有数据都能恢复、导出或服务端可见，也不得在未授权时触碰真实用户数据。

先不要修改业务实现。盘点该场景已有单元、集成、契约、E2E、平台/设备测试和 CI 门禁，建立“需求/不变量 → 测试资产或 TEST-ID → 命令 → 证据”矩阵。覆盖正常路径、权限拒绝、非法输入、边界值、重复请求、并发、超时、故障恢复、旧数据兼容和跨端行为。

针对 AI 生成代码特别检查 mock/sandbox 与真实路径不一致、数据库查询/写入字段遗漏、序列化遗漏、仅测 happy path、异常吞掉、重试重复副作用和测试 fixture 迎合实现。只新增有区分力的测试，不复制重复用例、不降低阈值、不扩大 skip。docs/testing/execution.md、test/auto_test/execution_contract.json 和现有单元/Widget/集成测试；缺少真机标 BLOCKED。

逐项报告 PASS/FAIL/BLOCKED/NOT RUN、真实命令、退出码、测试数量和证据位置。发现缺陷先提供复现和最小修复建议；未经授权不修改业务代码。不得把未执行或环境缺失标记为 PASS。
```

#### ECC-124 · 产品组合、远程功能开关与会话恢复治理

**预计执行时间（单选一种模式）：A 新增功能 120 分钟 · B 优化现有功能 90 分钟 · C 测试现有功能 60 分钟**

**场景：** 产品编译组合、远程 Feature Flag、Manifest 契约与账号级运行时恢复

**A · 新增功能 · `product-capability` + `orch-add-feature` + `flutter-dart-code-review` + `tdd-workflow`**

```text
$product-capability $orch-add-feature $flutter-dart-code-review $tdd-workflow
执行前必须读取本文“A · 新增功能”公共模板，并与本案例专项内容组合；本代码块提供 Skills、场景输入和专项要求，不重复公共流程。

业务场景：产品组合、远程功能开关与会话恢复。客户信息：[填写产品 profile、目标平台、租户/账号范围、发布阶段和验收指标]。本次范围：[填写具体 feature key、路由、入口或恢复行为]。

任务：为当前产品组合新增或扩展一个功能门禁/发布能力。

先核对当前 HEAD、工作树、CLAUDE.md、docs/reference/feature-status.md、docs/testing/execution.md、后端 config/product-feature-manifest.json、产品 packaging-contract.md 与实际生成器。明确 Backend manifest、生成物和客户端运行时的所有权，不要把跨仓文件当作本仓可随意修改的输入。

按真实实现区分四种状态：编译产品组合 compiledProductFeatures、客户端本地硬关闭、远程 feature snapshot、灰度 rollout flag。不得把 rollout flag 塞进编译组合；不得手改 generated_product_features.dart，必须通过权威 manifest 与生成器更新。远程缺失/未知值默认关闭，core 的既有例外与父子 feature 关系必须保持；rtc_group 必须独立编译选入且同时依赖 rtc，不能从一对一 rtc 推导群通话已开放。

核对 FeatureScope 的 endpoint + uid + manifest hash 隔离、epoch/request 防旧响应覆盖、ScopedPreferenceWriter 持久化门、AppManifestService 的 hash/schema/compiled feature 完全匹配、RuntimeFeatureRecovery 的重试/取消和 E2EE 初始化顺序。新功能不得跨账号/服务端泄漏缓存，不得在 Manifest 不匹配时部分启用。

先写失败测试和跨仓契约检查，再实施最小改动。只修改批准范围内的 app_core/feature_flags、routing、入口和对应测试；涉及后端 manifest、产品白名单、权限或真实用户可见能力时先提出变更计划并标出所需跨仓批准。不得把入口可见、snapshot 有 true 或本地测试通过当作真实设备/生产验收。
```

**B · 优化现有功能 / 新模型复审旧 AI 代码 · `brownfield-retrospective` + `flutter-dart-code-review` + `tdd-workflow` + `verification-loop`**

```text
$brownfield-retrospective $flutter-dart-code-review $tdd-workflow $verification-loop
执行前必须读取本文“B · 优化现有功能”公共模板，并与本案例专项内容组合；本代码块提供 Skills、场景输入和专项要求，不重复公共流程。

业务场景：产品组合、远程功能开关与会话恢复。客户信息：[填写产品 profile、目标平台、租户/账号范围、发布阶段和验收指标]。本次范围：[填写具体 feature key、路由、入口或恢复行为]。

任务：独立复审现有实现并做行为保持型优化，重点检查旧 AI 生成代码的门禁遗漏。

先核对当前 HEAD、工作树、CLAUDE.md、feature-status.md、后端 product-feature-manifest、生成器、compiledProductFeatures、FeatureKeys、AppFeatureRegistry、AppManifestService、FeatureScope、FeatureRefreshLoop、RuntimeFeatureRecovery、RouteFeatureGuard 及真实测试。建立改动前行为基线，不信任注释或历史 PASS。

重点审查：编译能力与远程开关混淆；本地 hard-disable 被远程绕过；父子 feature 失配；rollout flag 错走 isEnabled；endpoint/uid/profile 变化时缓存串号；请求乱序后旧 snapshot/ETag 覆盖新值；不完整 snapshot 被当作 complete；Manifest hash/schema/compiled features 只做部分比较；重试循环无限并发、dispose 后仍写入、失败后无恢复；路由隐藏但深链直达绕过门禁；E2EE 开关与实际加密模式混淆。

每项发现给出文件/行号、真实复现、影响、风险和最小修复。优先先补能区分错误实现的测试，再做小范围修复。不得更改产品白名单、服务端权限语义、E2EE 安全边界或发布阶段默认值来换取测试通过。不得手改生成物，不新增重复的 feature registry 或第二套 retry loop。

完成后执行相关 feature_flags / routing 定向测试、静态分析和适用的项目 PR 测试分片。报告真实命令、退出码、测试数量、变更前后差异与未验证的平台；不 commit、不 push、不合并、不部署。
```

**C · 测试现有功能 · `test-collaboration` + `ai-regression-testing` + `verification-loop`**

```text
$test-collaboration $ai-regression-testing $verification-loop
执行前必须读取本文“C · 测试功能”公共模板，并与本案例专项内容组合；本代码块提供 Skills、场景输入和专项要求，不重复公共流程。

业务场景：产品组合、远程功能开关与会话恢复。客户信息：[填写产品 profile、目标平台、租户/账号范围、发布阶段和验收指标]。本次范围：[填写具体 feature key、路由、入口或恢复行为]。

任务：不修改业务实现，独立验证当前 feature gate、manifest 和恢复链路。

先核对当前 HEAD、工作树、CLAUDE.md、docs/reference/feature-status.md、后端 manifest、生成器、真实代码和测试。建立“需求/不变量 → 测试文件 → 命令 → 证据”矩阵。至少覆盖：
- 编译组合未包含的功能即使远程返回 true 也必须关闭；本地硬关闭优先于远程 true。
- rollout flag 与产品组合键使用不同判定入口；父子 feature 和 rtc/rtc_group 独立选择正确。
- endpoint、uid 或 manifest hash 变化后缓存隔离；旧请求迟到不得覆盖新 scope；旧 ETag 不得跨账号复用。
- 缺少/未知/类型错误的 feature 值 fail-closed；不完整 snapshot 不得结束恢复。
- manifest hash、schema version、compiled features 任一不匹配必须拒绝；未知新 contract 不得被激进解释为启用。
- 网络暂时失败后按有界退避恢复；并发触发合并；dispose/logout/换账号后无重试、无旧状态回写。
- 路由直达、菜单入口、深链和实际调用前都复核 feature；UI 隐藏不能替代权限/能力门。
- E2EE 能力可见性与 EncryptionModeService 的实际加密策略不得混淆。

优先使用 test/unit_test/app_core/feature_flags/app_feature_registry_test.dart、app_manifest_scope_test.dart、app_manifest_cache_recovery_test.dart、feature_refresh_loop_test.dart、runtime_feature_recovery_test.dart 和 test/unit_test/app_core/routing/route_feature_guard_test.dart。执行定向 Flutter 测试、dart analyze，并按 docs/testing/execution.md 的真实执行合同运行适用 PR 分片。涉及 Android 真机、macOS/Web 或真实 Backend 的项目必须分别标记已验证/未验证。

逐项报告 PASS/FAIL/BLOCKED/NOT RUN、命令、退出码、测试数和证据位置；不得因 mock 通过而宣称真实服务端/多端发布验收完成。
```

## 维护说明

- 本文只维护本仓库职责范围内的提示词；跨仓案例的统一索引位于 [imboy 后端主仓 docs/prompts/README.md](https://github.com/imboy-pub/imboy/blob/main/docs/prompts/README.md)。
- 修改案例时保持 ECC 编号不变；新增案例先在后端主仓索引登记编号和归属，避免重复。
- Skill 名称必须与 ECC `skills/<name>/SKILL.md` 中的目录名一致；ECC 升级后应重新核对可用性。
- 提示词是任务入口，不是执行结果或质量证明；验收以真实代码、测试和 CI 证据为准。
