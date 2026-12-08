# 群协作修复车道缺口登记表 / Group-Collab Gap Register

> 本文件是本车道**唯一持久状态**（上下文吃紧时以它接力）。
> 审查来源：群协作全生命周期 brownfield 复审（2026-12-08，imboy@4d00aecbb / imboyapp@b1372fc5f）。
> 授权：属主已预授权全部 Flutter 侧修复（含用户可见变化与 E2EE 本地缓存清理）；无人值守执行，不合并 main。

- **Branch**: `fix/group-collab-gaps-20261208`（base = b1372fc5f；**已 rebase 到 main=603f67d81（含 #137 治理门），31 笔 SHA 二次重写并全量迁移本表（按提交主题配对，31/31）**）
- **Current phase**: Phase 6→呈批合并（全队列 done / wont-fix(带因) / BLOCKED-UNATTENDED(设备类)；**PR：https://github.com/imboy-pub/imboy-flutter/pull/147（属主令合并 main，合并执行中）**）
- **推送备注**：pre-push script-layout 钩子被外来非本车道 scripts/ 文件误拦（其他车道遗留 h2_*.sh/autotest/__pycache__），按仓内官方逃生门 `IMBOY_SKIP_PRE_PUSH=1` 推送；我方内容在同一轮已过 dart-analyze-full/error-code-sync/api-contract 全部实质钩子 + 本地全量回归 6557/6557
- **硬边界**: 后端仓 `imboy/` 只读——只出方案不改码。
- **完成定义**: 全 Wave 收口后留修复分支 + Draft PR（不合并）；PR 正文 = 用户可见变化清单 + 后端修复方案全文。

## 接力偏差记录（已按保守解处置）

| 时间 | 偏差 | 处置 |
|---|---|---|
| 2026-12-08 | 接力预期工作区恰 2 个未提交文件，实际 3 个：多出 `lib/page/chat/p2p_call_screen/p2p_call_screen_provider.dart`（+15/-13，属并行的支付复审车道，非本车道文件） | 不触碰、不提交、不还原；本车道所有 git add 一律显式路径 |
| 2026-12-08 | 接力时检出在 `fix/payment-retro-20261208` 分支（HEAD=b1372fc5f=origin/main 祖先，origin/main 仅多 2 个 docs 提交 #143/#145） | 从 b1372fc5f 建本车道分支（FL-G01 基线 3/3 绿在此状态实测复验），不追 origin/main（避免卷入 docs 提交且保持已验证基线） |
| 2026-12-08 | FL-G01 提交首次被 lefthook dart-fmt 拦（格式化落盘后 staged 版本过期） | 重新 add 后二次提交成功 `5279d834a`（已知钩子坑） |
| 2026-12-08 | **并行的支付/频道复审执行车道（L1-L6，`.task-state/imboy-retro-20261208/`）与本车道同时段运行**：其后端腿 L1/L2/L3/L6 在 imboy 仓 `fix/payment-channel-retro-20261208` 已有 3 笔提交；其 Flutter 腿 L4 在本检出有 p2p WIP（即上表外来文件）且尚未提交、状态文件未落 | 双方互斥清单对称（对方把我方 group 文件列禁碰，我方不动其 payment/p2p 文件）；残余风险=同检出分支切换踩踏——**收口时必须做分支血统审计**：`git log b1372fc5f..HEAD` 逐笔核对路径，凡触碰 payment/channel/p2p 路径的提交=外来污染需剥离，我方提交若落在对方分支则从 reflog 追回 cherry-pick；Wave 1 五 agent 已用统一 mkdir 锁 `/tmp/grouplab-git.lock` 串行化 git 操作（与对方锁 `/tmp/imboy-retro-git.lock` 不同名，无法互斥——靠文件族分区+路径审计兜底） |
| 2026-12-08 | 实测坑两条（A4 报告）：① `flutter analyze <单文件>` 会产生 barrel-import 误报，**以全项目 `flutter analyze` 结果为准**；② 多 agent 并行期 `flutter test test/unit_test/page/group/` 全目录会出现他 agent in-flight 文件的瞬态失败（A5 公告测试 AM 状态中间态），Wave 收口统一复跑判定 | 已知悉；Wave 收口回归必须等全部 agent 收口后跑 |
| 2026-12-08 23:0x | **分支踩踏成真并已处置**：终局血统审计发现支付车道 L4 的 RED 提交 `20d0349e6`（test(channel) G-F01 paywall，22 文件=i18n yaml+生成 strings .g.dart+widget test）于 21:09:45 落在我分支（对方 agent 在共享检出上提交时检出正处我分支）；对方已在自家分支重做同内容 `70810e4bf`（**patch-id 完全相同 f5ba9b54**，其 12 笔工作完整保留在 `fix/payment-retro-20261208`） | 处置=`git rebase --autostash --onto b3089cf9c 20d0349e6` 剥离冗余笔；27 笔我方提交重放换 SHA（旧→新已全量迁移至本表各行；b3089cf9c/5279d834a 在剥离点之前 SHA 不变）；树差验证=恰为外来 22 文件逆转；autostash 干净弹回（p2p 外来 WIP 与本表未提交改动无损）；术前 tip=742da5d74、术后 tip=**9056c48d0**。对方零丢失；若对方 lane 状态文件引用 20d0349e6，应改引自家 70810e4bf |

| 2026-12-09 | **合并前 CI 双红门甄别与修复**：PR #147 首 run 两红——①file-size 棘轮真违规：G-04 在 `message_s2c.dart` +4 行使旧债文件（1649>1200）净增长，修法=净零化（删 3 行高频 debug 打印+注释压缩，1653→1649=基线，聚焦回归 3613/3613 绿）；②macos-component 红=digest-mismatch 假象+分片抖动（本机 macOS 全绿、linux/web 绿，同内容复跑转绿）；次 run 仍红=file-size 门**前置断言撞 base 漂移**（#137 合入 main 后 test-merge 父母≠PR_BASE 快照，`BLOCKED: expected a test merge...`——门设计只认线性 head，非内容问题） | 修法=分支 rebase 到新 main（head 含 base 的 merge-commit 方案会再次触发同断言，rebase 是唯一正确形）；31 笔 SHA 二次重写，登记表按提交主题配对全量迁移（31/31 零残留）；**运行中 CI 的 job 日志在 run 完成前不可取**——绕道 `gh api repos/:repo/actions/jobs/:id/logs` 可直取（本次根因即由此定位） |

## Wave 0（已完成）

| ID | 项 | 状态 | 提交 |
|---|---|---|---|
| FL-G01 | memberLeave `g!` 空崩溃毒丸（离线批次 ACK 卡死）+ member_count 负数（G-13.4 计数下限 0 一并修） | ✅ done | 5279d834a（测试 3/3 绿复验） |

## Wave 1（Flutter 侧，TDD：先失败测试 RED→修→绿→analyzer 零告警→提交）

| ID | 优先级 | 证据（file:line） | 修法 | 分区 | 状态 |
|---|---|---|---|---|---|
| G-02 | P2 | group_list_service.dart:617-619（self 离开只删两行，会话/消息残留仍可发送） | memberLeave self 分支复用 `GroupDetailService.cleanData`（补会话/消息清理+refresh_conversations） | A1 | ✅ done：5e5a3d843(RED)+4afc50d73(fix)；self 分支两行→`GroupDetailService().cleanData(groupId)`；leave/join 三文件 10/10 绿 |
| G-03 | P2 | cleanData / memberLeave(self) 均无 E2EE 清理 | 按 gid 清 E2EE 材料：内存 outbound/inbound/staleGids + secure storage 删 `megolm_inbound_<gid>:`、`group_e2ee_mode_<gid>`、grant 前缀。**并入 A1 串行尾段（同文件禁并行）** | A1 尾段 | ✅ done：b54cf5429(RED 编译期 forgetGroup 不存在)+626df609e(fix)；新增 `group_session_service.forgetGroup`（内存 outbound/inbound/restoredGrants/staleGids/sendLocks + secure storage 三族键）；单点接入 cleanData（同时覆盖 dissolve/leave/self-leave 三路径，不重复调用）；Megolm 全链路实证（退群后同 session 解密必须失败）。⚠️设计取舍：secure storage 清理失败只记日志不 fail-closed（避免打断离线批次 ACK，logout 全量 purge 兜底）——若产品要求硬保证需后续升级重试/上报 |
| G-04 | P2 | memberJoin:586-604 丢 WS payload 昵称/头像（非好友显示空） | memberJoin 用 WS payload 的 nickname/avatar（contact 仅兜底） | A1 | ✅ done：acf062d03(RED 编译期：管道无 nickname 入参即缺陷本体)+3c4e5e438(fix)；service +nickname/avatar/account 可选入参（payload 优先、contact 兜底、齐全时跳过补拉）；`message_s2c.dart` 唯一调用点直传（额外触碰文件，仅传参 4 行）；含「payload 齐全 0 次 HTTP」断言，2/2 绿 |
| G-05 | P2 | memberJoin 成功后不发 `GroupMemberUpdateEvent`（消费方 group_avatar_cache.dart:24-27） | memberJoin 成功后补发 `GroupMemberUpdateEvent(changeType:'join')` | A1 | ✅ done：b8def07d2(RED Actual:[])+181259b06(fix)；4/4 绿含反向合同（重复 join 不发事件） |
| G-13.2 | P3 | init_group_self_heal.dart:63 `on Exception` 接不住 Error | memberLeave 全函数异常兜底不向离线事务逃逸（A1 一并修） | A1 | ✅ done（保守双修）：13.2a c60bd65c4(RED)+8b9eb12d5(fix)——实际路径 `lib/config/init_group_self_heal.dart`（行号吻合）；StateError 穿透 on Exception 落入 trigger 兜底谎报 skipped:1，修后 3/3（既有并发用例契约精化 skipped:0，自觉更新非回归）；13.2b 3a79e33db(RED)+9a955a40a(fix)——memberLeave 全函数兜底（注入驱动哨兵 StateError 直抛调用方为 RED），4/4 绿；头像缓存失效事件移到兜底之外（退群事实成立仍 fire） |
| F-4 | P2 | mention_model.dart:89-121 三函数 role=5 徽标空白（副群主）；i18n 键 `t.group.groupRoleViceOwner` 已存在 | 三函数补 case 5 副群主徽标 + 注释补角色 5 + 单测 | A3 | ✅ done：266e7db23(RED)+97168fad1(fix)；mention_model 47/47 绿、component/chat 321/321 绿。⚠️审查快照修正：i18n 键实际=`t.enterpriseApp.groupRoleViceOwner`（relay 所写 `t.group.` 命名空间无此键）；徽标配色取 admin（primary）支——依据既有"双蓝策略"注释与 GroupRole 权限族，测试固化 role5 同 role3 同色 |
| G-09 | P3 | group_member_page.dart:78-79,134-185 不订阅 `GroupMemberRoleEvent`，徽章不实时 | 补订阅（按 gid 过滤 copyWith(role:)）+ widget 测试 | A4 | ✅ done：a5028f932(RED)+4d9ab2b3b(fix)；widget 2/2+相关 38/38 绿；复用禁言事件订阅模式；范围裁量=`_myRole` 不同步（本页仅加载判定用、refresh 自愈，最小改动） |
| G-11 | P3 | group_vote_service.dart:229 死代码硬 cast | 删除或改 parseModelString | A5 | ✅ done：c7ecd4a66；⚠️审查快照修正：非死代码（cast 被构造参数消费；下游 VoteEndedEvent 全仓零监听者才显"死"）——真缺陷=WS 松散字段非 String（如 int TSID）时硬 cast 抛 TypeError 被方法级 catch 吞掉、事件丢失；改 parseModelString（model_parse_utils.dart:7 既有 helper），String 形态行为逐字不变；测试 2/2 |
| G-12 | P3 | group_announcement_provider.dart:217-241 publish/delete 空 catch | 补日志（保持吞错语义，只加可观测性） | A5 | ✅ done：e008290b8；publish:217/delete:239 各补 iPrint，吞错语义/控制流/返回值零改动；测试 2/2（serviceContainer.put 注入 Stub + debugPrint 捕获断言，均仓内既有模式） |
| G-13.1 | P3 | group_member_repo_sqlite.dart:159-161 account 列 `null.toString()`→字符串 "null" 落库 | 改 `parseModelNullableString` + insert_map 回归测试 | A6 | ✅ done：b3089cf9c(RED)+f6f59fa3d(fix)；新测试 3/3；就近 repo 族 89/89 绿；⚠️审查快照修正：真缺陷在 `save()` 命中已存在行走 `update()` 分支，`toInsertMap()` 用模型非空字段无此问题 |

## Wave 2（Wave 1 收口后）

| ID | 优先级 | 证据 | 修法 | 状态 |
|---|---|---|---|---|
| G-07 | P2 | group_vote_page.dart:87-142 / group_task_page.dart:126-152 / group_schedule_page.dart:82-100 三创建页无请求级防重（重试双建） | 三页面 in-flight 锁 + 单测；requestId 受理合同需后端配合——只做客户端半边，后端依赖记录于本表 | ✅ done：93b2f53d9(test)+86a2aaf41(fix) 三页合一；统一「忽略」策略（实例级 `_creatingXxx` + try/finally 全程包裹，取消/失败/异常路径均释放，原有行为零语义变化）；测试经 `HttpClient.adapterForTest`（仓内既有 @visibleForTesting 注入点）Dio adapter 层按 URI 计数，stub 挂起精确构造在途窗口；RED=在途二次触发 POST 计数 2，GREEN=1；**后端依赖（根治项）：服务端 requestId 幂等受理**（同 requestId 重复受理返首次结果）——覆盖弱网重放/多端并发/崩溃重装，客户端锁只防同一 UI 会话内双击，已写入提交 message 与测试文件头注释，需后端另行立项 |
| G-06 | P2 | widgets/group_info_card.dart:50-51 + group_detail_page.dart:328-331 编辑入口无角色门（后端恒 success 是根因 BE-P2-2，只记录不改后端） | 编辑入口按 `GroupDetailService.role()`（owner/vice）置灰 + 行为矩阵测试补用例（Flutter 半边） | ✅ done：28379914d(RED)+1e9af52d8(fix)；新增纯函数 `canEditGroupInfo`（委托 `GroupRole.isSeniorAdmin` code∈{4,5}，未知/非法 code fail-closed=false）；三道防线=入口隐藏+外层 onTap 置 null+点击时以 provider 最新 role 重判（竞态双保险）；口径与后端 `?IS_OWNER_OR_VICE_OWNER` 一致（admin=3 不在编辑权限域，已读后端源码证实）。**后端依赖（只记录）：BE-P2-2 `group_handler.erl:543-548` 吞一切错误恒 200 success（含越权拒绝也 success），客户端门=假成功防线，根治在后端**。page/group 全目录 450/450 绿 |

## 测试缺口处置

| 项 | 处置 |
|---|---|
| 客户端防重测试 | 并入 G-07 |
| 删除聚合回退 widget 用例 | 可选，时间富余才做 |
| 网络恢复 / 双账号 | device 类 → `BLOCKED-UNATTENDED`（无人值守禁真机/模拟器交互） |

## Wave 3（后端修复方案，只读后端仓，不改码）— ✅ 方案文档已产出

**落点**：[backend-fix-plan.md](./backend-fix-plan.md)（15 条，含每条 file:line+代码摘录+最小补丁文本+EUnit 建议+风险回滚+Flutter 依赖关系表；基线 imboy@1cd5594ac；未提交，随车道 docs 提交统一入库）。

| ID | 级别 | file:line | 摘要 |
|---|---|---|---|
| BE-P0-1 | P0 | group_member_logic.erl:555 | 裸数值 `TargetRole < CallerRole`：vice(5)>owner(4) 反转，vice 可踢/降 owner；vice 全员不可处置 |
| BE-P1-1 | P1 | group_member_logic.erl:413 + group_member_ds.erl:496 | 禁言只查操作者；update_mute WHERE 仅 gid+uid 且 `{ok,_}->ok` 0 行假成功 |
| BE-P1-2 | P1 | group_member_logic.erl:128 | 自退分支零守卫（journal 路径有 `Owner=/=Actor` 守卫而 PG 路径没有，两通道语义分裂）；`group/transfer`（group_handler.erl:755）已有现成出口 |
| BE-P1-3 | P1 | group_logic.erl:597 | exists=false 零授权建群/复活；**加重**：解散是硬删除（group_ds.erl:609）→ exists=false 必真，任意人可复活任意历史 Gid 并成 owner，且不插 owner 成员行；face2face 主流程同事务先建群，此分支=纯攻击面残余（候选直接删除） |
| BE-P1-4 | P1 | group_member_handler.erl:166 + group_member_ds.erl:138 | 容量预检 tx 外无 tx 内重校验；三条建群路径初始成员零容量校验 |
| F-1 | P2 | group_vote_logic.erl:311 | cancel_vote 无状态/成员校验（**加重**：缺 cast/update 都有的 is_member IDOR 防御），物理 DELETE（group_vote_repo.erl:495）改写已关闭投票结果 |
| F-2 | P2 | group_schedule_logic.erl:422 | process_reminders/0 全仓零调用方；ecron 清单（sys.local.config:427）无日程作业 |
| BE-P2-1 | P2 | group_member_handler.erl:498 | role 端点 range 1..3 + 陈旧注释"3=群主"与 hrl（3=admin）冲突；vice 永不可经 API 任命 |
| BE-P2-2 | P2 | group_handler.erl:543 | process_group_edit 吞掉一切错误恒 200 success（G-06 对齐项，含越权也 success） |
| BE-P2-3 | P2 | group_notice_logic.erl:444 | 公告域只认 3/4，副群主(5)被拒——与 hrl 矩阵及 `check_admin`(Role>=3) 不一致；根因 imboy_const.hrl:220 无 5 |
| BE-P2-4 | P2 | group_member_ds.erl:548 | update_role 无 status 过滤、0 行假成功；同文件 :558 已有严格版 `update_active_role_tx` 仅转让在用 |
| BE-P2-5 | P3 | group_vote_logic.erl:265 | update_vote 缺 end_at 过期校验（cast 有） |
| BE-P2-6 | P3 | group_schedule_logic.erl:394 | 已取消日程仍可 confirm；create 参与人不校验群成员 |
| BE-P2-7 | P3 | group_task_logic.erl:694 | assign_users 不校验目标是否群成员，可派任意 uid |
| BE-P2-8 | P3 | group_vote_repo.erl:222 | update_vote_status_tx WHERE 无 `status=1` 前置，close/cast 竞态 |

**审查快照修正（本档为准）**：① BE-P0-1 行号 :555（原记 :561 是该函数 service_unavailable 分支）；② 角色数值语义=4 群主/5 副群主（group_role.hrl），权威序按值排列 1<2<3<5<4，role_rank/1 映射（1→1,2→2,3→3,5→4,4→5）；③ 容量口径全核实（foundation.up.sql:4269 DEFAULT 1000 真源；group_agg 500 未接线、Flutter maxMembers=500 零消费）。

可选 P3（已完成 9056c48d0，注释级零行为变化，domain 70/70 + 全项目 analyzer 绿）：
- F-6 ✅ `Group.roleOf` 🚨红字"不可用于权限判定"（vice/admin/guest 折叠为 member；例外仅实体内 canTransferBy/canDissolveBy 的 owner 粗判定）
- F-10 ✅ dissolved 映射说明（后端解散=硬删除，flag 无线上来源，定位=本地残留行防御终态守卫；未来软解散须在此接线）
- F-1 ⚠️原发现细节散佚、CLAUDE.md 现树无可证伪口径错误→ wont-fix（原目标不可复现）；**实质吸收进 F-6 同笔**：domain/group.dart 头注释原把"500/group_agg"当权威引用，已改为容量口径警示（真源=DB member_max DEFAULT 1000，禁用 500 做本地闸）。
- 编号注意：本节 F-1/F-6/F-10 为审查会话 Flutter 侧编号，与 backend-fix-plan.md 的 F-1（cancel_vote）/F-2（process_reminders）**同号异义**（后者已在文档头部声明编号重 derive）。

## 每 Wave 收口动作

1. 更新本表状态列。
2. 聚焦回归：`flutter test test/unit_test/page/group/ test/unit_test/service/ test/unit_test/unit/`。
3. verification-loop 小结。
4. 全部收口后：Draft PR（分支推送走 HTTPS+gh；本机 SSH push 必 SIGPIPE）；不合并。
