# OA SSO 解耦兼容合同 / OA SSO Decoupling Compatibility Contract

> 记录日期 / Recorded: 2026-12-03
> 依据 / Basis: RUN IMBOY_APP_DECOUPLING_20261203_RUN01 T02 表面矩阵（main `edb720abc` 审计，行号以该提交为准）+ PRD §4.2 / ADR-09（任务包 DECISIONS.md 冻结）
> 结论 / Verdict: 解耦不改客户端 OA SSO 代码与合同（T02 §F FL01：仅合同适配）。

---

## 1. Application 依赖定性：可选保留 / Dependency = Optional, Retained

OA SSO（出站免登 / 入站登录 / JSBridge 取码三链路）依赖的只是**已登记 OA 应用的公开标识 `application_key`**（等同 OAuth client_id，非 secret）+ 服务端登记表。客户端不持有、不签发任何 secret。

- PRD §4.2 将「需要 Application 配置的 OA SSO/应用发现能力」划为**保留的可选能力**。
- ADR-09 明确「现有 OA SSO 不动」；通用 SSO（BE10）为新增独立端点，不扩展 OA SSO 既有端点。
- 证据：请求体仅 application_key/redirect_uri/nonce（`lib/modules/enterprise_oa/data/oa_sso_api.dart:92-106`）；构建配置面 `IMBOY_WL_OA_APPLICATION_KEY` 等全部来自 dart-define（`lib/modules/enterprise_oa/enterprise_oa_runtime_config.dart:125-145`）。

## 2. 解耦后客户端合同不变 / Client Contract Unchanged

Application 解耦**不改变**以下客户端合同；若后端强制改字段才升级为代码改动（当前 RUN 无此计划）：

| 合同要素 | 冻结值 | 位置 |
|---|---|---|
| 出站签发路径 | `POST /api/v1/oa/sso/code` | `lib/modules/enterprise_oa/data/oa_sso_api.dart:23` |
| 签发请求字段 | `application_key` / `redirect_uri` / `nonce` | `oa_sso_api.dart:92-106` |
| code 有效期 | 60s（响应缺省/非法时回落恒值 60，同 code 不重试） | `oa_sso_api.dart:55-58`；`lib/modules/enterprise_oa/domain/oa_sso_issue.dart:47` |
| 入站交换路径 | `POST /api/v1/oa/login/{exchange,link,register}` | `lib/modules/enterprise_oa/data/oa_login_api.dart:8-32` |
| 入站 proof 字段 | `application_key` + `code_verifier`(PKCE) + `did/cos/dname/dvsn` 设备指纹 | `lib/modules/enterprise_oa/presentation/oa_login_page.dart:137-163` |
| 工作台发现 | `GET /api/v1/workbench/entries`（按实例返回） | `lib/modules/enterprise_oa/data/oa_workbench_api.dart:44-53` |
| JSBridge 取码 | `getAuthCode` 只回一次性 code 信封，不回 IMBoy Token；无登记应用回 `app_not_configured` | `lib/modules/enterprise_oa/data/oa_bridge_auth_code.dart:39-112` |

## 3. 无 Application 部署：fail-closed 不渲染 / No-Application Deployment Fails Closed

未配置 OA 应用（或配置不完整）的部署**不会破坏工作台**，OA 入口自动消失：

- 入口最终可见性 `runtimeEntryEnabled = brand.oaEntryEnabled && ssoConfigComplete`（key 合法 + redirect_uri 与 oa_origin exact 同源），fail-closed：`lib/modules/enterprise_oa/enterprise_oa_runtime_config.dart:83-90`。
- 工作台应用发现 entries 为空时仅应用入口消失，工作台其余功能不受影响。
- 平台面既有事实：入站 OA 登录仅 Android；工作台 entries 支持 Android/iOS/macOS，Web 恒禁用（T02 §A.3/§F FL08）。

## 4. 回归锚点 / Regression Anchors

`test/enterprise_oa/`（17 文件）+ `integration_test/enterprise/oa_login_real_backend_test.dart`、`oa_webview_native_session_test.dart`、门脚本 `scripts/oa_native_sso_gate.py`。任何触碰 OA SSO 的后端合同变更必须先跑该集合。
