import 'package:imboy/modules/group_collab/domain/value/group_id.dart';
import 'package:imboy/modules/group_collab/domain/value/group_role.dart';

/// 群组充血实体 / Group rich entity（T2.4）。
///
/// 角色 / 转让·解散不变量内聚于实体，语义对齐 `group_role.hrl`
/// 权限矩阵（1=member 2=guest 3=admin 5=副群主 4=群主，转让·解散仅群主）。
/// 聚合只权威 owner 身份与成员计数；细粒度成员角色由成员表
/// 提供（同后端 group_agg:role_of 的局限）。
///
/// ⚠️ 容量口径（guardrails §2：预算参数≠实测）：[maxMembers]=500 源自
/// `group_agg` 宏，但 group_agg **未接线生产路径**；生产容量真源是 DB
/// `member_max`（DEFAULT 1000，每群可配，foundation.up.sql:4269）。
/// 本常量当前全仓零消费——**禁止**用 500 做任何本地准入/截断闸
/// （会错杀 501..1000 区间）。
///
/// 不可变：判定方法为纯查询，不修改状态。纯 Dart——禁止 import
/// flutter/* 与 repository/*。
class Group {
  const Group({
    required this.id,
    required this.ownerId,
    this.memberCount = 0,
    this.dissolved = false,
  });

  /// 从（可能脏的）持久化计数构造，负值规整为 0，守 memberCount>=0。
  factory Group.fromCounts({
    required GroupId id,
    required String ownerId,
    required int memberCount,
    bool dissolved = false,
  }) => Group(
    id: id,
    ownerId: ownerId,
    memberCount: memberCount > 0 ? memberCount : 0,
    dissolved: dissolved,
  );

  /// 成员数上限（对齐后端 group_agg ?MAX_MEMBERS）。
  static const int maxMembers = 500;

  final GroupId id;

  /// 群主 uid（TSID 字符串）。
  final String ownerId;

  /// 成员数，不变量 0 <= memberCount <= maxMembers。
  final int memberCount;

  /// 是否已解散（终态）。
  ///
  /// F-10 映射说明：后端解散语义=**硬删除**群行（group_ds，见
  /// backend-fix-plan.md BE-P1-3），WS/API 无 status→dissolved 的现网
  /// 映射——本 flag 当前无线上来源（恒 false 起始），定位是**防御终态
  /// 守卫**：本地残留行（服务端已删、本地未及清理）被任何不变量判定
  /// （canAddMember/canTransferBy/canDissolveBy）拒绝放行。若未来后端
  /// 引入软解散状态位，须在此同步接线映射，而非另行旁路判断。
  final bool dissolved;

  /// 是否满员。
  bool get isFull => memberCount >= maxMembers;

  /// 是否可新增成员（未解散且未满员）—— 镜像后端 add_member 不变量。
  bool get canAddMember => !dissolved && !isFull;

  /// 某 uid 在本群的角色：群主→owner VO，其余→member VO
  /// （对齐后端 group_agg:role_of；精确角色需成员表查询）。
  ///
  /// 🚨 **不可用于权限判定**（F-6）：本方法只区分 owner/非 owner——
  /// 副群主(5)、admin(3)、guest(2) 全部折叠为 member。编辑/禁言/踢人/
  /// 公告等任何需要细粒度角色的权限门，一律走成员表查询
  /// （如 `GroupDetailService.role()`），用本方法判定必错。
  /// 例外仅限本实体内 canTransferBy/canDissolveBy：它们的语义就是
  /// "仅群主"，owner/非 owner 的粗判定在该语义下是精确的。
  GroupRole roleOf(String uid) => uid == ownerId
      ? const GroupRole(GroupRole.owner)
      : const GroupRole(GroupRole.member);

  /// actor 是否可转让群主（未解散且 actor 为群主）—— 镜像 transfer_owner。
  bool canTransferBy(String actorUid) =>
      !dissolved && roleOf(actorUid).canTransfer;

  /// actor 是否可解散群（未解散且 actor 为群主）—— 镜像 dissolve。
  bool canDissolveBy(String actorUid) =>
      !dissolved && roleOf(actorUid).canDissolve;
}
