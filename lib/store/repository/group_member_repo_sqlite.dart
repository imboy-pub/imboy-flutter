import 'package:imboy/component/helper/func.dart';
import 'package:imboy/service/account_preferences.dart';
import 'package:imboy/service/group_peer_leave.dart';
import 'package:imboy/service/sqlite.dart';
import 'package:imboy/store/model/group_member_columns.dart';
import 'package:imboy/store/model/group_member_model.dart';
import 'package:imboy/store/model/model_parse_utils.dart';
import 'package:imboy/store/repository/group_journal_tenure.dart';
import 'package:sqflite_sqlcipher/sqflite.dart';

class GroupMemberRepo {
  static String tableName = 'group_member';

  static String id = 'id'; //
  static String groupId = 'group_id'; // 群组ID
  static String userId = 'user_id'; // 群组成员用户ID
  static String nickname = 'nickname'; // 群组成员用户信息
  static String avatar = 'avatar'; // 群组成员用户信息
  static String sign = 'sign'; // 群组成员用户信息
  static String account = 'account'; // 群组成员用户信息
  static String inviteCode = 'invite_code'; // 入群邀请码
  static String alias = 'alias'; // 群内别名
  static String description = 'description'; // 群内描述
  static String role = 'role'; // 角色: 1 成员  2 嘉宾  3  管理员 4 群主
  static String isJoin =
      'is_join'; // 是否加入的群： 1 是 0 否 （0 是群创建者或者拥有者 1 是 成员 嘉宾 管理员等）
  static String joinMode = 'join_mode'; // 进群方式 :  invite_[uid]_[nickname] <a>leeyi</a>邀请进群  scan_qr_code 扫描二维码加入 face2face_join 面对面建群
  static String status = 'status'; //
  static String updatedAt = 'updated_at'; //
  static String createdAt = 'created_at'; //
  static String muteUntil = GroupMemberColumns.muteUntil; // 禁言解除 ms，null 表示未禁言

  // 公共列名列表
  static final List<String> defaultColumns = [
    'CAST(id AS TEXT) AS id',
    'CAST(group_id AS TEXT) AS group_id',
    'CAST(user_id AS TEXT) AS user_id',
    GroupMemberRepo.nickname,
    GroupMemberRepo.avatar,
    GroupMemberRepo.sign,
    GroupMemberRepo.account,
    GroupMemberRepo.inviteCode,
    GroupMemberRepo.alias,
    GroupMemberRepo.description,
    GroupMemberRepo.role,
    GroupMemberRepo.isJoin,
    GroupMemberRepo.joinMode,
    GroupMemberRepo.status,
    GroupMemberRepo.updatedAt,
    GroupMemberRepo.createdAt,
    GroupMemberRepo.muteUntil,
  ];

  /// 构建 insert map —— 抽成纯静态方法便于单元测试，不依赖 db 单例。
  /// 注意 `mute_until` 必须被显式声明（即使为 null），否则 SQLite insert
  /// 会走 DDL 的 DEFAULT NULL，虽然结果相同但写入意图会被丢失；更重要的是
  /// 契约测试需要断言字段存在。
  static Map<String, dynamic> toInsertMap(GroupMemberModel obj) {
    return {
      GroupMemberRepo.id: obj.id,
      GroupMemberRepo.groupId: obj.groupId,
      GroupMemberRepo.userId: obj.userId,
      GroupMemberRepo.nickname: obj.nickname,
      GroupMemberRepo.avatar: obj.avatar,
      GroupMemberRepo.sign: obj.sign,
      GroupMemberRepo.account: obj.account,
      GroupMemberRepo.inviteCode: obj.inviteCode,
      GroupMemberRepo.alias: obj.alias,
      GroupMemberRepo.description: obj.description,
      GroupMemberRepo.role: obj.role,
      GroupMemberRepo.isJoin: obj.isJoin,
      GroupMemberRepo.joinMode: obj.joinMode,
      GroupMemberRepo.status: obj.status,
      GroupMemberRepo.updatedAt: obj.updatedAt,
      GroupMemberRepo.createdAt: obj.createdAt,
      GroupMemberRepo.muteUntil: obj.muteUntilMs,
    };
  }

  final SqliteService _db = SqliteService.to;

  Future<List<GroupMemberModel>> page({
    int limit = 1000,
    int offset = 0,
    String where = "",
    List<Object?>? whereArgs,
    String? orderBy,
  }) async {
    List<Map<String, dynamic>> maps = await _db.query(
      GroupMemberRepo.tableName,
      columns: defaultColumns,
      where: where,
      whereArgs: whereArgs,
      orderBy: orderBy,
      limit: limit,
      offset: offset,
    );
    if (maps.isEmpty) {
      return [];
    }

    List<GroupMemberModel> items = [];
    for (int i = 0; i < maps.length; i++) {
      items.add(GroupMemberModel.fromJson(maps[i]));
    }
    return items;
  }

  // 插入一条数据
  Future<GroupMemberModel> insert(
    GroupMemberModel obj, {
    Transaction? txn,
  }) async {
    final Map<String, dynamic> insert = toInsertMap(obj);
    if (txn != null) {
      await txn.insert(GroupMemberRepo.tableName, insert);
    } else {
      await _db.insert(GroupMemberRepo.tableName, insert);
    }
    return obj;
  }

  // 根据ID删除信息
  Future<int> delete(String gid, String userId) async {
    iPrint("group_member_repo/delete $gid, $userId");
    return await _db.delete(
      GroupMemberRepo.tableName,
      where: '${GroupMemberRepo.groupId} = ? and ${GroupMemberRepo.userId} = ?',
      whereArgs: [gid, userId],
    );
  }

  Future<int> deleteByGid(String gid) async {
    return await _db.delete(
      GroupMemberRepo.tableName,
      where: '${GroupMemberRepo.groupId} = ?',
      whereArgs: [gid],
    );
  }

  Future<void> applyJournalAlias(
    Transaction txn, {
    required String owner,
    required String group,
    required String member,
    required GroupJournalTenure recipientTenure,
    required GroupJournalTenure subjectTenure,
    required BigInt revision,
    required String alias,
    required String description,
  }) async {
    await _applyJournalMemberChange(
      txn,
      owner: owner,
      group: group,
      member: member,
      recipientTenure: recipientTenure,
      subjectTenure: subjectTenure,
      revision: revision,
      table: 'local_group_journal_alias_revision',
      changes: {
        GroupMemberRepo.alias: alias,
        GroupMemberRepo.description: description,
      },
      requireMemberRow: true,
    );
  }

  static Future<bool> applyJournalMute(
    Transaction txn, {
    required String owner,
    required String group,
    required String member,
    required GroupJournalTenure recipientTenure,
    required GroupJournalTenure subjectTenure,
    required BigInt revision,
    required int? until,
  }) => _applyJournalMemberChange(
    txn,
    owner: owner,
    group: group,
    member: member,
    recipientTenure: recipientTenure,
    subjectTenure: subjectTenure,
    revision: revision,
    table: 'local_group_journal_mute_revision',
    changes: {GroupMemberColumns.muteUntil: until},
    requireMemberRow: false,
  );

  static Future<bool> applyJournalRole(
    Transaction txn, {
    required String owner,
    required String group,
    required String member,
    required GroupJournalTenure recipientTenure,
    required GroupJournalTenure subjectTenure,
    required BigInt revision,
    required int role,
  }) => _applyJournalMemberChange(
    txn,
    owner: owner,
    group: group,
    member: member,
    recipientTenure: recipientTenure,
    subjectTenure: subjectTenure,
    revision: revision,
    table: 'local_group_journal_role_revision',
    changes: {GroupMemberColumns.role: role},
    requireMemberRow: true,
  );

  static Future<bool> _applyJournalMemberChange(
    Transaction txn, {
    required String owner,
    required String group,
    required String member,
    required GroupJournalTenure recipientTenure,
    required GroupJournalTenure subjectTenure,
    required BigInt revision,
    required String table,
    required Map<String, Object?> changes,
    required bool requireMemberRow,
  }) async {
    final local = await GroupJournalTenureStore.read(txn, owner, group);
    if (local == null ||
        GroupJournalTenureStore.compare(local, recipientTenure) < 0) {
      throw StateError('Missing current group Journal tenure');
    }
    if (GroupJournalTenureStore.compare(local, recipientTenure) > 0) {
      return false;
    }
    if (member == owner && subjectTenure != recipientTenure) {
      throw const FormatException('Group member subject tenure mismatch');
    }

    const identity = 'owner = ? AND group_id = ? AND member = ?';
    await txn.execute(
      'CREATE TABLE IF NOT EXISTS $table (owner TEXT NOT NULL, '
      'group_id TEXT NOT NULL, member TEXT NOT NULL, epoch TEXT NOT NULL, '
      'revision TEXT NOT NULL, PRIMARY KEY (owner, group_id, member))',
    );
    final previous = (await txn.query(
      table,
      where: identity,
      whereArgs: [owner, group, member],
    )).firstOrNull;
    final position = (epoch: recipientTenure.epoch, version: revision);
    if (previous != null &&
        GroupJournalTenureStore.compare(
              GroupJournalTenureStore.parse(
                previous['epoch'],
                previous['revision'],
              ),
              position,
            ) >=
            0) {
      return false;
    }

    final count = await txn.update(
      tableName,
      changes,
      where: '$groupId = ? AND $userId = ? AND $status = 1',
      whereArgs: [group, member],
    );
    if (count != 1 && (requireMemberRow || member == owner || count != 0)) {
      throw StateError('Group member row unavailable');
    }
    await txn.insert(table, {
      'owner': owner,
      'group_id': group,
      'member': member,
      'epoch': position.epoch.toString(),
      'revision': position.version.toString(),
    }, conflictAlgorithm: ConflictAlgorithm.replace);
    return true;
  }

  // 更新信息
  Future<int> update(
    String gid,
    String userId,
    Map<String, dynamic> json, {
    Transaction? txn,
  }) async {
    Map<String, Object?> data = {};

    String? nickname = json[GroupMemberRepo.nickname] as String?;
    if (nickname != null) {
      data[GroupMemberRepo.nickname] = json[GroupMemberRepo.nickname];
    }
    String? avatar = json[GroupMemberRepo.avatar] as String?;
    if (avatar != null) {
      data[GroupMemberRepo.avatar] = json[GroupMemberRepo.avatar];
    }
    String? sign = json[GroupMemberRepo.sign] as String?;
    if (sign != null) {
      data[GroupMemberRepo.sign] = json[GroupMemberRepo.sign];
    }
    // account：key 存在才写。宽松解析（G-13.1）：null/空 → null（保留
    // null→null 语义），不能用 toString()——null 会被序列化成字符串
    // "null" 落库成脏数据，后续按 account 查询/合并会错配。
    if (json.containsKey(GroupMemberRepo.account)) {
      data[GroupMemberRepo.account] = parseModelNullableString(
        json[GroupMemberRepo.account],
      );
    }

    String? inviteCode = json[GroupMemberRepo.inviteCode] as String?;
    if (strNoEmpty(inviteCode)) {
      data[GroupMemberRepo.inviteCode] = json[GroupMemberRepo.inviteCode];
    }
    String? alias = json[GroupMemberRepo.alias] as String?;
    if (alias != null) {
      data[GroupMemberRepo.alias] = json[GroupMemberRepo.alias];
    }
    String? description = json[GroupMemberRepo.description] as String?;
    if (description != null) {
      data[GroupMemberRepo.description] = json[GroupMemberRepo.description];
    }
    // 服务端/WS 推送的 json 字段类型不保证（曾出现 bool 顶替 is_join 触发
    // "type 'bool' is not a subtype of type 'int?'" 崩溃），一律走已有的
    // 宽松解析器而非裸 `as int?` 强转。
    int? isJoin = parseModelNullableInt(json[GroupMemberRepo.isJoin]);
    if (isJoin != null) {
      data[GroupMemberRepo.isJoin] = isJoin;
    }
    int? status = parseModelNullableInt(json[GroupMemberRepo.status]);
    if (status != null) {
      data[GroupMemberRepo.status] = status;
    }

    int role = parseModelInt(json[GroupMemberRepo.role]);
    if (role > 0) {
      data[GroupMemberRepo.role] = role;
    }

    int updatedAt = parseModelInt(json[GroupMemberRepo.updatedAt]);
    if (updatedAt > 0) {
      data[GroupMemberRepo.updatedAt] = updatedAt;
    }

    // mute_until：允许显式写 null（解除禁言），不能用 ?? 兜底
    if (json.containsKey(GroupMemberRepo.muteUntil)) {
      final raw = json[GroupMemberRepo.muteUntil];
      if (raw == null) {
        data[GroupMemberRepo.muteUntil] = null;
      } else if (raw is int && raw > 0) {
        data[GroupMemberRepo.muteUntil] = raw;
      }
      // 非法值（负数 / 非 int / 0）忽略，避免污染
    }
    // String gid = json[GroupMemberRepo.groupId] ?? (json['group_id'] ?? (json['gid'] ?? ''));
    if (gid.isNotEmpty && userId.isNotEmpty) {
      if (data.containsKey('id')) {
        data.remove('id');
      }
      if (txn != null) {
        return await txn.update(
          GroupMemberRepo.tableName,
          data,
          where:
              '${GroupMemberRepo.groupId} = ? and ${GroupMemberRepo.userId} = ?',
          whereArgs: [gid, userId],
        );
      } else {
        return await _db.update(
          GroupMemberRepo.tableName,
          data,
          where:
              '${GroupMemberRepo.groupId} = ? and ${GroupMemberRepo.userId} = ?',
          whereArgs: [gid, userId],
        );
      }
    } else {
      return 0;
    }
  }

  Future<bool> saveOwnQrMembership(
    Map<String, dynamic> json, {
    required String group,
    required String owner,
    required bool Function() isCurrent,
  }) async {
    if (group.isEmpty ||
        owner.isEmpty ||
        parseModelString(json[GroupMemberRepo.groupId]) != group ||
        parseModelString(json[GroupMemberRepo.userId]) != owner) {
      throw const FormatException(
        'QR membership belongs to another group or user',
      );
    }
    final hasTenure =
        json.containsKey('journal_member_epoch') ||
        json.containsKey('journal_member_version');
    final tenure = hasTenure
        ? GroupJournalTenureStore.parse(
            json['journal_member_epoch'],
            json['journal_member_version'],
          )
        : null;

    final saved = await GroupJournalTenureStore.serialize(
      () => _db.transaction<bool>((txn) async {
        if (!isCurrent()) throw StateError('QR account changed');
        if (tenure == null) {
          if (await GroupJournalTenureStore.read(txn, owner, group) != null) {
            return false;
          }
        } else if (!await GroupJournalTenureStore.record(
          txn,
          owner,
          group,
          tenure,
        )) {
          return false;
        }
        await save(json, txn: txn);
        if (!isCurrent()) throw StateError('QR account changed');
        return true;
      }),
    );
    if (saved) _db.clearQueryCache(tableName);
    return saved && isCurrent();
  }

  Future<List<GroupMemberModel>> savePage(
    AccountPreferences owner,
    String gid,
    List<Map<String, dynamic>> rows,
  ) async {
    final uid = owner.owner.uid;
    void guard() {
      if (uid.isEmpty || !owner.isCurrent) {
        throw StateError('Group member page scope changed');
      }
    }

    guard();
    final saved = await _db.transaction((txn) async {
      guard();
      await GroupPeerLeave.checkPage(txn, uid, gid, rows);
      final result = <GroupMemberModel>[];
      for (final row in rows) {
        guard();
        result.add(await save(row, txn: txn));
      }
      guard();
      return result;
    });
    _db.clearQueryCache(tableName);
    guard();
    return saved;
  }

  Future<GroupMemberModel> save(
    Map<String, dynamic> json, {
    Transaction? txn,
  }) async {
    String gid = (json[GroupMemberRepo.groupId] ?? '').toString();
    String userId = (json[GroupMemberRepo.userId] ?? '').toString();
    Future<GroupMemberModel> saveInTransaction(Transaction transaction) async {
      final old = await findByUserId(gid, userId, txn: transaction);
      if (old == null) {
        final model = GroupMemberModel.fromJson(json);
        await insert(model, txn: transaction);
        return model;
      }
      await update(gid, userId, json, txn: transaction);
      return GroupMemberModel.fromJson(json);
    }

    if (txn != null) return saveInTransaction(txn);
    final result = await _db.transaction<GroupMemberModel>(saveInTransaction);
    _db.clearQueryCache(tableName);
    return result;
  }

  Future<GroupMemberModel?> findByUserId(
    String gid,
    String userId, {
    Transaction? txn,
  }) async {
    List<Map<String, dynamic>> maps;
    if (txn != null) {
      maps = await txn.query(
        GroupMemberRepo.tableName,
        columns: defaultColumns,
        where:
            '${GroupMemberRepo.groupId} = ? AND ${GroupMemberRepo.userId} = ?',
        whereArgs: [gid, userId],
      );
    } else {
      maps = await _db.query(
        GroupMemberRepo.tableName,
        columns: defaultColumns,
        where:
            '${GroupMemberRepo.groupId} = ? AND ${GroupMemberRepo.userId} = ?',
        whereArgs: [gid, userId],
      );
    }
    if (maps.isNotEmpty) {
      return GroupMemberModel.fromJson(maps.first);
    } else {
      return null;
    }
  }

  Future<int?> countByGid(String gid) async {
    return await _db.pluck(
      "count(*) as count",
      GroupMemberRepo.tableName,
      where: '${GroupMemberRepo.groupId} = ?',
      whereArgs: [gid],
    );
  }

  /// 获取用户所在的所有群组 ID 列表
  ///
  /// [userId] 用户 ID
  /// Returns: 群组 ID 列表
  Future<List<String>> groupIdsByUserId(String userId) async {
    try {
      final maps = await _db.query(
        GroupMemberRepo.tableName,
        columns: ['CAST(group_id AS TEXT) AS group_id'],
        where: '${GroupMemberRepo.userId} = ?',
        whereArgs: [userId],
        distinct: true,
      );
      return maps
          .map((m) => m[GroupMemberRepo.groupId]?.toString() ?? '')
          .where((id) => id.isNotEmpty)
          .toList();
    } catch (e, s) {
      iPrint(
        '[GroupMemberRepo] groupIdsByUserId failed userId=$userId: $e\n$s',
      );
      return [];
    }
  }
}
