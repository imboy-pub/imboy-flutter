import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:imboy/service/account_preferences.dart';
import 'package:imboy/service/browser_attachment_durability.dart'
    show durableBrowserAccountDatabase;
import 'package:imboy/service/creation_receipt/creation_intent_store.dart';
import 'package:imboy/service/sqlite.dart';
import 'package:imboy/store/repository/group_journal_tenure.dart';
import 'package:sqflite_sqlcipher/sqflite.dart' show Transaction;
import 'package:imboy/component/helper/func.dart';
import 'package:imboy/component/http/http_response.dart';
import 'package:imboy/service/event_bus.dart';
import 'package:imboy/service/group_session_service.dart';
import 'package:imboy/service/events/common_events.dart';
import 'package:imboy/store/model/conversation_model.dart';
import 'package:imboy/store/model/group_member_model.dart';
import 'package:imboy/store/model/group_model.dart';
import 'package:imboy/store/model/people_model.dart';
import 'package:imboy/store/api/group_member_api.dart';
import 'package:imboy/store/api/group_api.dart';
import 'package:imboy/store/repository/conversation_repo_sqlite.dart';
import 'package:imboy/store/repository/group_member_repo_sqlite.dart';
import 'package:imboy/store/repository/group_repo_sqlite.dart';
import 'package:imboy/store/repository/message_repo_sqlite.dart';
import 'package:imboy/store/repository/user_repo_local.dart';

/// 群组详情服务类
class GroupDetailService {
  /// 获取群组详情
  Future<GroupModel?> detail({required String gid, bool sync = false}) async {
    return _detail(gid, sync, AccountPreferences.capture());
  }

  Future<GroupModel?> _detail(
    String gid,
    bool sync,
    AccountPreferences owner,
  ) async {
    if (!owner.isCurrent) return null;
    GroupModel? g;
    DateTime s = DateTime.now();
    if (sync == false) {
      g = await GroupRepo().findById(gid);
      if (g != null) return owner.isCurrent ? g : null;
    }

    Map<String, dynamic>? payload = await GroupApi().detail(gid: gid);
    if (payload.isEmpty || !owner.isCurrent) {
      return null;
    }
    g = await GroupRepo().saveDetail(
      gid,
      payload,
      scope: owner.owner.storageDigest,
      checkSession: () {
        if (!owner.isCurrent) throw StateError('Group detail session changed');
      },
    );
    if (g != null && payload.containsKey('member_count')) {
      g.memberCount =
          IMBoyHttpResponse.payloadInt(payload, 'member_count') ?? 0;
    }
    DateTime e = DateTime.now();
    iPrint("detail time diff: ${e.difference(s)} gid=$gid");
    return g;
  }

  /// 获取用户在群组中的角色
  Future<int> role({required String gid, required String userId}) async {
    GroupMemberRepo repo = GroupMemberRepo();
    GroupMemberModel? m = await repo.findByUserId(gid, userId);
    if (m == null) {
      return 0;
    }
    // role; // 角色: 1 成员  2 嘉宾  3  管理员 4 群主
    return m.role;
  }

  /// 获取我的群组成员信息
  Future<GroupMemberModel?> getMyGroupMemberInfo(String gid) async {
    GroupMemberRepo repo = GroupMemberRepo();
    String currentUid = UserRepoLocal.to.currentUid;
    return await repo.findByUserId(gid, currentUid);
  }

  /// 更新我的群组别名
  Future<bool> updateMyGroupAlias(String gid, String alias) {
    final owner = AccountPreferences.capture();
    return withCreationIntentLock(
      'group-alias:${owner.owner.storageDigest}:$gid',
      () => _updateMyGroupAlias(gid, alias, owner),
    );
  }

  static const _aliasRequestTable = 'local_group_journal_alias_request';

  Future<bool> _updateMyGroupAlias(
    String gid,
    String alias,
    AccountPreferences owner,
  ) async {
    final uid = owner.owner.uid;
    if (uid.isEmpty || !owner.isCurrent) return false;
    final api = GroupMemberApi();
    final repo = GroupMemberRepo();
    final key = [owner.owner.storageDigest, gid];
    const where = 'owner = ? AND group_id = ?';

    void requireCurrent() {
      if (!owner.isCurrent) throw StateError('Group alias session changed');
    }

    Future<Map<String, Object?>?>
    prepareRequest() => SqliteService.to.transaction((txn) async {
      requireCurrent();
      await txn.execute(
        'CREATE TABLE IF NOT EXISTS $_aliasRequestTable (owner TEXT NOT NULL, '
        'group_id TEXT NOT NULL, alias TEXT NOT NULL, epoch TEXT NOT NULL, '
        'version TEXT NOT NULL, request_id TEXT NOT NULL, PRIMARY KEY (owner, group_id))',
      );
      final pending = (await txn.query(
        _aliasRequestTable,
        where: where,
        whereArgs: key,
      )).firstOrNull;
      if (pending != null) return pending;
      final tenure = await GroupJournalTenureStore.read(txn, uid, gid);
      if (tenure == null) return null;
      final row = <String, Object?>{
        'owner': key.first,
        'group_id': gid,
        'alias': alias,
        'epoch': tenure.epoch.toString(),
        'version': tenure.version.toString(),
        'request_id': generateCreationRequestId(),
      };
      requireCurrent();
      await txn.insert(_aliasRequestTable, row);
      return row;
    });
    var request = await prepareRequest();
    requireCurrent();
    if (request == null) {
      final response = await api.journalAliasContext(gid);
      if (!owner.isCurrent || !response.ok || response.payload is! Map) {
        return false;
      }
      final context = response.payload as Map;
      if (context['gid'] != gid) return false;
      if (context['journal_owned'] == false) {
        final saved = await api.changeAlias(gid, alias);
        if (!owner.isCurrent) return false;
        if (saved) await repo.update(gid, uid, {GroupMemberRepo.alias: alias});
        return saved;
      }
      if (context['journal_owned'] != true) return false;
      final tenure = GroupJournalTenureStore.parse(
        context['journal_member_epoch'],
        context['journal_member_version'],
      );
      final current = await SqliteService.to.transaction((txn) async {
        requireCurrent();
        return GroupJournalTenureStore.record(txn, uid, gid, tenure);
      });
      if (!current || !owner.isCurrent) return false;
      request = await prepareRequest();
      requireCurrent();
      if (request == null) return false;
    }
    if (request['alias'] != alias) return false;
    final requestId = request['request_id'];
    final tenure = GroupJournalTenureStore.parse(
      request['epoch'],
      request['version'],
    );
    await _flushAliasStorage(owner);
    requireCurrent();
    final response = await api.changeJournalAlias({
      'gid': gid,
      'alias': alias,
      'request_id': requestId,
      'journal_member_epoch': request['epoch'],
      'journal_member_version': request['version'],
    });
    if (!owner.isCurrent || !response.ok) return false;
    final receipt = response.payload;
    if (receipt is! Map ||
        receipt['gid'] != gid ||
        receipt['journal_event_id'] is! String ||
        !RegExp(r'^group-alias:[0-9A-F]{64}$')
            .hasMatch(receipt['journal_event_id'] as String)) {
      return false;
    }
    final revision = GroupJournalTenureStore.parse(
      request['epoch'],
      receipt['journal_control_seq'],
    ).version;
    await SqliteService.to.transaction((txn) async {
      requireCurrent();
      await repo.applyJournalAlias(
        txn,
        owner: uid,
        group: gid,
        member: uid,
        recipientTenure: tenure,
        subjectTenure: tenure,
        revision: revision,
        alias: alias,
        description: '',
      );
      requireCurrent();
      await txn.delete(
        _aliasRequestTable,
        where: '$where AND request_id = ?',
        whereArgs: [...key, requestId],
      );
    });
    await _flushAliasStorage(owner);
    return owner.isCurrent;
  }

  Future<void> _flushAliasStorage(AccountPreferences owner) async {
    if (!kIsWeb) return;
    final db = await SqliteService.to.db;
    if (db == null || !owner.isCurrent) {
      throw StateError('Group alias storage unavailable');
    }
    await durableBrowserAccountDatabase(
      db,
      databaseName: SqliteService.databaseNameForUid(owner.owner.uid),
    );
  }

  /// 列出群组成员
  Future<List<PeopleModel>> listGroupMember({
    required String gid,
    required int limit,
    bool sync = false,
  }) async {
    GroupMemberRepo repo = GroupMemberRepo();
    final owner = AccountPreferences.capture();
    List<PeopleModel> list2 = [];
    if (sync == false) {
      List<GroupMemberModel> list = await repo.page(
        limit: limit,
        where: "${GroupMemberRepo.groupId} = ?",
        whereArgs: [gid],
      );
      if (list.isNotEmpty) {
        for (GroupMemberModel obj in list) {
          // iPrint removed: was logging full GroupMemberModel JSON with PII
          list2.add(
            PeopleModel(
              id: obj.userId,
              nickname: obj.alias.isEmpty ? obj.nickname : obj.alias,
              account: obj.account,
              avatar: obj.avatar,
              sign: obj.sign,
            ),
          );
        }
        return list2;
      }
    }

    Map<String, dynamic>? payload = await GroupMemberApi().page(
      gid: gid,
      size: limit,
    );
    iPrint("GroupMemberApi/page count=${payload?['list']?.length}");
    if (payload != null && payload['list'] != null) {
      final saved = await repo.savePage(
        owner,
        gid,
        IMBoyHttpResponse.payloadList(payload),
      );
      for (final obj2 in saved) {
        list2.add(
          PeopleModel(
            id: obj2.userId,
            nickname: obj2.alias.isEmpty ? obj2.nickname : obj2.alias,
            account: obj2.account,
            avatar: obj2.avatar,
            sign: obj2.sign,
          ),
        );
      }
    }
    return list2;
  }

  /// 解散群
  Future<bool> dissolve(String gid) async {
    Map<String, dynamic>? p = await GroupApi().dissolve(gid: gid);
    if (p != null) {
      return cleanData(gid);
    }
    return false;
  }

  /// 清理数据（解散群组/退出群聊）
  ///
  /// 该方法清理与群组相关的所有数据：
  /// 1. 使用事务删除会话及其消息（自动清理重试队列）
  /// 2. 删除群组成员记录
  /// 3. 删除群组记录
  Future<bool> cleanData(
    String gid, {
    bool Function()? isCurrent,
    Future<void> Function(Transaction)? checkTenure,
  }) async {
    final user = UserRepoLocal.to;
    final account = user.currentUid;
    final generation = user.sessionGeneration;
    bool current() =>
        user.currentUid == account &&
        user.isCurrentSession(generation) &&
        (isCurrent?.call() ?? true);
    void requireCurrent() {
      if (!current()) throw StateError('group cleanup session changed');
    }

    final convRepo = ConversationRepo();
    final model = await convRepo.findByPeerId('C2G', gid);
    final uk3 = 'C2G_${account}_$gid';
    Future<void> deleteGroupRows(Transaction txn) async {
      requireCurrent();
      await checkTenure?.call(txn);
      requireCurrent();
      await txn.delete(
        GroupMemberRepo.tableName,
        where: '${GroupMemberRepo.groupId} = ?',
        whereArgs: [gid],
      );
      await txn.delete('group_notice', where: 'group_id = ?', whereArgs: [gid]);
      await txn.delete(
        GroupRepo.tableName,
        where: '${GroupRepo.groupId} = ?',
        whereArgs: [gid],
      );
      requireCurrent();
    }

    requireCurrent();
    if (model != null) {
      await convRepo.deleteConversation(model, beforeCommit: deleteGroupRows);
    } else {
      await MessageRepo.runInFtsTransaction((txn) async {
        final messages = MessageRepo(
          tableName: MessageRepo.getTableName('C2G'),
        );
        await messages.deleteByConversationId(uk3, txn: txn);
        await deleteGroupRows(txn);
      });
    }

    requireCurrent();
    await GroupSessionService.to.forgetGroup(
      gid,
      isCurrent: isCurrent == null ? null : current,
    );
    requireCurrent();
    AppEventBus.fire(
      GroupMemberUpdateEvent(
        groupId: gid,
        userId: account,
        changeType: 'dissolve',
      ),
    );
    AppEventBus.fire(
      ChatExtendEvent(type: 'refresh_conversations', payload: {'uk3': uk3}),
    );
    return true;
  }

  /// 退出群聊
  Future<bool> leave(String gid) async {
    Map<String, dynamic>? p = await GroupMemberApi().leave(
      gid: gid,
      memberUserIds: [UserRepoLocal.to.currentUid],
    );
    if (p != null) {
      return cleanData(gid);
    }
    return false;
  }

  /// 查找群组
  Future<GroupModel?> find(String gid) async {
    GroupModel? group = await GroupRepo().findById(gid);
    return group;
  }

  /// 编辑群组信息
  Future<GroupModel?> groupEdit(String gid, Map<String, dynamic> data) async {
    final owner = AccountPreferences.capture();
    if (!owner.isCurrent) return null;
    final response = await GroupApi().groupEditResponse(gid: gid, data: data);
    if (!response.ok || !owner.isCurrent) return null;
    final snapshot = IMBoyHttpResponse.payloadAsMap(response.payload);
    if (snapshot['gid']?.toString() == gid &&
        snapshot['group_edit_revision'] != null &&
        await GroupRepo().findById(gid) != null) {
      if (!owner.isCurrent) return null;
      return GroupRepo().saveDetail(
        gid,
        snapshot,
        scope: owner.owner.storageDigest,
        checkSession: () {
          if (!owner.isCurrent) throw StateError('Group edit session changed');
        },
      );
    }
    return _detail(gid, true, owner);
  }

  /// 更新群组信息
  Future<GroupModel?> updateGroup({
    required String groupId,
    String? title,
    String? avatar,
    String? notice,
  }) async {
    Map<String, dynamic> data = {};
    if (title != null) {
      data['title'] = title;
    }
    if (avatar != null) {
      data['avatar'] = avatar;
    }
    if (notice != null) {
      data['introduction'] = notice;
    }
    return await groupEdit(groupId, data);
  }

  /// 清空会话聊天记录
  ///
  /// 使用 ConversationRepo.clearMessages() 方法，该方法：
  /// - 在事务中完成所有操作，保证原子性
  /// - 自动清理重试队列
  /// - 删除消息并更新会话表
  /// - 返回更新后的会话模型
  Future<int> cleanMessageByPeerId(String type, String peerId) async {
    final repo = ConversationRepo();
    ConversationModel? model = await repo.findByPeerId(type, peerId);
    if (model == null) {
      return 0;
    }

    // 使用事务清空消息并更新会话，返回更新后的会话模型
    final updatedModel = await repo.clearMessages(model);
    if (updatedModel == null) {
      return model.id;
    }

    // 触发 UI 更新事件，传递更新后的完整会话对象
    AppEventBus.fire(
      ChatExtendEvent(
        type: 'clean_msg',
        payload: {'uk3': updatedModel.uk3, 'conversation': updatedModel},
      ),
    );

    return model.id;
  }
}
