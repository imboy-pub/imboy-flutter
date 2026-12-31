import 'package:imboy/component/helper/func.dart';
import 'package:imboy/modules/group_collab/infrastructure/group_repository.dart';
import 'package:imboy/service/sqlite.dart';
import 'package:imboy/store/model/group_model.dart';
import 'package:imboy/store/repository/group_member_repo_sqlite.dart';
import 'package:imboy/store/repository/group_journal_tenure.dart';
import 'package:imboy/store/repository/user_repo_local.dart';
import 'package:sqflite_sqlcipher/sqflite.dart';

class GroupRepo implements GroupRepository {
  static String tableName = 'group';

  static String groupId = 'id'; //
  static String type = 'type'; // 类型: 1 公开群组  2 私有群组
  static String joinLimit = 'join_limit'; //  加入限制: 1 不需审核  2 需要审核  3 只允许邀请加入
  static String contentLimit =
      'content_limit'; // 内部发布限制: 1 圈内不需审核  2 圈内需要审核  3 圈外需要审核
  static String ownerUid = 'owner_uid'; //  群组拥有者ID
  static String creatorUid = 'creator_uid'; //群组创建者ID
  static String memberMax = 'member_max'; // 允许最大成员数量
  static String memberCount = 'member_count'; // 成员数量
  static String introduction = 'introduction'; // 简介
  static String avatar = 'avatar';
  static String title = 'title';
  static String status = 'status';
  static String updatedAt = 'updated_at';
  static String createdAt = 'created_at';

  // 公共列名列表
  static final List<String> defaultColumns = [
    'CAST(id AS TEXT) AS id',
    GroupRepo.type,
    GroupRepo.joinLimit,
    GroupRepo.contentLimit,
    'CAST(owner_uid AS TEXT) AS owner_uid',
    'CAST(creator_uid AS TEXT) AS creator_uid',
    GroupRepo.memberMax,
    GroupRepo.memberCount,
    GroupRepo.introduction,
    GroupRepo.avatar,
    GroupRepo.title,
    GroupRepo.status,
    GroupRepo.updatedAt,
    GroupRepo.createdAt,
  ];

  final SqliteService _db = SqliteService.to;

  String _normalizeAttr(String attr) {
    switch (attr) {
      case 'all':
      case 'join':
      case 'manager':
      case 'owner':
        return attr;
      default:
        return 'all';
    }
  }

  List<GroupModel> _mapsToModels(List<Map<String, dynamic>> maps) {
    if (maps.isEmpty) {
      return [];
    }
    List<GroupModel> items = [];
    for (int i = 0; i < maps.length; i++) {
      items.add(GroupModel.fromJson(maps[i]));
    }
    return items;
  }

  int _firstCount(List<Map<String, Object?>> maps) {
    if (maps.isEmpty) {
      return 0;
    }
    final raw = maps.first['count'];
    if (raw is int) {
      return raw;
    }
    return int.tryParse('${raw ?? 0}') ?? 0;
  }

  Future<List<GroupModel>> page({
    int limit = 1000,
    int offset = 0,
    String where = "",
    List<Object?>? whereArgs,
    String orderBy = '',
  }) async {
    if (where.isEmpty) {
      where = "${GroupRepo.ownerUid} = ? AND ${GroupRepo.status} = 1";
      whereArgs = [UserRepoLocal.to.currentUid];
    }
    if (orderBy.isEmpty) {
      orderBy = "${GroupRepo.createdAt} desc";
    }
    List<Map<String, dynamic>> maps = await _db.query(
      GroupRepo.tableName,
      columns: defaultColumns,
      where: where,
      whereArgs: whereArgs,
      orderBy: orderBy,
      limit: limit,
      offset: offset,
    );
    return _mapsToModels(maps);
  }

  Future<List<GroupModel>> pageByAttr({
    required String attr,
    int limit = 1000,
    int offset = 0,
  }) async {
    final normalizedAttr = _normalizeAttr(attr);
    final currentUid = UserRepoLocal.to.currentUid;

    if (normalizedAttr == 'owner') {
      return page(limit: limit, offset: offset);
    }

    final groupTable = '"${GroupRepo.tableName}"';
    final gmTable = GroupMemberRepo.tableName;
    final orderBy = "g.${GroupRepo.createdAt} DESC";

    String sql;
    List<Object?> params;
    if (normalizedAttr == 'join') {
      sql =
          '''
        SELECT g.*, CAST(g.id AS TEXT) AS id, CAST(g.owner_uid AS TEXT) AS owner_uid, CAST(g.creator_uid AS TEXT) AS creator_uid
        FROM $groupTable g
        INNER JOIN $gmTable gm ON gm.${GroupMemberRepo.groupId} = g.${GroupRepo.groupId}
        WHERE g.${GroupRepo.status} = 1
          AND gm.${GroupMemberRepo.status} = 1
          AND gm.${GroupMemberRepo.userId} = ?
          AND g.${GroupRepo.ownerUid} != ?
        ORDER BY $orderBy
        LIMIT ? OFFSET ?
      ''';
      params = [currentUid, currentUid, limit, offset];
    } else if (normalizedAttr == 'all') {
      sql =
          '''
        SELECT DISTINCT g.*, CAST(g.id AS TEXT) AS id, CAST(g.owner_uid AS TEXT) AS owner_uid, CAST(g.creator_uid AS TEXT) AS creator_uid
        FROM $groupTable g
        LEFT JOIN $gmTable gm
          ON gm.${GroupMemberRepo.groupId} = g.${GroupRepo.groupId}
         AND gm.${GroupMemberRepo.userId} = ?
         AND gm.${GroupMemberRepo.status} = 1
        WHERE g.${GroupRepo.status} = 1
          AND (
            g.${GroupRepo.ownerUid} = ?
            OR gm.${GroupMemberRepo.userId} = ?
          )
        ORDER BY $orderBy
        LIMIT ? OFFSET ?
      ''';
      params = [currentUid, currentUid, currentUid, limit, offset];
    } else {
      sql =
          '''
        SELECT DISTINCT g.*, CAST(g.id AS TEXT) AS id, CAST(g.owner_uid AS TEXT) AS owner_uid, CAST(g.creator_uid AS TEXT) AS creator_uid
        FROM $groupTable g
        LEFT JOIN $gmTable gm ON gm.${GroupMemberRepo.groupId} = g.${GroupRepo.groupId}
        WHERE g.${GroupRepo.status} = 1
          AND (
            g.${GroupRepo.ownerUid} = ?
            OR (
              gm.${GroupMemberRepo.userId} = ?
              AND gm.${GroupMemberRepo.status} = 1
              AND gm.${GroupMemberRepo.role} >= 3
            )
          )
        ORDER BY $orderBy
        LIMIT ? OFFSET ?
      ''';
      params = [currentUid, currentUid, limit, offset];
    }

    final maps = await _db.rawQuery(sql, params);
    return _mapsToModels(List<Map<String, dynamic>>.from(maps));
  }

  /// 兜底读取当前账号下本地激活群（不依赖 owner/member 关系字段）。
  Future<List<GroupModel>> pageActive({
    int limit = 1000,
    int offset = 0,
  }) async {
    final sql =
        '''
      SELECT *, CAST(id AS TEXT) AS id, CAST(owner_uid AS TEXT) AS owner_uid, CAST(creator_uid AS TEXT) AS creator_uid
      FROM "${GroupRepo.tableName}"
      WHERE ${GroupRepo.status} = 1
      ORDER BY ${GroupRepo.createdAt} DESC
      LIMIT ? OFFSET ?
    ''';
    final maps = await _db.rawQuery(sql, [limit, offset]);
    return _mapsToModels(List<Map<String, dynamic>>.from(maps));
  }

  Future<int> countByAttr({required String attr}) async {
    final normalizedAttr = _normalizeAttr(attr);
    final currentUid = UserRepoLocal.to.currentUid;
    if (currentUid.isEmpty) {
      return 0;
    }

    final groupTable = '"${GroupRepo.tableName}"';
    final gmTable = GroupMemberRepo.tableName;
    String sql;
    List<Object?> params;

    if (normalizedAttr == 'owner') {
      sql =
          '''
        SELECT COUNT(*) AS count
        FROM $groupTable g
        WHERE g.${GroupRepo.status} = 1
          AND g.${GroupRepo.ownerUid} = ?
      ''';
      params = [currentUid];
    } else if (normalizedAttr == 'join') {
      sql =
          '''
        SELECT COUNT(DISTINCT g.${GroupRepo.groupId}) AS count
        FROM $groupTable g
        INNER JOIN $gmTable gm ON gm.${GroupMemberRepo.groupId} = g.${GroupRepo.groupId}
        WHERE g.${GroupRepo.status} = 1
          AND gm.${GroupMemberRepo.status} = 1
          AND gm.${GroupMemberRepo.userId} = ?
          AND g.${GroupRepo.ownerUid} != ?
      ''';
      params = [currentUid, currentUid];
    } else if (normalizedAttr == 'all') {
      sql =
          '''
        SELECT COUNT(DISTINCT g.${GroupRepo.groupId}) AS count
        FROM $groupTable g
        LEFT JOIN $gmTable gm
          ON gm.${GroupMemberRepo.groupId} = g.${GroupRepo.groupId}
         AND gm.${GroupMemberRepo.userId} = ?
         AND gm.${GroupMemberRepo.status} = 1
        WHERE g.${GroupRepo.status} = 1
          AND (
            g.${GroupRepo.ownerUid} = ?
            OR gm.${GroupMemberRepo.userId} = ?
          )
      ''';
      params = [currentUid, currentUid, currentUid];
    } else {
      sql =
          '''
        SELECT COUNT(DISTINCT g.${GroupRepo.groupId}) AS count
        FROM $groupTable g
        LEFT JOIN $gmTable gm ON gm.${GroupMemberRepo.groupId} = g.${GroupRepo.groupId}
        WHERE g.${GroupRepo.status} = 1
          AND (
            g.${GroupRepo.ownerUid} = ?
            OR (
              gm.${GroupMemberRepo.userId} = ?
              AND gm.${GroupMemberRepo.status} = 1
              AND gm.${GroupMemberRepo.role} >= 3
            )
          )
      ''';
      params = [currentUid, currentUid];
    }

    final maps = await _db.rawQuery(sql, params);
    return _firstCount(List<Map<String, Object?>>.from(maps));
  }

  Future<List<GroupModel>> search({
    required String kwd,
    int limit = 1000,
  }) async {
    String pattern = "%$kwd%";
    List<Map<String, dynamic>> maps = await _db.query(
      GroupRepo.tableName,
      columns: defaultColumns,
      where:
          '${GroupRepo.ownerUid}=? AND ${GroupRepo.status}=1 and ('
          '${GroupRepo.title} like ? or ${GroupRepo.introduction} like ?'
          ')',
      whereArgs: [UserRepoLocal.to.currentUid, pattern, pattern],
      orderBy: "${GroupRepo.createdAt} desc",
      limit: limit,
    );
    return _mapsToModels(maps);
  }

  Future<List<GroupModel>> searchByAttr({
    required String attr,
    required String kwd,
    int limit = 1000,
  }) async {
    final normalizedAttr = _normalizeAttr(attr);
    if (normalizedAttr == 'owner') {
      return search(kwd: kwd, limit: limit);
    }

    final currentUid = UserRepoLocal.to.currentUid;
    final pattern = "%$kwd%";
    final groupTable = '"${GroupRepo.tableName}"';
    final gmTable = GroupMemberRepo.tableName;
    final orderBy = "g.${GroupRepo.createdAt} DESC";

    String sql;
    List<Object?> params;
    if (normalizedAttr == 'join') {
      sql =
          '''
        SELECT g.*, CAST(g.id AS TEXT) AS id, CAST(g.owner_uid AS TEXT) AS owner_uid, CAST(g.creator_uid AS TEXT) AS creator_uid
        FROM $groupTable g
        INNER JOIN $gmTable gm ON gm.${GroupMemberRepo.groupId} = g.${GroupRepo.groupId}
        WHERE g.${GroupRepo.status} = 1
          AND gm.${GroupMemberRepo.status} = 1
          AND gm.${GroupMemberRepo.userId} = ?
          AND g.${GroupRepo.ownerUid} != ?
          AND (
            g.${GroupRepo.title} LIKE ?
            OR g.${GroupRepo.introduction} LIKE ?
          )
        ORDER BY $orderBy
        LIMIT ?
      ''';
      params = [currentUid, currentUid, pattern, pattern, limit];
    } else if (normalizedAttr == 'all') {
      sql =
          '''
        SELECT DISTINCT g.*, CAST(g.id AS TEXT) AS id, CAST(g.owner_uid AS TEXT) AS owner_uid, CAST(g.creator_uid AS TEXT) AS creator_uid
        FROM $groupTable g
        LEFT JOIN $gmTable gm
          ON gm.${GroupMemberRepo.groupId} = g.${GroupRepo.groupId}
         AND gm.${GroupMemberRepo.userId} = ?
         AND gm.${GroupMemberRepo.status} = 1
        WHERE g.${GroupRepo.status} = 1
          AND (
            g.${GroupRepo.ownerUid} = ?
            OR gm.${GroupMemberRepo.userId} = ?
          )
          AND (
            g.${GroupRepo.title} LIKE ?
            OR g.${GroupRepo.introduction} LIKE ?
          )
        ORDER BY $orderBy
        LIMIT ?
      ''';
      params = [currentUid, currentUid, currentUid, pattern, pattern, limit];
    } else {
      sql =
          '''
        SELECT DISTINCT g.*, CAST(g.id AS TEXT) AS id, CAST(g.owner_uid AS TEXT) AS owner_uid, CAST(g.creator_uid AS TEXT) AS creator_uid
        FROM $groupTable g
        LEFT JOIN $gmTable gm ON gm.${GroupMemberRepo.groupId} = g.${GroupRepo.groupId}
        WHERE g.${GroupRepo.status} = 1
          AND (
            g.${GroupRepo.ownerUid} = ?
            OR (
              gm.${GroupMemberRepo.userId} = ?
              AND gm.${GroupMemberRepo.status} = 1
              AND gm.${GroupMemberRepo.role} >= 3
            )
          )
          AND (
            g.${GroupRepo.title} LIKE ?
            OR g.${GroupRepo.introduction} LIKE ?
          )
        ORDER BY $orderBy
        LIMIT ?
      ''';
      params = [currentUid, currentUid, pattern, pattern, limit];
    }

    final maps = await _db.rawQuery(sql, params);
    return _mapsToModels(List<Map<String, dynamic>>.from(maps));
  }

  // 插入一条数据
  @override
  Future<GroupModel> insert(GroupModel obj, {Transaction? txn}) async {
    Map<String, dynamic> insert = {
      GroupRepo.groupId: obj.groupId,
      GroupRepo.type: obj.type,
      GroupRepo.joinLimit: obj.joinLimit,
      GroupRepo.contentLimit: obj.contentLimit,
      GroupRepo.ownerUid: obj.ownerUid,
      GroupRepo.creatorUid: obj.creatorUid,
      GroupRepo.memberMax: obj.memberMax,
      GroupRepo.memberCount: obj.memberCount,
      GroupRepo.introduction: obj.introduction,
      GroupRepo.avatar: obj.avatar,
      GroupRepo.title: obj.title,
      GroupRepo.status: obj.status,
      GroupRepo.updatedAt: obj.updatedAt,
      GroupRepo.createdAt: obj.createdAt,
    };
    if (txn != null) {
      await txn.insert(GroupRepo.tableName, insert);
    } else {
      await _db.insert(GroupRepo.tableName, insert);
    }
    return obj;
  }

  // 根据ID删除信息
  @override
  Future<int> delete(String gid) async {
    return await _db.delete(
      GroupRepo.tableName,
      where: '${GroupRepo.groupId} = ?',
      whereArgs: [gid],
    );
  }

  // 更新信息
  @override
  Future<int> update(
    String gid,
    Map<String, dynamic> json, {
    Transaction? txn,
    bool requireExisting = false,
  }) async {
    Map<String, Object?> data = {};
    // 服务端全量同步与本地局部更新都走这里：
    // 使用 containsKey 判断，保证旧脏数据可被回填修复。
    if (json.containsKey(GroupRepo.type)) {
      data[GroupRepo.type] = json[GroupRepo.type];
    }
    if (json.containsKey(GroupRepo.joinLimit)) {
      data[GroupRepo.joinLimit] = json[GroupRepo.joinLimit];
    }
    if (json.containsKey(GroupRepo.contentLimit)) {
      data[GroupRepo.contentLimit] = json[GroupRepo.contentLimit];
    }
    if (json.containsKey(GroupRepo.ownerUid)) {
      data[GroupRepo.ownerUid] = json[GroupRepo.ownerUid];
    }
    if (json.containsKey(GroupRepo.creatorUid)) {
      data[GroupRepo.creatorUid] = json[GroupRepo.creatorUid];
    }
    if (json.containsKey(GroupRepo.memberMax)) {
      data[GroupRepo.memberMax] = json[GroupRepo.memberMax];
    }
    if (json.containsKey(GroupRepo.memberCount)) {
      data[GroupRepo.memberCount] = json[GroupRepo.memberCount];
    }
    if (json.containsKey(GroupRepo.introduction)) {
      data[GroupRepo.introduction] = json[GroupRepo.introduction];
    }
    if (json.containsKey(GroupRepo.avatar)) {
      data[GroupRepo.avatar] = json[GroupRepo.avatar];
    }
    if (json.containsKey(GroupRepo.title)) {
      data[GroupRepo.title] = json[GroupRepo.title];
    }
    if (json.containsKey(GroupRepo.status)) {
      data[GroupRepo.status] = json[GroupRepo.status];
    }
    if (json.containsKey(GroupRepo.updatedAt)) {
      data[GroupRepo.updatedAt] = json[GroupRepo.updatedAt];
    }
    if (json.containsKey(GroupRepo.createdAt)) {
      data[GroupRepo.createdAt] = json[GroupRepo.createdAt];
    }

    if (data.isEmpty) {
      return 0;
    }
    if (gid.isEmpty) {
      gid =
          (json[GroupRepo.groupId] ?? (json['group_id'] ?? (json['gid'] ?? '')))
              .toString();
    }
    final count = gid.isEmpty
        ? 0
        : await (txn?.update ?? _db.update)(
            GroupRepo.tableName,
            data,
            where: '${GroupRepo.groupId} = ?',
            whereArgs: [gid],
          );
    if (requireExisting && count != 1) {
      throw StateError('Group edit was not applied');
    }
    return count;
  }

  Future<bool> applyEditNotification(
    Transaction txn,
    String gid,
    Map<String, dynamic> updates, {
    required String scope,
    BigInt? revision,
  }) async {
    final previous = await _readEditRevision(txn, scope, gid);
    if (previous != null && (revision == null || revision <= previous)) {
      return false;
    }
    await update(gid, updates, txn: txn, requireExisting: true);
    if (revision != null) await _writeEditRevision(txn, scope, gid, revision);
    return true;
  }

  static Future<bool> applyJournalOwner(
    Transaction txn, {
    required String owner,
    required String group,
    required String newOwner,
    required GroupJournalTenure tenure,
    required BigInt revision,
  }) async {
    final local = await GroupJournalTenureStore.read(txn, owner, group);
    if (local == null || GroupJournalTenureStore.compare(local, tenure) < 0) {
      throw StateError('Missing current group Journal tenure');
    }
    if (GroupJournalTenureStore.compare(local, tenure) > 0) return false;

    final scope = 'owner-transfer:$owner:${tenure.epoch}';
    final previous = await _readEditRevision(txn, scope, group);
    if (previous != null && previous >= revision) return false;
    final count = await txn.update(
      tableName,
      {ownerUid: newOwner},
      where: '$groupId = ? AND $status = 1',
      whereArgs: [group],
    );
    if (count != 1) throw StateError('Group owner row unavailable');
    await _writeEditRevision(txn, scope, group, revision);
    return true;
  }

  static const _editRevisionTable = 'local_group_journal_edit_revision';
  static const _editableProfile = ['title', 'avatar', 'introduction'];

  static Future<BigInt?> _readEditRevision(
    Transaction txn,
    String scope,
    String gid,
  ) async {
    await txn.execute(
      'CREATE TABLE IF NOT EXISTS $_editRevisionTable (scope TEXT NOT NULL, '
      'gid TEXT NOT NULL, revision TEXT NOT NULL, PRIMARY KEY (scope, gid))',
    );
    final rows = await txn.query(
      _editRevisionTable,
      where: 'scope = ? AND gid = ?',
      whereArgs: [scope, gid],
    );
    return rows.isEmpty
        ? null
        : BigInt.parse(rows.single['revision']! as String);
  }

  static Future<int> _writeEditRevision(
    Transaction txn,
    String scope,
    String gid,
    BigInt revision,
  ) => txn.insert(_editRevisionTable, {
    'scope': scope,
    'gid': gid,
    'revision': revision.toString(),
  }, conflictAlgorithm: ConflictAlgorithm.replace);

  Future<GroupModel?> saveDetail(
    String gid,
    Map<String, dynamic> payload, {
    required String scope,
    required void Function() checkSession,
    int? expectedMemberCount,
    Transaction? transaction,
  }) async {
    final raw = payload['group_edit_revision'];
    final revision = raw == null ? null : BigInt.tryParse(raw.toString());
    if (raw != null &&
        (revision == null ||
            revision.isNegative ||
            !_editableProfile.every((key) => payload[key] is String))) {
      throw const FormatException('invalid group detail revision');
    }
    Future<GroupModel?> persist(Transaction txn) async {
      checkSession();
      final previous = await _readEditRevision(txn, scope, gid);
      final stale =
          previous != null && (revision == null || revision < previous);
      final fields = Map<String, dynamic>.of(payload);
      // A leave or join can commit while the detail request is in flight.
      // Compare inside the same transaction that persists the HTTP snapshot.
      if (expectedMemberCount != null && fields.containsKey(memberCount)) {
        final current = await findById(gid, txn: txn);
        if (current == null) return null;
        if (current.memberCount != expectedMemberCount) {
          fields.remove(memberCount);
        }
      }
      if (stale) {
        if (await findById(gid, txn: txn) == null) return null;
        fields.removeWhere((key, _) => _editableProfile.contains(key));
      }
      final group = await save(
        gid,
        fields,
        txn: txn,
        checkSession: checkSession,
      );
      if (!stale && revision != null) {
        await _writeEditRevision(txn, scope, gid, revision);
      }
      checkSession();
      return group;
    }

    return transaction == null
        ? _db.transaction(persist)
        : persist(transaction);
  }

  @override
  Future<GroupModel> save(
    String gid,
    Map<String, dynamic> json, {
    Transaction? txn,
    void Function()? checkSession,
  }) async {
    if (gid.isEmpty) {
      gid =
          (json[GroupRepo.groupId] ?? (json['group_id'] ?? (json['gid'] ?? '')))
              .toString();
    }
    Future<GroupModel> saveInTransaction(Transaction transaction) async {
      checkSession?.call();
      final old = await findById(gid, txn: transaction);
      checkSession?.call();
      iPrint("GroupRepo_save $gid, ${old?.toJson().toString()};");
      if (old == null) {
        final model = GroupModel.fromJson(json);
        await insert(model, txn: transaction);
        checkSession?.call();
        return model;
      }
      await update(gid, json, txn: transaction);
      checkSession?.call();
      final updated = await findById(gid, txn: transaction);
      checkSession?.call();
      return updated!;
    }

    if (txn != null) return saveInTransaction(txn);
    return _db.transaction<GroupModel>(saveInTransaction);
  }

  @override
  Future<GroupModel?> findById(String gid, {Transaction? txn}) async {
    List<Map<String, dynamic>> maps;
    if (txn != null) {
      maps = await txn.query(
        GroupRepo.tableName,
        columns: defaultColumns,
        where: '${GroupRepo.groupId} = ?',
        whereArgs: [gid],
      );
    } else {
      maps = await _db.query(
        GroupRepo.tableName,
        columns: defaultColumns,
        where: '${GroupRepo.groupId} = ?',
        whereArgs: [gid],
      );
    }
    if (maps.isNotEmpty) {
      return GroupModel.fromJson(maps.first);
    } else {
      return null;
    }
  }

  // 记得及时关闭数据库，防止内存泄漏
  // close() async {
  //   await _db.close();
  // }
}
