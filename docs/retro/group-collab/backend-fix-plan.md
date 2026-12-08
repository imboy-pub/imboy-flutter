# 群协作后端修复方案（Wave 3 后端取证车道）

> **审查基线**：imboy@`1cd5594acb11ba64bb1c7840ff2cd59c62168bbb`（分支 `fix/payment-channel-retro-20261208`，2026-12-08 检出）。
> 注意：该分支上有并行车道的 billing/channel/payment 未提交 WIP，与本方案无关，未触碰。
>
> **只读声明**：本档为「动嘴不动手」方案文档。取证过程对 `imboy/` 后端仓严格只读
> （git log / Read / Grep），未修改、未提交、未 build、未跑任何后端测试。
> 本档唯一可写落点为 `imboyapp/docs/retro/group-collab/`（本车道专属目录），由主会话统一提交。
>
> **编号口径声明**：本档编号为本车道复审 re-derive。能对齐原审查会话确认项的直接沿用
> 原号（BE-P0-1、BE-P1-1..4、F-1/F-2）；原会话的 BE-P2-1..8 / F1-F8 完整清单已散佚，
> 新发现按 BE-P2-x、F-x 续排。**与原会话编号可能不完全一致，一律以本档 file:line 为准。**
>
> **角色数值口径（全档统一）**：来自 `imboy/include/group_role.hrl`——
> 0=undefined，1=普通成员(?ROLE_MEMBER)，2=嘉宾(?ROLE_GUEST)，3=管理员(?ROLE_ADMIN)，
> 4=群主(?ROLE_OWNER)，5=副群主(?ROLE_VICE_OWNER)。
> **数值大小 ≠ 权威序**：显式权威序为 member(1) < guest(2) < admin(3) < vice(5) < owner(4)。
> Flutter 客户端禁言矩阵同语义（客户端权威序 1<2<3<5<4 即按角色值排列的
> member<guest<admin<vice<owner），两侧数值映射一致，差异仅在"谁比谁大"的比较方式。

---

## 目录

| ID | 级别 | 位置 | 一句话 |
|----|------|------|--------|
| BE-P0-1 | P0 | group_member_logic.erl:555 | 角色权限序裸数值反转：副群主(5)>群主(4) |
| BE-P1-1 | P1 | group_member_logic.erl:413 + group_member_ds.erl:496 | 禁言零目标校验 + 0 行更新假成功 |
| BE-P1-2 | P1 | group_member_logic.erl:128 | 群主无守卫自退（幽灵群） |
| BE-P1-3 | P1 | group_logic.erl:597 | group/edit 建群/复活分支零授权 |
| BE-P1-4 | P1 | group_member_handler.erl:166 + group_member_ds.erl:138 | 容量校验事务外 + 建群路径零校验 |
| F-1 | P2 | group_vote_logic.erl:311 | cancel_vote 关闭后仍可撤票（物理 DELETE 改写已定结果） |
| F-2 | P2 | group_schedule_logic.erl:422 | process_reminders/0 无 ecron 入口，提醒永不派发 |
| BE-P2-1 | P2 | group_member_handler.erl:498 | 角色 API 语义冲突：range 1..3 + 恒无副群主 + 陈旧注释 |
| BE-P2-2 | P2 | group_handler.erl:543 | group/edit 恒返回 success（错误吞掉，越权也 200） |
| BE-P2-3 | P2 | group_notice_logic.erl:444 | 公告域排除副群主，与 hrl 权限矩阵/其他域不一致 |
| BE-P2-4 | P2 | group_member_ds.erl:548 | update_role 无 status 过滤、0 行假成功（已有更严版本未用） |
| BE-P2-5 | P3 | group_vote_logic.erl:265 | update_vote 不过期校验（过 end_at 仍可改票） |
| BE-P2-6 | P3 | group_schedule_logic.erl:394 | 已取消日程仍可确认参与；参与人未校验群成员 |
| BE-P2-7 | P3 | group_task_logic.erl:694 | 任务 assign 目标不校验群成员（可派给任意 uid） |
| BE-P2-8 | P3 | group_vote_repo.erl:222 | close_vote UPDATE 无 status=1 前置条件（close/cancel 竞态） |

---

## 0. 关键容量口径（所有方案的前置约束）

**容量真源 = DB 列，不是任何代码常量**：

- `imboy/priv/migrations/00000001_foundation.up.sql:4269`：
  `member_max integer DEFAULT 1000 NOT NULL`
- `:4280`：`CONSTRAINT chk_group_member_max CHECK ((member_max > 0))`（每群可配，>0 即合法）
- `:4361`：`COMMENT ON COLUMN public."group".member_max IS '允许最大成员数量'`

**两个 500 都不是生产口径**：
- `imboy/src/domain/group_agg.erl:56` `?MAX_MEMBERS = 500`——该文件 `:21` 自注
  「生产路径不经聚合接线——load/save_aggregate（T2.2）保留为 I/O 外壳参考」；
  全仓无生产调用方（仅 group_ds.erl:915-926 的 I/O 外壳）。
- Flutter `imboyapp/lib/modules/group_collab/domain/group.dart:35`
  `static const int maxMembers = 500;`——全仓 grep 无任何消费点（`isFull` getter 同样零调用）。

**结论**：任何用 500 做后端容量上限的方案都会错杀 501..1000 区间的既有群。
后端方案一律读写 `group.member_max`。口径护栏见
`imboy/docs/engineering/engineering-guardrails.md` §2（预算参数 ≠ 实测容量）。

---

## 1. BE-P0-1（P0）角色权限序裸数值反转

- **file:line**：`imboy/src/logic/group_member_logic.erl:555`（`validate_target_role/3` 的比较）；
  同一函数被踢人 `leave/3`（:135）与改角色 `update_role/4`（:239）共用。
  角色常量：`imboy/include/group_role.hrl`（ROLE_OWNER=4，ROLE_VICE_OWNER=5）。

- **缺陷**：`TargetRole < CallerRole` 用裸数值判断"目标低于操作者"，但数值语义里
  副群主(5) > 群主(4)。后果：
  1. 副群主可降级/踢出群主（4 < 5 通过校验）——权限序完全反转；
  2. 全员无法处置副群主（owner(4) 对 vice(5)：4<5 失败；vice 对 vice：5<5 失败）——互踢死锁。

```erlang
%% group_member_logic.erl:551-563
validate_target_role(Gid, TargetUid, CallerRole) ->
    case group_member_ds:get_member_info(Gid, TargetUid, <<"role">>) of
        {ok, TargetInfo} ->
            TargetRole = maps:get(<<"role">>, TargetInfo, 0),
            case TargetRole < CallerRole of          %% ← :555 裸数值，5(副) > 4(主)
                true -> ok;
                false -> {error, <<"无权修改同级或更高权限成员的角色"/utf8>>}
            end;
```

- **最小补丁文本**（新增显式权威序函数，替换裸比较；不动 DS 层与 handler 签名）：

```erlang
%% group_member_logic.erl 新增（validate_role_permission 同模块内）：
%% 显式权威序：member(1) < guest(2) < admin(3) < vice(5) < owner(4)。
%% 数值角色值 ≠ 权威序（副群主=5 数值最大但权威低于群主=4）。
-spec role_rank(integer()) -> integer().
role_rank(?ROLE_MEMBER)     -> 1;
role_rank(?ROLE_GUEST)      -> 2;
role_rank(?ROLE_ADMIN)      -> 3;
role_rank(?ROLE_VICE_OWNER) -> 4;
role_rank(?ROLE_OWNER)      -> 5;
role_rank(_)                -> 0.   %% 非成员/未知角色：最低，天然拒绝

%% :555 替换为：
            case role_rank(TargetRole) < role_rank(CallerRole) of
                true -> ok;
                false -> {error, <<"无权修改同级或更高权限成员的角色"/utf8>>}
            end;

%% 并在 validate_target_role 通过后追加 owner/vice 处置守卫（update_role 与踢人共用）：
%% 目标为 owner(4) 或 vice(5) 时，仅 owner 可操作（vice 永远不能处置 owner；
%% owner 降级 vice 属合法治理动作）。
            case role_rank(TargetRole) >= role_rank(?ROLE_VICE_OWNER) andalso
                 CallerRole =/= ?ROLE_OWNER of
                true  -> {error, <<"仅群主可以变更副群主或群主"/utf8>>};
                false -> ok
            end;
```

配套（同一 P0 的收尾）：
- `update_role` 的**新角色值**需补赋权矩阵守卫（详见 BE-P2-1）：`role_rank(新Role) >= role_rank(操作者)` 时拒绝（不能授予 ≥ 自身的角色）；
- 群主角色只能经 `group/transfer` 变更（`group_handler.erl:755` 已有该端点），`role` 端点永远不得写入 `?ROLE_OWNER`。

- **回归测试建议**（新模块 `test/logic/group_member_logic_role_order_tests.erl`，
  按 guardrails §3 用一次性库 + `EUNIT_MODS=group_member_logic_role_order_tests` 聚焦跑）：
  - `vice_cannot_kick_owner`：vice(5) kick owner(4) → `{error, _}`（修复前返回 ok，这是反转实锤断言）；
  - `vice_cannot_demote_owner`：vice(5) update_role owner→member → `{error, _}`；
  - `vice_can_kick_admin_and_member`：vice kick admin(3)/member(1) → ok（不回归正常治理）；
  - `owner_can_demote_vice`：owner(4) update_role vice→admin → ok（解开互踢死锁）；
  - `admin_cannot_touch_vice_or_owner`：admin(3) 对 vice(5)/owner(4) 均拒绝；
  - `guest_member_denied`：guest(2)/member(1) 调 kick/update_role 拒绝。
- **风险与回滚**：行为变化集中在"副群主操作群主"与"全员处置副群主"两个此前必然异常的路径，
  无合法用户流依赖旧行为。客户端并行车道正在按同一权威序修禁言矩阵（16 用例），需同车合入。
  回滚 = 还原 `validate_target_role/3` 单函数（role_rank/1 为新增导出，无残留）。

---

## 2. BE-P1-1（P1）禁言零目标校验 + 0 行更新假成功

- **file:line**：
  - `imboy/src/logic/group_member_logic.erl:413-425`（`validate_mute_permission/2` 只查操作者）；
  - `imboy/src/ds/group_member_ds.erl:496-510`（`update_mute/4` WHERE 仅 gid+uid，`{ok, _} -> ok` 不看行数）；
  - 解禁同构：`group_member_logic.erl:321-345`（`unmute/3`）；入口 `group_member_handler.erl:400-431`（mute）/ `:441-469`（unmute）。

- **缺陷**：
  1. 操作者过 `Role >= ?ROLE_ADMIN andalso Role =< ?ROLE_VICE_OWNER` 即放行，**目标是否存在、
     是否群成员、角色高低一概不查**——admin(3) 可禁言 owner(4)/vice(5)，权限矩阵倒挂；
  2. `update_mute` 对不存在/非成员目标 UPDATE 0 行仍返回 `ok`，logic 层随后照常广播
     `group_member_mute`（:300 `mute_notice`）——对任意 uid"禁言"返回 success 的静默假成功。

```erlang
%% group_member_ds.erl:507-509
    case elib_pg:update(Conn, GMTb, Data, <<"group_id = $1 AND user_id = $2">>, [Gid, UserId]) of
        {ok, _} -> ok;            %% ← 0 行也 ok
        {error, Reason} -> {error, Reason}
    end.
```

- **最小补丁文本**：

```erlang
%% group_member_logic.erl：mute/4 与 unmute/3 在 validate_mute_permission 之后追加目标校验
%% （复用 BE-P0-1 的 role_rank/1）：
validate_mute_target(Gid, TargetUid, CurrentUid) ->
    case group_member_ds:get_member_info(Gid, TargetUid, <<"role">>) of
        {ok, TargetInfo} ->
            %% 目标必须是 status=1 在册成员（get_member_info 仅按 gid+uid 查，
            %% status 过滤在 SQL 侧补，见下）且权威序低于操作者
            case role_rank(maps:get(<<"role">>, TargetInfo, 0)) of
                0 -> {error, <<"目标用户不是群成员"/utf8>>};
                TargetRank ->
                    CallerRole = caller_role(Gid, CurrentUid),  %% 取 validate_mute_permission 已查值
                    case TargetRank < role_rank(CallerRole) of
                        true  -> ok;
                        false -> {error, <<"无权禁言同级或更高权限成员"/utf8>>}
                    end
            end;
        {error, not_found} -> {error, <<"目标用户不是群成员"/utf8>>};
        {error, _} -> {error, <<"service_unavailable">>}
    end.

%% group_member_ds.erl:507-509 替换为（0 行显式失败，对齐同文件
%% update_active_role_tx/4 :558-570 的 {ok,1} 合同）：
    case elib_pg:update(Conn, GMTb, Data, <<"group_id = $1 AND user_id = $2">>, [Gid, UserId]) of
        {ok, 1} -> ok;
        {ok, _} -> {error, target_not_group_member};   %% logic 层映射「目标用户不是群成员」
        {error, Reason} -> {error, Reason}
    end.
```

- **与客户端对齐**：Flutter 禁言矩阵 16 用例的权威序为 1<2<3<5<4（角色值序列，
  语义 member<guest<admin<vice<owner），与本档 role_rank/1 语义一致；
  方案实现时以 `group_role.hrl` 数值映射为准，勿按注释旧文（见 BE-P2-1）。
- **回归测试建议**：`group_member_logic_mute_target_tests`：
  - `admin_cannot_mute_owner_vice`；`admin_cannot_mute_admin`（同级拒绝）；
  - `mute_nonmember_returns_error`（不再广播通知）；
  - `mute_success_broadcast_once`（合法路径仍广播一次）；
  - `unmute_nonmember_error`。
- **风险与回滚**：合法禁言路径零变化；新增拒绝均为此前"假成功"路径。
  回滚 = 还原 mute/unmute 两处调用点 + update_mute 匹配子句。

---

## 3. BE-P1-2（P1）群主无守卫自退

- **file:line**：`imboy/src/logic/group_member_logic.erl:128-130`（`leave/3` 自退分支零校验）；
  handler 入口 `group_member_handler.erl:268-288`；对照证据 `imboy/src/msg_journal_c2g_leave.erl:33`。

- **缺陷**：自退分支注释"自己主动退群，无需权限校验"——群主也走这条路。
  群主退群后 `group.owner_uid` 指向非成员，群变幽灵控制（无主群）。
  关键对照：journal 自退通道（`journal_c2g_self_leave_enabled=true` 时）**显式拒绝群主**：

```erlang
%% msg_journal_c2g_leave.erl:27-34（journal 路径已有守卫）
            {ok, #{
                <<"cutover_epoch">> := Epoch,
                <<"owner_uid">> := Owner,
                <<"scope">> := <<"personal">>,
                <<"workspace_id">> := null
            }} when
                Owner =/= Actor               %% ← journal 路径拒绝群主自退
            ->
                leave(Group, Actor, Epoch, Did, Authorization);
```

  但默认 PG 路径（`pg_owned` 或特性未开）落回 `group_member_logic:leave/3` 自退分支，无任何守卫——
  两条通道语义不一致，PG 侧是漏的那条。

- **最小补丁文本**（保守解：拒绝 + 明确错误码；群主已有转让/解散出口）：

```erlang
%% group_member_logic.erl:127-130 替换为：
leave(Uid, Gid, CurrentUid) when CurrentUid =:= Uid ->
    %% P1-2：群主不可自退（对齐 msg_journal_c2g_leave 的 Owner=/=Actor 语义）。
    %% 出口：group/transfer 转让（group_logic:transfer/3，事务化含归档守卫）
    %% 或 group/dissolve 解散（group_logic:dissolve/2）。
    case group_member_ds:get_member_info(Gid, Uid, <<"role">>) of
        {ok, #{<<"role">> := Role}} when Role =:= ?ROLE_OWNER ->
            {error, <<"owner_must_transfer_or_disband"/utf8>>};
        _ ->
            leave_execute(Uid, Gid, CurrentUid)
    end;
```

  handler 侧 `group_member_handler.erl:285-286` 补一个匹配子句，把
  `{error, <<"owner_must_transfer_or_disband">>}` 映射为 409 + 该稳定错误码
  （Flutter 车道据此引导用户走转让/解散 UI）。

- **回归测试建议**：`group_member_logic_owner_leave_tests`：
  - `owner_self_leave_rejected`：owner leave 自身 → `{error, <<"owner_must_transfer_or_disband">>}`，成员行仍在；
  - `member_self_leave_ok`：普通成员自退不受影响；
  - `owner_kick_self_rejected`（member_uids=[owner] 传入他人 uid=owner 亦拦，走同一守卫）。
- **风险与回滚**：此前依赖"群主退群清空自己"的流（若有）会收到新错误码——需与 Flutter 车道
  确认客户端无该入口（brownfield 审查未录此类合法流）。回滚 = 还原 leave/3 头一个子句。

---

## 4. BE-P1-3（P1）group/edit 建群/复活分支零授权

- **file:line**：`imboy/src/logic/group_logic.erl:562-609`（`edit/3`），漏洞主体 `:597-609`；
  `imboy/src/ds/group_ds.erl:744-746`（`exists/1` 按 count(*) 判定）；
  已解散群是**硬删除**：`group_ds.erl:609-610`（`DELETE FROM group WHERE id=$1`）；
  handler 入口 `group_handler.erl:470-495`（edit）→ `:543-548`（process_group_edit，另见 BE-P2-2）。

- **缺陷**：`exists=true` 分支有 owner/vice 授权（:566-570）；`exists=false` 分支直接建群：

```erlang
%% group_logic.erl:597-609
        false ->
            M3 = group_random_code_ds:find_by_gid(Gid, <<"user_id, created_at">>),
            Data4 = Data#{
                owner_uid  => maps:get(<<"user_id">>, M3, Uid),   %% ← 无码行时 owner=调用者
                creator_uid => maps:get(<<"user_id">>, M3, Uid),
                created_at => maps:get(<<"created_at">>, M3, Now),
                id => Gid                                          %% ← 调用者任选 Gid
            },
            case group_ds:insert(Data4) of
                {ok, _} -> ok;
                {error, _} = Err -> Err
            end
```

  三个叠加问题：
  1. **无授权**：不校验调用者与 random_code 行的 `user_id` 关系；无码行时 owner 直接取调用者；
  2. **复活已解散群**：解散是硬删除 → `exists()=false` → 任何人可带任意（含历史）Gid POST
     `group/edit` 重建同 id 群并成为 owner（status 落 DB 默认 1，立即可见于列表）；
  3. **零成员建群**：该分支不插 owner 成员行（正常建群走 `do_create_group` →
     `join_group(Conn, <<"group_create">>, Uid, Gid2, #{role => 4})`，group_ds.erl:373），
     复活群无任何成员行、member_count=1 与事实不符。
  面对面建群主流程（`face2face_create`，group_ds.erl:461-478）在**同一事务里先建群再写码行**，
  即正常流程下 edit 走到 `exists=false` 时码行对应群必已存在——此分支实际是
  只剩攻击面的历史残余路径。

- **最小补丁文本**（收口：码行必须存在、属调用者、未过期；否则按群不存在拒绝）：

```erlang
%% group_logic.erl:597 起替换为：
        false ->
            case group_random_code_ds:find_by_gid(Gid, <<"user_id, created_at">>) of
                M3 when map_size(M3) > 0, maps:get(<<"user_id">>, M3, 0) =:= Uid ->
                    %% 保留既有语义：仅码行属主可完成预建群资料初始化；
                    %% created_at 取码行时间。补 owner 成员行（对齐 do_create_group 合同）：
                    case group_ds:insert(Data#{id => Gid}) of
                        {ok, _} -> ok;
                        {error, _} = Err -> Err
                    end;
                _ ->
                    %% 无码行 / 码行非本人：群不存在（不泄露历史 Gid 是否曾存在，
                    %% 阻断已解散群复活与任意 Gid 抢注两条路径）
                    {error, <<"群组不存在"/utf8>>}
            end
```

  （更彻底的方案是直接删掉 exists=false 分支仅留 `{error, <<"群组不存在"/utf8>>}}`，
  需先确证 face2face 无依赖——按上表取证，face2face_create 同事务建群在先，
  删除分支理论安全；保守解如上。属主执行时可二选一。）

- **回归测试建议**：`group_logic_edit_create_branch_tests`：
  - `edit_nonexistent_gid_rejected`：任意大数 Gid POST edit → `{error, <<"群组不存在">>}`，group 表无新行；
  - `edit_dissolved_gid_rejected`：解散后同 Gid 再 edit → 拒绝（不复活）；
  - `edit_with_foreign_code_row_rejected`：码行 user_id ≠ 调用者 → 拒绝；
  - `edit_with_own_code_row_ok`（如保留分支）：码行属主可初始化。
- **风险与回滚**：正常建群/面对面建群均不经此分支（同事务先建群），生产回归面极小；
  若有未知旧客户端依赖"edit 造群"，会开始收到「群组不存在」。回滚 = 还原该分支。

---

## 5. BE-P1-4（P1）容量校验事务外 + 建群路径零校验

- **file:line**：
  - 入群预检在事务外：`group_member_handler.erl:166-190`（`join_with_capacity` 先
    `get_group_capacity`（`group_member_logic.erl:496-498`，直读 DB member_max/member_count）
    再 `elib_pg:with_tx` 入群）；
  - 事务内无重校验：`group_member_ds.erl:138-191`（`join_group/5` 有授权/workspace/世代逻辑，
    **无 member_max 检查**）；`update_statistics`（:440-458）按 COUNT(*) 回填 member_count，不设上限；
  - 建群路径零校验：`group_logic.erl:176-197`（`add/4`）、`:873-929`（`workspace_add_tx`）、
    `:977+`（`add_with_receipt`）——初始成员数量从不与 member_max 比较
    （`Count > 100` 是"每用户建群数"配额，非成员容量）；
  - 二维码入群同样事务外传参：`group_invite_logic.erl:50-53`（读 Max/Count 后传入 join_group）。

- **缺陷**：并发入群 TOCTOU——两个请求同时读到 Count=999/Max=1000，双双通过预检，
  事务内再无闸门，member_count 落 1001；建群时传入超大初始成员列表则直接越过任何预检。

- **最小补丁文本**（事务内行锁重校验为唯一权威闸；预检保留作 UX 提示）：

```erlang
%% group_member_ds.erl join_group/5（:147 micro_community_access_ds 校验之后、
%% upsert_active 之前）插入：
    ok = ensure_capacity_tx(Conn, Gid),

%% 同模块新增：
%% 事务内容量闸：{group, Gid} 行锁串行化并发入群；真源 = group.member_max
%% （foundation.up.sql:4269，DEFAULT 1000，每群可配）。
%% 注意：不得用 group_agg 的 MAX_MEMBERS=500（group_agg.erl:56，未接线生产）
%% 或 Flutter Group.maxMembers=500（零消费）——会错杀 501..1000 区间。
-spec ensure_capacity_tx(pid(), integer()) -> ok.
ensure_capacity_tx(Conn, Gid) ->
    case elib_pg:query(Conn,
            <<"SELECT member_max, member_count FROM public.\"group\" WHERE id = $1 FOR UPDATE">>,
            [Gid]) of
        {ok, [#{<<"member_max">> := Max, <<"member_count">> := Cnt}]}
          when is_integer(Max), is_integer(Cnt), Cnt < Max ->
            ok;
        {ok, _} ->
            throw({abort_tx, group_full});
        {error, Reason} ->
            throw({abort_tx, {group_capacity_check_failed, Reason}})
    end.

%% 建群路径（group_logic add/4 :176、workspace_add_tx :888、first_accept_with_receipt）
%% 在进入 with_tx 前补：
    case length(MemberUids4) + 1 > 1000 of   %% 上限取建群默认 member_max（foundation.up.sql:4269）
        true  -> {error, <<"初始成员超出群容量上限"/utf8>>};
        false -> 原逻辑
    end
```

- **回归测试建议**：`group_member_ds_capacity_tests`（一次性库）：
  - `concurrent_join_respects_member_max`：并发 N 路 join，断言终态 member_count ≤ member_max；
  - `join_full_group_aborts`：Cnt=Max 时 join → `{error, group_full}` 相关映射，成员行不落库；
  - `create_with_oversized_initial_members_rejected`；
  - `member_max_1000_group_allows_1000`（回归口径：1000 上限群不被 500 常量错杀）。
- **风险与回滚**：FOR UPDATE 行锁在 {group,Gid} 上与 workspace_guard 已有的行锁同键族，
  额外串行化成本限于写路径单群；高并发入群热点群吞吐略降（可接受，正确性优先）。
  回滚 = 移除 ensure_capacity_tx 调用与建群预检。

---

## 6. F-1（P2）cancel_vote 关闭后仍可撤票

- **file:line**：`imboy/src/logic/group_vote_logic.erl:311-324`（`cancel_vote/2`）；
  物理删除 SQL：`imboy/src/repo/group_vote_repo.erl:495-499`（`DELETE FROM group_vote_record WHERE id = $1`）。

- **缺陷**：`cast_vote`/`update_vote` 都有 `Status` 校验（closed=2 / cancelled=3 拒绝），
  `cancel_vote` **完全没有状态校验也没有群成员校验**（同文件 cast_vote :144-152、
  update_vote :253-259 都有 is_member IDOR 防御，cancel 没有）。已关闭/已取消投票的
  记录被物理 DELETE → 关闭后统计结果被改写（审查口径"物理 DELETE 改写已定结果"成立）；
  已退群成员也能回来撤掉自己历史票。

```erlang
%% group_vote_logic.erl:311-324
cancel_vote(VoteId, UserId) ->
    case group_vote_ds:find_record_by_vote_and_user(VoteId, UserId) of
        {error, not_found} ->
            {error, not_voted_yet};
        {ok, Record} ->
            RecordId = maps:get(<<"id">>, Record),
            case normalize_write_result(group_vote_ds:delete_record(RecordId)) of
                {ok, _Count} -> ok;      %% ← 无论投票状态如何，直接物理删
```

- **最小补丁文本**（状态 + 成员双校验，状态读与删除放同一事务）：

```erlang
cancel_vote(VoteId, UserId) ->
    %% 与 cast_vote 同款成员校验（:144-152）
    case group_vote_ds:find_by_vote_id(VoteId) of
        {error, not_found} -> {error, vote_not_found};
        {ok, Vote} ->
            GroupId = maps:get(<<"group_id">>, Vote, 0),
            case group_ds:is_member(UserId, GroupId) of
                false -> {error, not_group_member};
                true ->
                    case maps:get(<<"status">>, Vote) of
                        1 -> do_cancel_vote(VoteId, UserId);   %% 仅 open 投票可撤
                        2 -> {error, vote_is_closed};
                        3 -> {error, vote_is_cancelled};
                        _ -> {error, invalid_vote_status}
                    end
            end
    end.
```

- **回归测试建议**：`group_vote_logic_cancel_tests`：
  - `cancel_on_closed_vote_rejected`：status=2 后 cancel → `{error, vote_is_closed}`，记录仍在，统计不变；
  - `cancel_on_cancelled_vote_rejected`；
  - `cancel_by_nonmember_rejected`；
  - `cancel_on_open_vote_ok`（合法路径保留）。
- **风险与回滚**：若产品语义是"关闭后允许撤票"，应改为逻辑删除+审计而非物理删——
  本方案取保守解（对齐 cast/update 的既有状态机）。回滚 = 还原 cancel_vote/2。

---

## 7. F-2（P2）process_reminders/0 无 ecron 入口，提醒永不派发

- **file:line**：`imboy/src/logic/group_schedule_logic.erl:422-433`（`process_reminders/0`）；
  ecron 作业清单 `imboy/config/sys.local.config:427-455`（其余 runtime config 同构）。

- **缺陷**：`process_reminders/0` 已导出、实现完整（含 T7 归档门控与 after_commit 恢复路径），
  但全仓**零调用方**：ecron `local_jobs` 只有附件清理/支付对账/红包退款/周报等作业，
  无任何 `{group_schedule_logic, process_reminders, []}` 条目；ctl/smoke 也无入口。
  `schedule_reminders/4`（:467+）写入的 `group_schedule_remind` 待发行永远滞留——
  日程提醒功能整体哑火（审查口径"永不派发"成立）。

```erlang
%% config/sys.local.config:427-455 的 local_jobs 现有清单（节选）：
        {local_jobs, [
            {attachment_orphan_cleanup, "0 3 * * *", ...},
            {attachment_pending_cleanup, "17 * * * *", ...},
            {payment_reconcile, "37 * * * *", ...},
            {red_packet_expire_refund, "23 * * * *", ...},
            {ops_weekly_report, "0 9 * * 1", ...}
        ]},                         %% ← 无 group_schedule_remind_dispatch
```

- **最小补丁文本**（在全部 runtime config 的 local_jobs 追加同一作业）：

```erlang
            %% 日程提醒派发：每分钟扫到期待发行；process_reminders 内部自带
            %% workspace_guard:write_tx_or_skip 归档门控与 dispatch_remind 发后标记，
            %% 幂等可重入，多节点 local_jobs 重复触发安全（同本清单既有作业前提）。
            {group_schedule_remind_dispatch, "* * * * *",
                {group_schedule_logic, process_reminders, []}},
```

  涉及文件（与本仓 config 形态一致，逐一补齐）：
  `config/sys.local.config`、`config/sys.dev.config`、`config/sys.cs-ai-accept.config`、
  `config/sys.local.rec2.config`、`config/sys.quality.manual.planc.config`、
  `config/sys.eunit-relay.76153.config`、`config/sys.closeout-local.config`、
  `config/sys.retro-l2.config`、`config/sys.retro-l6.config`（以属主实际部署 config 集为准；
  测试专用 config 可不加）。

- **回归测试建议**：
  - 冒烟（非 EUnit）：建带 remind_before 的日程 → `group_schedule_logic:process_reminders()` 手动触发 →
    断言 `{ok, N>0}` 且 remind 行标记已发、msg_s2c 落库；
  - EUnit `group_schedule_remind_dispatch_tests`（一次性库）：到期行被派发、未到期行滞留、
    归档群提醒被门控跳过（保持待发）。
- **风险与回滚**：派发逻辑本身已存在且带幂等标记，新作业只接电源不换引擎；
  首次上线会清积压（可能突发一波推送，属主可选择灰度时段启用）。
  回滚 = 从 config 移除该作业条目。

---

## 8. BE-P2-1（P2）角色 API 语义冲突：range 1..3 + 恒无副群主 + 陈旧注释

- **file:line**：`group_member_handler.erl:498-499`；陈旧注释
  `group_member_logic.erl:233`（"1-普通成员，2-管理员，3-群主"）、
  `group_member_ds.erl:528`、`:543`（同款）；权威定义 `include/group_role.hrl` 与
  `include/imboy_const.hrl:220-223`。

- **缺陷**：`role` 端点硬编码 `Role < 1 orelse Role > 3`（错误文案"必须在1-3之间"），
  但 hrl 真语义是 1=member、2=guest、3=admin。三重后果：
  1. **副群主(5)永远无法经 API 设置**（feature 缺口，群主端"设副群主"必然失败或被客户端映射到错误值）；
  2. 按旧注释语义发 role=3（想要"群主"）的调用实际写入 admin(3)——语义陷阱；
  3. 注释与 hrl 矛盾，任何按注释开发的人都会踩坑（本次复审即由该矛盾放大排查成本）。

```erlang
%% group_member_handler.erl:498-499
        _ when Role < 1 orelse Role > 3 ->
            elib_response:error(Req0, <<"角色值必须在1-3之间"/utf8>>);
```

- **最小补丁文本**：

```erlang
%% 1) handler 错误文案对齐真语义（range 本身先保持 1..3，行为不变）：
        _ when Role < 1 orelse Role > 3 ->
            elib_response:error(Req0, <<"角色值只能为 1(成员)/2(嘉宾)/3(管理员)"/utf8>>);

%% 2) 修正三处陈旧 doc 注释为：1-普通成员，2-嘉宾，3-管理员，4-群主，5-副群主
%%    （group_member_logic.erl:233、group_member_ds.erl:528、:543）；
%%    并在 update_role/4 logic 层补赋权守卫（配合 BE-P0-1 的 role_rank）：
    case role_rank(Role) >= role_rank(CallerRole) andalso CallerRole =/= ?ROLE_OWNER of
        true  -> {error, <<"不能授予不低于自身权威的角色"/utf8>>};
        false -> 原流程
    end
```

  副群主任命（role=5）属产品级缺口，建议独立小改动（handler range 放开至 5 +
  「仅 owner 可授予 vice」矩阵），不混入本 P2 最小补丁。
- **回归测试建议**：`group_member_role_semantics_tests`：role=3 写入后 DB 值=3(admin)；
  admin(3) 调用者授 role=3 被拒（赋权守卫）；注释断言不可测，靠 code review 收口。
- **风险与回滚**：文案与注释零行为风险；赋权守卫会拦 admin 授 admin——如现存群有该用法
  需产品确认。回滚 = 还原 guard 子句。

---

## 9. BE-P2-2（P2）group/edit 恒返回 success（错误吞掉，越权也 200）

- **file:line**：`imboy/src/api/group_handler.erl:540-548`（`process_group_edit/5`）；
  被吞的错误源：`group_logic.erl:568-570`（非 owner/vice 越权拒绝）等。

- **缺陷**：edit 结果只进日志，HTTP 恒 200 success。**任何**失败形态——越权、DB 错、
  未知字段——客户端都看到"success"。审查口径"对成员编辑请求恒返回 success"成立且更广：
  `build_group_update_data`（:519-532）白名单只有 title/avatar/introduction，
  客户端把成员操作塞进 `group/edit` 时字段被静默丢弃 + 返回 success（Flutter G-06 对齐项）。

```erlang
%% group_handler.erl:543-548
process_group_edit(Req0, Uid, Gid, Gid2, Data) ->
    case group_logic:edit(Uid, Gid2, Data) of
        ok -> ok;
        {error, EditReason} -> ?ERROR_LOG({group_edit_failed, Gid2, EditReason})
    end,
    elib_response:success(Req0, #{<<"gid">> => Gid}, "success.").   %% ← 恒成功
```

- **最小补丁文本**：

```erlang
process_group_edit(Req0, Uid, Gid, Gid2, Data) ->
    case group_logic:edit(Uid, Gid2, Data) of
        ok ->
            elib_response:success(Req0, #{<<"gid">> => Gid}, "success.");
        {error, EditReason} ->
            ?ERROR_LOG({group_edit_failed, Gid2, EditReason}),
            %% binary 文案（logic 层已中文化）透传；其余兜底通用文案
            case EditReason of
                Msg when is_binary(Msg) -> elib_response:error(Req0, Msg);
                _ -> elib_response:error(Req0, <<"操作失败，请稍后重试"/utf8>>)
            end
    end.
```

- **回归测试建议**：`group_handler_edit_error_tests`：
  - `edit_by_member_rejected`：普通成员 edit → 非 200，文案「只有群主或副群主才能修改群信息」；
  - `edit_success_unchanged`：owner/vice 正常改名仍 200（回归）；
  - `edit_unknown_field_ignored_but_auth_enforced`：带 member_uids 的越权请求 → 拒绝而非 success。
- **风险与回滚**：**与 Flutter G-06 强耦合**（见尾部依赖表）：客户端当前可能把 200 当编辑成功，
  后端改严格后旧客户端会出现"编辑失败"提示——属主需与 Flutter 车道约定同车上线顺序。
  回滚 = 还原 process_group_edit。

---

## 10. BE-P2-3（P2）公告域排除副群主，与 hrl 矩阵/其他域不一致

- **file:line**：`imboy/src/logic/group_notice_logic.erl:444-457`（`check_admin_permission/2`）；
  同构过滤 `imboy/src/ds/group_notice_ds.erl:94`；常量缺位 `include/imboy_const.hrl:220-223`
  （只有 1/2/3/4，无 5）；对照 `group_member_ds.erl:480-485`（`check_admin`：Role>=3 含 vice）。

- **缺陷**：公告 publish/update/delete/pin/unpin 全走 `check_admin_permission`，只认
  owner(4)/admin(3)。`group_role.hrl` 权限矩阵明示副群主(5)有公告✓，其他域
  （禁言/踢人/vote close 的 check_admin Role>=3）都含副群主，唯独公告域把副群主拒之门外
  ——功能不一致：副群主无法发/改/删/置顶公告。

```erlang
%% group_notice_logic.erl:444-457
check_admin_permission(CurrentUid, Gid) ->
    case group_member_ds:get_member_info(Gid, CurrentUid, <<"role">>) of
        {ok, MemberInfo} ->
            Role = maps:get(<<"role">>, MemberInfo, null),
            case Role of
                ?GROUP_ROLE_OWNER_INT -> ok;    %% 4
                ?GROUP_ROLE_ADMIN_INT -> ok;    %% 3
                _ -> {error, ?ERR_GROUP_PERMISSION_DENIED}   %% ← 5(副群主) 落这里
            end;
```

- **最小补丁文本**（单一真源：换用 group_role.hrl 宏，顺带覆盖 imboy_const 缺口）：

```erlang
%% group_notice_logic.erl:448-454 替换为：
            case ?IS_ADMIN_ROLE(Role) of        %% group_role.hrl：3..5（admin/owner/vice）
                true -> ok;
                false -> {error, ?ERR_GROUP_PERMISSION_DENIED}
            end;

%% group_notice_ds.erl:94 同步替换：
                    ?IS_ADMIN_ROLE(Role) -> ...
%% （两文件均 -include("group_role.hrl")；若 notice 域已 include imboy_const.hrl，
%%  补 include 即可，注意两个 hrl 的 3/4 定义一致、5 仅 group_role.hrl 有）
```

- **回归测试建议**：`group_notice_vice_permission_tests`：
  - `vice_can_publish_notice` / `vice_can_delete_notice` / `vice_can_pin_notice`；
  - `member_guest_denied`（1/2 仍拒绝）；
  - `owner_admin_unchanged`（回归）。
- **风险与回滚**：纯放权修复，与 hrl 矩阵对齐；如有产品语义"公告仅 owner/admin"
  （未在任何文档见到），应改矩阵而非本补丁。回滚 = 还原两处 role 匹配。

---

## 11. BE-P2-4（P2）update_role 无 status 过滤、0 行假成功（更严版本已存在未用）

- **file:line**：`imboy/src/ds/group_member_ds.erl:548-554`（`update_role/5`）；
  对照同文件 `:558-570` `update_active_role_tx/4`（status=1 过滤 + `{ok,1}` 合同，仅转让路径在用）。

- **缺陷**：`update_role/5` WHERE 仅 gid+uid、`{ok, _} -> ok`：
  validate（logic :551-563）与 update 之间目标退群（行被删）→ 0 行 → 假 ok →
  照常广播 `group_member_role`（:257 role_change_notice）；status≠1 行也能被改角色。
  与 BE-P1-1 同族（静默假成功），但窗口更窄。

```erlang
%% group_member_ds.erl:548-554
update_role(Conn, Gid, UserId, Role, UpdatedAt) ->
    GMTb = group_member_repo:tablename(),
    Data = #{role => Role, updated_at => UpdatedAt},
    case elib_pg:update(Conn, GMTb, Data, <<"group_id = $1 AND user_id = $2">>, [Gid, UserId]) of
        {ok, _} -> ok;                       %% ← 无 status 过滤，0 行也 ok
        {error, Reason} -> {error, Reason}
    end.
```

- **最小补丁文本**（直接改用已有严格版本）：

```erlang
%% group_member_logic.erl:528-530（update_role_internal）替换为：
update_role_internal(Conn, _CurrentUid, Gid, UserId, Role, _Now) ->
    %% P2-4：改用带 status=1 过滤与 {ok,1} 行数合同的 update_active_role_tx
    %% （角色变更必须命中且仅命中 1 行在册成员；0 行 = 目标已退群 → 显式失败并中止广播）
    group_member_ds:update_active_role_tx(Conn, Gid, UserId, Role).

%% group_member_logic.erl update_role/4 的 tx 结果匹配补一条（走 {error,_} 既有分支即可）：
%%   {error, <<"群成员已变更，请刷新后重试"/utf8>>} → handler fmt_reason 透传
```

- **回归测试建议**：`group_member_role_rowcount_tests`：validate 后删除目标行再 update →
  error 且无 role_change_notice 广播；正常路径单行更新 ok。
- **风险与回滚**：`update_active_role_tx` 已在生产转让路径验证，替换风险低；
  失败文案从静默成功变为可见错误。回滚 = 还原 update_role_internal 三行。

---

## 12. BE-P2-5（P3）update_vote 不过期校验

- **file:line**：`imboy/src/logic/group_vote_logic.erl:265-293`（`validate_and_update_vote/5`）；
  对照 cast 路径 `:156-183`（`validate_and_cast_vote` 有 EndAt 检查 :169-180）。

- **缺陷**：改票只查 `Status =:= 1`，不比 `end_at`——投票过了 end_at 但 status 仍 1
  （无定时器关单，见 F-2 同款"无入口"模式在投票域的映射：过期靠读时惰性判定），
  用户可改写已过期投票的选择。

- **最小补丁文本**（复用 cast 的过期判定）：

```erlang
%% validate_and_update_vote 的 `1 ->` 分支头部插入：
            case maps:get(<<"end_at">>, Vote) of
                null -> ok;
                EndAt2 ->
                    case elib_dt:rfc3339_to(EndAt2) > elib_dt:rfc3339_to(elib_dt:now()) of
                        true  -> ok;
                        false -> {error, vote_is_expired}
                    end
            end,
```

- **回归测试建议**：`group_vote_update_expiry_tests`：end_at 已过 → `{error, vote_is_expired}`；
  无 end_at / 未过期 → 改票成功（回归）。
- **风险与回滚**：纯收紧，与 cast 语义对齐。回滚 = 移除该 case。

---

## 13. BE-P2-6（P3）已取消日程仍可确认参与；参与人未校验群成员

- **file:line**：`imboy/src/logic/group_schedule_logic.erl:394-415`（`confirm_participation/3`）；
  参与人落库 `:56-89`（create 只验 creator 是成员）与 `:143`（`insert_participants`）。

- **缺陷**：
  1. confirm 不查日程 status——status=4（已取消）仍可 confirm/decline 成功（状态机漏洞）；
  2. create 的 ParticipantIds 不校验是否群成员，可对任意 uid 撒日程（含提醒行——
     修好 F-2 后这些 uid 会真的收到推送）。

- **最小补丁文本**：

```erlang
%% confirm_participation/3 状态守卫（:397 后插入）：
        _Schedule when is_map(_Schedule) ->
            case maps:get(<<"status">>, _Schedule, 1) of
                4 -> {error, schedule_cancelled};
                _ -> 原逻辑
            end;

%% do_create_schedule 前的成员过滤（create_schedule :73 数量校验旁）：
    MemberUids = group_ds:member_uids(GroupId),
    case ParticipantIds -- MemberUids of
        []      -> ok;
        Strays  -> {error, {non_member_participants, Strays}}
    end
```

- **回归测试建议**：`group_schedule_status_tests`：cancelled 日程 confirm → error；
  create 带非成员 uid → error；全成员 → ok（回归）。
- **风险与回滚**：均为收紧；若有产品语义"日程可邀非成员"，应走邀请链路而非直写。回滚 = 还原两处。

---

## 14. BE-P2-7（P3）任务 assign 目标不校验群成员

- **file:line**：`imboy/src/logic/group_task_logic.erl:194-220`（`assign/3` 只验操作者=creator）；
  `:694-731`（`assign_users/2` 逐条插 assignment，无成员校验）。

- **缺陷**：creator 可把任务派给任意 uid（非群成员也会落 assignment 行并进入通知链路）。
  对照同模块 submit 路径有 `is_member` 防御（:161-172），assign 缺失。

- **最小补丁文本**：

```erlang
%% assign/3 取得 Task 后（:205 find_by_id 成功分支）插入：
                    Gid = maps:get(<<"group_id">>, Task, 0),
                    MemberSet = group_ds:member_uids(Gid),
                    case [U || U <- UserIds, not lists:member(U, MemberSet)] of
                        [] -> 原逻辑（CreatorId 校验 + assign_users）;
                        Strays -> {error, <<"存在非群成员，无法分配"/utf8>>, ?ERR_BAD_REQUEST}
                    end;
```

- **回归测试建议**：`group_task_assign_member_tests`：assign 含非成员 uid → error 且零行插入
  （全量前置校验，不部分成功）；全成员 → ok（回归）。
- **风险与回滚**：纯收紧；旧数据无迁移需求。回滚 = 移除前置过滤。

---

## 15. BE-P2-8（P3）close_vote UPDATE 无 status=1 前置条件

- **file:line**：`imboy/src/repo/group_vote_repo.erl:222-232`（`update_vote_status_tx/3`，
  `WHERE vote_id = $1` 无状态条件）；logic 侧 `group_vote_logic.erl:440-471`（`close_vote` 状态判读在事务外）。

- **缺陷**：cast（判 status=1 后 insert）与 close（判 status=1 后 UPDATE）互相不串行：
  并发时投出的票可落在关闭之后、或对已 cancel(3) 的投票再 close 成功把状态改写回 2。
  唯一约束 `group_vote_record_vote_id_user_id_key`（foundation.up.sql:6145）挡住了重复投票，
  但挡不住时序错乱的状态写。

```erlang
%% group_vote_repo.erl:226-229
    Tb = tablename(),
    Where = <<"vote_id = $1">>,                      %% ← 无 status 前置
    Data = #{status => Status, updated_at => elib_dt:now()},
    elib_pg:update(Conn, Tb, Data, Where, [VoteId]);
```

- **最小补丁文本**：

```erlang
%% close 专用（Status=2 时加 status=1 前置；取消治理路径按需同样处理）：
    Where = <<"vote_id = $1 AND status = 1">>,
    ... elib_pg:update(Conn, Tb, Data, Where, [VoteId])
%% 返回 {ok, 0} 时由调用方（close_vote）映射 {error, vote_already_closed}
%% （逻辑层在 tx 外已读过 status，0 行即并发态变更，直接回已关闭即可）
```

- **回归测试建议**：`group_vote_close_race_tests`（一次性库 + 并发进程）：并发 cast×close 后
  终态断言——status=2 时新 cast 拒绝、close 幂等返回 vote_already_closed、无状态回写 3→2。
- **风险与回滚**：0 行返回路径需 close_vote 补映射（新增分支），其余零影响。回滚 = 还原 Where。

---

## 16. 与 Flutter 侧修复的依赖关系表

| Flutter 侧项 | 依赖后端项 | 说明 |
|---|---|---|
| 禁言矩阵 16 用例（权威序 1<2<3<5<4） | **BE-P0-1 + BE-P1-1**（+ BE-P2-1 语义澄清） | 客户端权威序与 role_rank/1 同语义；后端不动，客户端矩阵无权威真源 |
| G-06（成员编辑走 group/edit 恒成功） | **BE-P2-2** | 后端改严格错误后，客户端必须停止把 200 当编辑成功；建议后端先合、客户端同车跟进；需属主确认上线顺序 |
| G-07（requestId 受理合同） | 无新增依赖 | `group/add` 受理合同（add_with_receipt）本审查未发现缺陷，维持现状 |
| 群主退群引导（转让/解散 UI） | **BE-P1-2** | 依赖新稳定错误码 `owner_must_transfer_or_disband`（409）；`group/transfer`（group_handler.erl:755）与 `group/dissolve` 已存在可直连 |
| 副群主功能面（任命/公告/管理） | **BE-P0-1 + BE-P2-1（任命缺口）+ BE-P2-3（公告）** | 任命 role=5 的 API 放开是独立小改动，客户端在等这个口子 |
| 日程提醒到达 | **F-2** | 客户端提醒 UI 依赖 S2C 推送；后端接电前该功能全端哑火 |
| 投票关闭/撤票 UI 状态机 | **F-1 + BE-P2-5 + BE-P2-8** | 客户端 status=2/3 分支此前可能被服务端假成功打穿 |

**执行顺序建议**（供属主排期参考）：BE-P0-1（一切角色序的地基，含 role_rank 助手）
→ BE-P1-1 / BE-P2-4（复用 role_rank 与 {ok,1} 合同）→ BE-P1-2 → BE-P1-3 → BE-P1-4 →
F-1 / BE-P2-5 / BE-P2-8（投票域一次收口）→ F-2 → BE-P2-2（需与 G-06 对齐排期）→
BE-P2-3 → BE-P2-1 / BE-P2-6 / BE-P2-7。

---

*本档由 Wave 3 后端取证车道生成（2026-12-08），全部 file:line 在 imboy@1cd5594ac 检出面上逐一核实；
补丁文本为最小改动示意，属主/后端属主 lane 执行时以当次 HEAD 重新核对行号。*
