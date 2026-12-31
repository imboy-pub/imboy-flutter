import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:imboy/store/model/group_member_model.dart';
import 'package:imboy/store/api/group_member_api.dart';
import 'package:imboy/store/repository/group_member_repo_sqlite.dart';
import 'package:imboy/service/group_peer_leave.dart';
import 'package:imboy/service/account_preferences.dart';
import 'package:imboy/store/repository/user_repo_local.dart';
import 'package:imboy/service/event_bus.dart';
import 'package:imboy/service/events/common_events.dart';

part 'remove_member_provider.g.dart';

/// 移除群成员状态
class RemoveMemberState {
  final List<GroupMemberModel> groupMemberList;
  final List<GroupMemberModel> selects;
  final String selectsTips;
  final bool isLoading;

  const RemoveMemberState({
    this.groupMemberList = const [],
    this.selects = const [],
    this.selectsTips = '',
    this.isLoading = false,
  });

  RemoveMemberState copyWith({
    List<GroupMemberModel>? groupMemberList,
    List<GroupMemberModel>? selects,
    String? selectsTips,
    bool? isLoading,
  }) {
    return RemoveMemberState(
      groupMemberList: groupMemberList ?? this.groupMemberList,
      selects: selects ?? this.selects,
      selectsTips: selectsTips ?? this.selectsTips,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

/// 移除群成员 Notifier
@Riverpod(keepAlive: false)
class RemoveMemberNotifier extends _$RemoveMemberNotifier {
  @override
  RemoveMemberState build() {
    return const RemoveMemberState();
  }

  /// 设置加载状态
  void setLoading(bool value) {
    state = state.copyWith(isLoading: value);
  }

  /// 设置群成员列表
  void setGroupMemberList(List<GroupMemberModel> list, String currentUid) {
    // 过滤掉当前用户和群主
    final filteredList = list.where((obj) {
      if (obj.userId.toString() == currentUid) {
        return false;
      }
      // 是否加入的群： 1 是 0 否 （0 是群创建者或者拥有者; 1 是 成员 嘉宾 管理员等）
      if (obj.isJoin == 0) {
        return false;
      }
      return true;
    }).toList();

    state = state.copyWith(groupMemberList: filteredList);
  }

  /// 切换选中状态
  void toggleSelection(GroupMemberModel model) {
    final isSelected = _isSelected(model);

    final newSelects = List<GroupMemberModel>.from(state.selects);
    if (isSelected) {
      newSelects.removeWhere((s) => s.userId == model.userId);
    } else {
      newSelects.add(model);
    }

    final newSelectsTips = newSelects.isNotEmpty
        ? '(${newSelects.length})'
        : '';

    state = state.copyWith(selects: newSelects, selectsTips: newSelectsTips);
  }

  /// 检查是否选中
  bool _isSelected(GroupMemberModel model) {
    return state.selects.any((s) => s.userId == model.userId);
  }

  /// 检查是否选中
  bool isSelected(GroupMemberModel model) {
    return _isSelected(model);
  }

  /// 重置数据
  void resetData() {
    state = state.copyWith(selects: [], selectsTips: '');
  }

  /// 移除成员
  Future<bool> removeMembers(String groupId) async {
    if (state.selects.isEmpty) {
      return false;
    }

    final memberUserIds = state.selects
        .map((item) => item.userId.toString())
        .toList();

    final service = RemoveMemberService();
    final account = AccountPreferences.capture(isActive: () => ref.mounted);
    final result = await service.leaveGroup(
      groupId,
      memberUserIds,
      onStale: () async {
        if (!account.isCurrent) return;
        resetData();
        final members = await service.listGroupMembers(groupId);
        if (account.isCurrent) setGroupMemberList(members, service.currentUid);
      },
    );
    if (!account.isCurrent) return false;

    if (result) {
      resetData();
    }

    return result;
  }

  /// 加载群成员列表
  Future<void> loadGroupMembers(String groupId) async {
    final service = RemoveMemberService();
    final members = await service.listGroupMembers(groupId);
    setGroupMemberList(members, service.currentUid);
  }
}

/// 移除群成员服务
class RemoveMemberService {
  RemoveMemberService({this.api});
  final GroupMemberApi? api;
  String get currentUid => UserRepoLocal.to.currentUid;

  Future<bool> leaveGroup(
    String groupId,
    List<String> memberUserIds, {
    Future<void> Function()? onStale,
  }) async {
    final account = AccountPreferences.capture();
    final targets = memberUserIds.toSet().toList(growable: false);
    if (targets.isEmpty || targets.contains(account.owner.uid)) return false;
    final outcome = await GroupPeerLeave.removeConfirmed(
      gid: groupId,
      members: targets,
      isCurrent: () => account.isCurrent,
      confirm: () async =>
          await (api ?? GroupMemberApi()).leave(
            gid: groupId,
            memberUserIds: targets,
          ) !=
          null,
    );
    if (outcome == null || !account.isCurrent) return false;
    for (final userId in outcome.removed) {
      AppEventBus.fire(
        GroupMemberUpdateEvent(
          groupId: groupId,
          userId: userId,
          changeType: 'kick',
        ),
      );
    }
    if (outcome.stale) await onStale?.call();
    return !outcome.stale;
  }

  Future<List<GroupMemberModel>> listGroupMembers(String groupId) async {
    final repo = GroupMemberRepo();
    return await repo.page(
      limit: 2000,
      where: "${GroupMemberRepo.groupId} = ?",
      whereArgs: [groupId],
    );
  }
}
