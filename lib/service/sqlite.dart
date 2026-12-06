import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart' show kIsWeb, visibleForTesting;
import 'package:flutter/services.dart';
// ignore: depend_on_referenced_packages
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite_common/sqflite.dart' as common show databaseFactory;
import 'package:sqflite_sqlcipher/sqflite.dart';
import 'package:synchronized/synchronized.dart';

import 'package:imboy/component/helper/func.dart';
import 'package:imboy/config/init.dart';
import 'package:imboy/service/app_logger.dart';
import 'package:imboy/service/auth_session_scope.dart';
import 'package:imboy/service/embedded_schema_scripts.dart';
import 'package:imboy/service/cached_sqlite_service.dart';
import 'package:imboy/service/database_migration_orchestrator.dart';
import 'package:imboy/service/db_encryption_key_service.dart';
import 'package:imboy/service/migration_service.dart';
import 'package:imboy/service/sqflite_init.dart';
import 'package:imboy/store/repository/user_repo_local.dart';

part 'sqlite_scalar_query.dart';
part 'sqlite_connection_config.dart';
part 'sqlite_lifecycle.dart';
part 'sqlite_account_data.dart';

/// 参考 https://www.javacodegeeks.com/2020/06/using-sqlite-in-flutter-tutorial.html
/// SQLite 本地数据库服务
/// SQLite local database service
///
/// 职责：
/// - 数据库连接管理（单例模式）
/// - CRUD 操作封装（增删改查）
/// - 事务操作支持
/// - 并发控制（使用 synchronized 锁）
/// - SQLite 标准回调（onCreate, onUpgrade, onDowngrade）
/// - 查询结果缓存（提升性能）
///
/// 注意：数据迁移、备份恢复功能由 MigrationService 提供
class SqliteService {
  // v24: contact.account_type（0=真人 1=AI 2=官方，透明 AI 徽章数据源）
  // v23: channel_message.my_reactions（当前用户已添加的反应类型，修复「我已赞」状态丢失）
  // v22: user_collect.kind_id INTEGER→TEXT（String Xid 被归零致收藏坏死 QA#31）
  // v21: 修复 moment_notify 唯一索引 NULL 语义（COALESCE(comment_id, '')）
  // v20: Slice A-1 新增 moment_notify 表（朋友圈通知中心）
  // v19: 群成员禁言 group_member.mute_until
  // v18: C7-α-1 本地 DND 免打扰 conversation.is_muted
  // v26: contact.last_seen_at 最后在线时间戳（修复详情页"从未上线"）
  // v28: channel_message_outbox 频道消息可靠本地待同步队列
  // v29: channel_publish_outbox 频道消息发布可靠重试队列
  // v30: channel.has_purchased 付费频道购买权益本地缓存
  // v34: user_collect.generation/key_version（E2EE 收藏 v1，服务端迁移 227 对齐）
  // v33: attachment_upload_task 附件上传任务持久化检查点（AC08 恢复）
  // v35: 消息四表 conv_seq/accepted_at（R07 会话权威排序；可空，NULL=服务端未给出）
  // v36: 业务消息 ID 与 conversation.last_msg_id 原值保真 TEXT；不可逆降级。
  // v37: 频道来源和工作区 ID；旧行保持未知，不推断授权。
  // v40: contentful FTS for exact repository deletion; v38 stays unregistered.
  // v41: attachment_upload_task.recovery_origin（附件恢复业务面持久化）。
  // v42: device_sync_cursor 三水位设备游标影子表（L4 影子运行，M08A；
  //       使用仍由 manifest 契约 journal_device_cursor 激活门控）。
  static const _dbVersion = 42; // L4 device sync cursor shadow table.

  // 单例构造
  SqliteService._privateConstructor();

  static final SqliteService to = SqliteService._privateConstructor();

  static Database? _db;
  static bool _dbInjectedForTest = false;
  static bool _dbNeedsClose = false;

  /// 测试哨兵：true 时 [db] 一律返回 null（见 setDbUnavailableForTest）。
  static bool _dbUnavailableForTest = false;

  /// 打开中句柄所属的 uid（DB 文件按 `${env}_${uid}.db` 命名）。
  /// 用于跨账号隔离：uid 漂移时强制关旧重开，防复用旧账号加密库（E2EE-015 纵深防御）。
  static String _openUid = '';
  static String _openEnv = '';
  static Future<Database?> Function(String, String, int)? _initializerForTest;

  /// Delayed synthetic initializers exercise lifecycle ordering without a device.
  @visibleForTesting
  static void setInitializerForTest(
    Future<Database?> Function(String uid, String environment, int generation)?
    initializer,
  ) {
    _initializerForTest = initializer;
    to._initRetryAfter = null;
    to._initRetryScope = null;
  }

  /// 【测试】注入外部打开的 Database（如 sqflite_common_ffi 内存库）。
  /// 生产路径 sqflite_sqlcipher 在宿主机测试环境无插件实现，
  /// db getter 按 isOpen 复用注入句柄，绕过 _initDatabase。
  @visibleForTesting
  static void setDbForTest(Database? db) {
    _dbUnavailableForTest = false;
    _db = db;
    _dbInjectedForTest = db != null;
    _dbNeedsClose = false;
    _openUid = UserRepoLocal.to.currentUid;
    _openEnv = currentEnv;
  }

  /// 【测试】注入「数据库不可用」语义：db getter 直接返回 null，等同
  /// 生产打开失败/迁移预检中止的 fail-closed 路径。宿主机测试环境无
  /// sqflite_sqlcipher 平台通道，置 null 后走真实重开会抛
  /// MissingPluginException，到不了受控的 db==null 分支（E2EE-030）。
  @visibleForTesting
  static void setDbUnavailableForTest() {
    _dbUnavailableForTest = true;
    _db = null;
    _dbInjectedForTest = false;
    _dbNeedsClose = false;
    _openUid = '';
    _openEnv = '';
  }

  // SQLite 是否支持 UPDATE ... RETURNING（3.35+）。
  // 运行时探测一次后缓存，供原子自增路径选择 RETURNING 或退化实现。
  // sqflite_sqlcipher 内置的 SQLite 版本可能 < 3.35，故需探测而非假设。
  bool? _supportsReturning;

  /// 当前数据库引擎是否支持 RETURNING 子句。
  /// 在 _onOpen 首次探测后返回缓存结果；探测前返回 false（保守）。
  bool get supportsReturning => _supportsReturning ?? false;

  // 全局数据库锁，确保所有写操作串行执行
  final Lock _dbLock = Lock();

  // 初始化锁，确保数据库只被初始化一次
  final Lock _initLock = Lock();

  // 查询缓存服务
  final CachedSqliteService _cacheService = CachedSqliteService();

  // _initDatabase() 失败时的冷却截止时间。避免同一持续性错误（如资源缺失、
  // 密钥服务异常）在短时间内被每一次 db 访问反复重试，刷屏日志。
  DateTime? _initRetryAfter;
  _SqliteSessionScope? _initRetryScope;
  static const _initFailureCooldown = Duration(seconds: 5);

  // db getter 最近一次返回 null 的原因（冷却中 / uid 未就绪 / 错钥 / 打开失败等）。
  // transaction() 在 db==null 时把它写进异常消息，否则上层只看到
  // "Database is null"，无法区分是启动竞态还是持久性故障。
  String? _lastDbNullReason;

  /// 获取数据库连接实例
  /// Get the database connection instance
  Future<Database?> get db => _databaseForCurrentSession();

  /// 关闭数据库连接
  /// Close the database connection
  Future<void> close() => _initLock.synchronized(_closeCachedDatabase);

  /// 等待数据库就绪（最多 [timeout]），返回是否就绪。
  ///
  /// 治理启动竞态：WS 消息可能先于 DB 初始化完成到达（或初始化失败进入
  /// 5s 冷却期）。此前消息处理直接撞上 db==null 的异常，被当作消息失败
  /// 走清理路径，只能等服务端重推（延迟更高）。后台处理在此有限等待：
  /// 瞬时不可用在窗口内自愈；持久故障超时后仍走原失败路径（不 ACK，
  /// 服务端重推兜底）。
  ///
  /// 轮询很轻量：冷却期内 db getter 直接短路返回 null，不会反复重试 init。
  Future<bool> waitUntilReady(Duration timeout) async {
    final deadline = DateTime.now().add(timeout);
    while (true) {
      final db = await this.db;
      if (db != null) return true;
      if (DateTime.now().isAfter(deadline)) return false;
      await Future<void>.delayed(const Duration(milliseconds: 300));
    }
  }

  /// 返回指定 uid 的数据库文件名。
  ///
  /// 数据库按环境和账号隔离；登出时必须使用登出前捕获的 uid，不能
  /// 依赖清理完存储后的 currentUid。
  static String databaseNameForUid(String uid) => '${currentEnv}_$uid.db';

  /// 删除指定 uid 的本地数据库及 SQLite sidecar 文件。
  ///
  /// E2EE-015 要求登出后清除 SQLCipher 密钥。密钥清除后，旧数据库文件
  /// 已无法被下一次登录复用，因此必须在句柄关闭后同步删除，避免新密钥
  /// 打开旧文件时进入“key mismatch / out of memory”降级路径。
  ///
  /// 这里严格使用环境 + uid 的单个文件名，不接受路径片段，避免清理
  /// 目标越界；不删除其他账号的数据库。
  Future<void> deleteDatabaseForUid(String uid, {String? environment}) =>
      _deleteAccountDatabase(this, uid, environment: environment);

  /// Close only the selected stale handle before removing its cipher key.
  /// A failed close retains the handle for retry and must abort key deletion.
  Future<void> closeDatabaseForUid(String uid, {String? environment}) =>
      _closeAccountDatabase(this, uid, environment: environment);

  /// Drain existing SQL/initialization before cleanup reads account keys.
  /// The caller keeps authentication blocked; this never opens a database.
  Future<void> waitForPendingInitialization() =>
      _waitForAccountDatabaseInitialization(this);

  /// 构建数据库文件路径
  /// Build the database file path
  Future<String> dbPath() => _databasePathForScope(_captureSqliteScope());

  Future<Database?> _initDatabase(_SqliteSessionScope scope) async {
    if (!_isCurrentSqliteScope(scope)) return null;

    // 👇 初始化 SQLite 数据库工厂（Web/桌面平台需要）
    // 条件导入会自动选择正确的实现
    initSqfliteFactory();

    final path = await _databasePathForScope(scope);
    if (!_isCurrentSqliteScope(scope)) return null;
    // Web files belong to the initialized Web VFS, not SQLCipher's IO factory.
    final exists = kIsWeb
        ? await common.databaseFactory.databaseExists(path)
        : await databaseExists(path);
    if (!_isCurrentSqliteScope(scope)) return null;

    if (!exists) {
      iPrint("Creating new database");

      // Web 平台不需要文件系统操作
      if (!kIsWeb) {
        try {
          await Directory(dirname(path)).create(recursive: true);
        } catch (e, s) {
          AppLogger.error('[sqlite] Directory creation error', e, s);
          rethrow;
        }
        if (!_isCurrentSqliteScope(scope)) return null;

        // 加密平台不复制明文模板：
        // SQLCipher 创建数据库时会自动加密，onCreate 回调负责建表。
        // 明文模板无法被 SQLCipher 打开（报 "out of memory" = 密钥不匹配）。
        // 非加密平台仍复制明文模板（模板含初始 schema，避免 onCreate 为空）。
        if (!isEncryptionSupported) {
          ByteData data = await rootBundle.load(
            url.join("assets", "example10.db"),
          );
          if (!_isCurrentSqliteScope(scope)) return null;
          List<int> bytes = data.buffer.asUint8List(
            data.offsetInBytes,
            data.lengthInBytes,
          );
          await File(path).writeAsBytes(bytes, flush: true);
        }
      }
    } else {
      iPrint("Opening existing database");
    }

    // 获取加密密钥（支持加密的平台才启用）
    if (!_isCurrentSqliteScope(scope)) return null;
    String? password;
    final uid = scope.session.uid;
    if (isEncryptionSupported) {
      password = await DbEncryptionKeyService.getOrCreateKey(
        uid,
        allowCreate: !exists,
      );
      if (!_isCurrentSqliteScope(scope)) return null;

      if (exists && !await _verifyEncryptedDatabase(path, password)) {
        // 验证失败保留原件，禁止无密码重试或重建用户数据。
        _lastDbNullReason = 'SQLCipher 密钥校验失败（错钥/明文库/损坏库）：$path';
        return null;
      }
    }

    // 【WP5】打开前协调：预检（quick/fk check）+ 若需要版本迁移则在
    // 迁移事务外创建一致性快照（VACUUM INTO，WAL 安全）。任何失败都
    // fail-closed（返回 null 走现有降级处理），绝不跳过快照直接迁移。
    if (!_isCurrentSqliteScope(scope)) return null;
    if (!kIsWeb) {
      final baseDir = (await getApplicationSupportDirectory()).path;
      if (!_isCurrentSqliteScope(scope)) return null;
      final decision = await DatabaseMigrationOrchestrator.to.prepareForOpen(
        dbPath: path,
        baseDir: baseDir,
        env: scope.environment,
        uid: uid,
        targetVersion: _dbVersion,
        password: password,
        unsyncedOutboxProbe: _unsyncedOutboxProbe,
      );
      if (!decision.proceed) {
        AppLogger.error(
          '[sqlite] migration preflight aborted: ${decision.abortReason} '
          '(blockers: ${decision.blockers})',
        );
        _lastDbNullReason =
            '迁移预检中止：${decision.abortReason}（blockers: ${decision.blockers}）';
        return null;
      }
      if (decision.snapshotPath != null) {
        iPrint('📦 Pre-migration snapshot: ${decision.snapshotPath}');
      }
    }

    if (!_isCurrentSqliteScope(scope)) return null;
    try {
      return await openEncryptedDatabase(
        path,
        password: password,
        version: _dbVersion,
        onConfigure: (db) =>
            _withSqliteScope(scope, () => configureConnection(db)),
        onCreate: (db, version) =>
            _withSqliteScope(scope, () => _onCreate(db, version)),
        onUpgrade: (db, oldVersion, newVersion) => _withSqliteScope(
          scope,
          () => _onUpgrade(db, oldVersion, newVersion, scope),
        ),
        onDowngrade: (db, oldVersion, newVersion) => _withSqliteScope(
          scope,
          () => _onDowngrade(db, oldVersion, newVersion),
        ),
        onOpen: (db) => _withSqliteScope(scope, () => _onOpen(db)),
      );
    } catch (e) {
      AppLogger.error('Failed to open database (${e.runtimeType})');
      _lastDbNullReason = 'openEncryptedDatabase 失败：${e.runtimeType}';
      return null;
    }
  }

  /// 独立只读校验；错钥、明文或损坏库均保留原件并停止初始化。
  Future<bool> _verifyEncryptedDatabase(String path, String password) async {
    Database? testDb;
    try {
      testDb = await openEncryptedDatabase(
        path,
        password: password,
        readOnly: true,
      );
      await testDb.close();
      return true;
    } catch (e) {
      if (testDb != null && testDb.isOpen) {
        try {
          await testDb.close();
        } catch (_) {
          // 关闭失败也不得继续主打开流程。
        }
      }
      AppLogger.error(
        '[sqlite] encrypted database verification failed (${e.runtimeType}); '
        'original file preserved',
      );
      return false;
    }
  }

  /// 所有应用写连接在版本迁移前执行的配置回调。
  ///
  /// 与 FFI、Web、SQLCipher 驱动验收共用此入口。recursive_triggers 是连接
  /// 属性，不会随数据库文件保存；每次重新打开都必须设置并确认。v38 FTS
  /// 依赖它在 INSERT OR REPLACE 隐式删除旧消息时执行删除触发器。
  static Future<void> configureConnection(Database db) =>
      _configureSqliteConnection(db);

  ///
  /// 如果在调用之前数据库不存在，则调用[onCreate]
  /// 创建数据库回调
  /// Called when database is created
  Future<void> _onCreate(Database db, int version) async {
    iPrint("SqliteService_onCreate version=$version");

    // SQLCipher and Web create empty files instead of copying example10.db.
    // Both must execute the same embedded baseline, registered migrations and
    // post-migration verification before sqflite advances the version.
    // Native non-encrypted platforms retain their existing template path.
    if (kIsWeb || isEncryptionSupported) {
      // 1. 使用内嵌 DDL 常量（不再依赖 rootBundle 加载 assets，见 embedded_schema_scripts.dart 顶部说明）
      final schemaSql = kBaselineSchemaSql;

      // 按分号分割并逐条执行（过滤空行和注释）
      final statements = schemaSql
          .split(';')
          .map((s) => s.trim())
          .where((s) => s.isNotEmpty && !s.startsWith('--'))
          .toList();

      for (final sql in statements) {
        // 跳过 SQLite 内部表的创建语句（sqlite_sequence 等）
        if (sql.toLowerCase().contains('sqlite_')) continue;
        try {
          await db.execute(sql);
        } catch (e) {
          // 忽略 "already exists" 错误
          final errorStr = e.toString().toLowerCase();
          if (!errorStr.contains('already exists')) {
            rethrow;
          }
        }
      }

      // 2. 设置基线版本号（example10.db 的 user_version = 16）
      await db.execute('PRAGMA user_version = 16');

      // 3. 执行 v16 → version 的增量迁移
      if (version > 16) {
        final result = await MigrationService.to.migrate(
          db: db,
          fromVersion: 16,
          toVersion: version,
          isUpgrade: true,
        );

        if (!result.success) {
          throw Exception('Migration failed: ${result.error}');
        }
      }

      // 【WP5】新装路径同样过迁移后验证（invariant + meta + application_id）
      final verification = await DatabaseMigrationOrchestrator.to
          .verifyAfterMigration(
            db,
            toVersion: version,
            migrationId: 'baseline_create_v$version',
          );
      if (!verification.ok) {
        throw Exception(
          'Baseline creation verification failed: ${verification.violations}',
        );
      }

      iPrint("✅ Schema initialized: baseline(16) → v$version");
    }
  }

  /// 数据库打开后的回调
  /// Called when database is opened (after onCreate/onUpgrade/onDowngrade)
  ///
  /// 在此回调中设置 WAL 模式，因为此时数据库文件已经完全初始化
  FutureOr<void> _onOpen(Database db) async {
    // 启用WAL模式，允许读写并发，提升性能
    // 注意：某些平台（如某些 Android 设备）可能不支持 WAL 或返回错误，需要捕获处理
    // 仅在非 Web 平台尝试设置 WAL 模式
    if (!kIsWeb) {
      try {
        await db.execute('PRAGMA journal_mode = WAL');
      } catch (e) {
        // WAL 失败不影响数据库使用，继续使用默认模式
        // 使用简洁的日志，避免显示完整错误堆栈
        iPrint('WAL mode not available, using default journal mode');
      }
    }

    // 【审计修复 F-01】探测 SQLite 是否支持 UPDATE ... RETURNING（3.35+）。
    // sqflite_sqlcipher 打包的 SQLite 版本不固定，RETURNING 不可用时
    // 原子自增路径需退化为"事务内 SELECT + 原子 +? UPDATE"。
    // 用一张临时表探测，避免污染业务表；探测结果缓存到 _supportsReturning。
    if (_supportsReturning == null) {
      try {
        await db.execute(
          'CREATE TEMP TABLE IF NOT EXISTS _imboy_returning_probe(id INTEGER)',
        );
        // 能成功执行 RETURNING 即说明支持；失败抛异常则不支持。
        await db.rawQuery(
          'INSERT INTO _imboy_returning_probe(id) VALUES (1) RETURNING id',
        );
        _supportsReturning = true;
      } catch (_) {
        _supportsReturning = false;
        iPrint('SQLite RETURNING not supported, 原子自增将使用退化路径');
      } finally {
        try {
          await db.execute('DROP TABLE IF EXISTS _imboy_returning_probe');
        } catch (_) {
          // 忽略清理失败
        }
      }
    }
  }

  /// 数据库升级回调
  /// Called when upgrading database version
  ///
  /// 注意：实际的升级逻辑由 MigrationService 处理
  /// SqliteService 只负责调用 MigrationService
  ///
  /// 事务保证：onUpgrade 回调已经在 SQLite 的事务中执行（由 sqflite 自动处理）
  /// 如果迁移失败，SQLite 会自动回滚整个事务，确保数据库不会处于不一致状态
  Future<void> _onUpgrade(
    Database db,
    int oldVsn,
    int newVsn,
    _SqliteSessionScope scope,
  ) async {
    iPrint("SqliteService_onUpgrade oldVsn: $oldVsn, newVsn: $newVsn");

    // 检查当前数据库版本
    final currentVersion = await db.rawQuery('PRAGMA user_version');
    iPrint("📍 Current database version: $currentVersion");

    // 检查版本跳跃
    if (newVsn - oldVsn > 5) {
      iPrint("⚠️ Large version jump detected: v$oldVsn → v$newVsn");
    }

    // 调用 MigrationService 执行升级
    // MigrationService 会自动处理备份、恢复、数据完整性检查等逻辑
    // 注意：迁移操作在当前事务中执行，失败会自动回滚
    final result = await MigrationService.to.migrate(
      db: db,
      fromVersion: oldVsn,
      toVersion: newVsn,
      isUpgrade: true,
    );

    if (!result.success) {
      throw Exception('Migration failed: ${result.error}');
    }

    // 【WP5】迁移后验证（仍在事务内）：关键 invariant + quick/fk check +
    // _imboy_schema_meta 写入；失败抛出让 sqflite 回滚且版本号不推进。
    final verification = await DatabaseMigrationOrchestrator.to
        .verifyAfterMigration(
          db,
          toVersion: newVsn,
          migrationId: 'upgrade_v${oldVsn}_v$newVsn',
        );
    if (!verification.ok) {
      throw Exception(
        'Post-migration verification failed: ${verification.violations}',
      );
    }

    iPrint(
      "✅ Migration completed successfully: v${result.fromVersion} → v${result.toVersion}",
    );

    // 迁移成功后按保留策略清理快照（fire-and-forget，不阻塞启动）
    unawaited(_cleanupMigrationSnapshots(scope));

    // 验证表结构是否正确
    await _verifyTableStructure(db);
  }

  /// 【WP5】未同步 outbox 探测：降级场景存在未同步数据时阻塞迁移。
  ///
  /// v28+ 存在 channel_message_outbox / channel_publish_outbox；低版本库
  /// 无这些表（无阻塞）；读取失败必须中止降级。复用预检连接，避免重入初始化锁。
  static Future<List<String>> _unsyncedOutboxProbe(DatabaseExecutor db) async {
    final blockers = <String>[];
    for (final table in ['channel_message_outbox', 'channel_publish_outbox']) {
      final exists = await db.rawQuery(
        "SELECT name FROM sqlite_master WHERE type='table' AND name = ?",
        [table],
      );
      if (exists.isEmpty) continue;
      final count =
          (await db.rawQuery('SELECT count(*) AS c FROM $table'))
                  .first
                  .values
                  .first
              as int;
      if (count > 0) blockers.add('$table: $count unsynced rows');
    }
    return blockers;
  }

  /// 【WP5】迁移成功后的快照保留清理。
  static Future<void> _cleanupMigrationSnapshots(
    _SqliteSessionScope scope,
  ) async {
    try {
      if (kIsWeb || !_isCurrentSqliteScope(scope)) return;
      final baseDir = (await getApplicationSupportDirectory()).path;
      if (!_isCurrentSqliteScope(scope)) return;
      await DatabaseMigrationOrchestrator.to.postMigrationCleanup(
        baseDir: baseDir,
        env: scope.environment,
        uid: scope.session.uid,
      );
    } catch (e) {
      AppLogger.debug('snapshot cleanup skipped: $e');
    }
  }

  /// 验证关键表的字段是否存在
  Future<void> _verifyTableStructure(Database db) async {
    try {
      final tables = ['msg_c2c', 'msg_c2g', 'msg_c2s', 'msg_s2c'];
      for (final table in tables) {
        final result = await db.rawQuery("PRAGMA table_info($table)");
        final columns = result.map((row) => row['name'] as String).toList();

        // 检查必需字段
        final requiredColumns = ['type', 'action', 'msg_type', 'e2ee'];
        for (final col in requiredColumns) {
          if (!columns.contains(col)) {
            throw Exception('Table $table missing required column: $col');
          }
        }
        iPrint("✅ Table $table structure verified: ${columns.length} columns");
      }
    } catch (e) {
      iPrint("⚠️ Table structure verification failed: $e");
      rethrow;
    }
  }

  /// 数据库降级回调
  /// Called when downgrading database version
  ///
  /// 注意：实际的降级逻辑由 MigrationService 处理
  /// SqliteService 只负责调用 MigrationService
  ///
  /// 事务保证：onDowngrade 回调已经在 SQLite 的事务中执行（由 sqflite 自动处理）
  /// 如果迁移失败，SQLite 会自动回滚整个事务，确保数据库不会处于不一致状态
  Future<void> _onDowngrade(Database db, int oldVsn, int newVsn) async {
    iPrint("SqliteService_onDowngrade oldVsn: $oldVsn, newVsn: $newVsn");

    // 调用 MigrationService 执行降级
    // MigrationService 会自动处理备份、恢复、数据完整性检查等逻辑
    // 注意：迁移操作在当前事务中执行，失败会自动回滚
    final result = await MigrationService.to.migrate(
      db: db,
      fromVersion: oldVsn,
      toVersion: newVsn,
      isUpgrade: false,
    );

    if (!result.success) {
      throw Exception('Downgrade failed: ${result.error}');
    }

    // 【WP5】降级同样需要迁移后验证（manifest 已声明 31→30 窗口）。
    final verification = await DatabaseMigrationOrchestrator.to
        .verifyAfterMigration(
          db,
          toVersion: newVsn,
          migrationId: 'downgrade_v${oldVsn}_v$newVsn',
        );
    if (!verification.ok) {
      throw Exception(
        'Post-downgrade verification failed: ${verification.violations}',
      );
    }

    iPrint(
      "✅ Downgrade completed successfully: v${result.fromVersion} → v${result.toVersion}",
    );
  }

  /// SQL writes cannot be cancelled by Future.timeout. Keep awaiting the
  /// original write (and holding the lock) after the warning threshold, so
  /// callers receive its actual outcome and never retry a still-running write.
  Future<int> _awaitWrite(Future<int> write, String table, int timeoutMs) =>
      write.timeout(
        Duration(milliseconds: timeoutMs),
        onTimeout: () {
          AppLogger.warning(
            'SQLite write slow: table=$table; awaiting outcome',
          );
          return write;
        },
      );

  /// 插入数据；只重试已确定的锁错误。
  /// Insert data; retry only definite lock failures.
  /// - timeoutMs: 慢写告警阈值（毫秒），默认 5000ms，不取消已发起写入
  Future<int> insert(
    String table,
    Map<String, dynamic> data, {
    int retries = 3,
    int timeoutMs = 5000,
  }) async {
    final result = await _dbLock.synchronized(() async {
      for (var attempt = 0; attempt < retries; attempt++) {
        try {
          final db = await this.db;
          if (db == null) return 0;
          return await _awaitWrite(
            db.insert(
              table,
              data,
              conflictAlgorithm: ConflictAlgorithm.replace,
            ),
            table,
            timeoutMs,
          );
        } catch (e) {
          if (_isDatabaseLockedError(e) && attempt < retries - 1) {
            await Future<dynamic>.delayed(
              Duration(milliseconds: 100 * (attempt + 1)),
            );
            continue;
          }
          AppLogger.error('Insert error: table=$table, error=$e');
          rethrow;
        }
      }
      return 0;
    });

    // 清除相关缓存
    if (result > 0) {
      clearQueryCache(table);
    }

    return result;
  }

  /// 更新数据；只重试已确定的锁错误。
  /// Update data; retry only definite lock failures.
  /// - timeoutMs: 慢写告警阈值（毫秒），默认 5000ms，不取消已发起写入
  Future<int> update(
    String table,
    Map<String, Object?> values, {
    String? where,
    List<Object?>? whereArgs,
    ConflictAlgorithm? conflictAlgorithm,
    int retries = 3,
    int timeoutMs = 5000,
  }) async {
    final result = await _dbLock.synchronized(() async {
      for (var attempt = 0; attempt < retries; attempt++) {
        try {
          final db = await this.db;
          if (db == null) return 0;
          return await _awaitWrite(
            db.update(
              table,
              values,
              where: where,
              whereArgs: whereArgs,
              conflictAlgorithm: conflictAlgorithm,
            ),
            table,
            timeoutMs,
          );
        } catch (e) {
          if (_isDatabaseLockedError(e) && attempt < retries - 1) {
            await Future<dynamic>.delayed(
              Duration(milliseconds: 100 * (attempt + 1)),
            );
            continue;
          }
          AppLogger.error('Update error: table=$table, error=$e');
          rethrow;
        }
      }
      return 0;
    });

    // 清除相关缓存
    if (result > 0) {
      clearQueryCache(table);
    }

    return result;
  }

  /// 执行原始查询（带缓存和超时控制）
  /// Execute raw query (with cache and timeout control)
  ///
  /// 参数 (Parameters):
  /// - sql: SQL 查询语句
  /// - arguments: 查询参数
  /// - useCache: 是否使用缓存，默认 true
  /// - timeoutMs: 超时时间（毫秒），默认 5000ms (5秒)
  Future<List<Map<String, Object?>>> rawQuery(
    String sql, [
    List<Object?>? arguments,
    bool useCache = true,
    int timeoutMs = 5000,
    bool throwOnUnavailable = false,
  ]) async {
    final db = await this.db;
    if (db == null) {
      if (throwOnUnavailable) throw Exception('Database is unavailable');
      return [];
    }

    try {
      return await _cacheService
          .cachedQuery(db, sql, arguments: arguments, useCache: useCache)
          .timeout(
            Duration(milliseconds: timeoutMs),
            onTimeout: () {
              AppLogger.warning('SQL query timeout: $sql');
              if (throwOnUnavailable) {
                throw TimeoutException('SQL query timed out');
              }
              return []; // 超时返回空结果
            },
          );
    } catch (e) {
      AppLogger.error('SQL query error: $sql, error: $e');
      rethrow;
    }
  }

  /// 执行原始 SQL 更新语句（带重试机制）
  /// Execute raw update SQL (with retry logic).
  /// Optional [isCurrent] cancels a stale caller before SQL dispatch, including
  /// after lock/connection waits and retry delays; started SQL is not undone.
  Future<int> execute(
    String sql, [
    List<Object?>? arguments,
    int retries = 3,
    bool Function()? isCurrent,
  ]) async {
    return await _dbLock.synchronized(() async {
      for (var attempt = 0; attempt < retries; attempt++) {
        if (isCurrent != null && !isCurrent()) return 0;
        try {
          final db = await this.db;
          if (db == null || (isCurrent != null && !isCurrent())) return 0;
          return await db.rawUpdate(sql, arguments);
        } catch (e) {
          if (_isDatabaseLockedError(e) && attempt < retries - 1) {
            await Future<dynamic>.delayed(
              Duration(milliseconds: 100 * (attempt + 1)),
            );
            continue;
          }
          AppLogger.error('Execute error: $e');
          rethrow;
        }
      }
      return 0;
    });
  }

  /// 执行查询操作（带超时控制）
  /// Perform a query (with timeout control)
  ///
  /// 参数 (Parameters):
  /// - table: 表名
  /// - distinct: 是否去重
  /// - columns: 查询的列
  /// - where: WHERE 子句
  /// - whereArgs: WHERE 参数
  /// - groupBy: GROUP BY 子句
  /// - having: HAVING 子句
  /// - orderBy: ORDER BY 子句
  /// - limit: 限制返回数量
  /// - offset: 偏移量
  /// - timeoutMs: 超时时间（毫秒），默认 10000ms (10秒)
  Future<List<Map<String, dynamic>>> query(
    String table, {
    bool? distinct,
    List<String>? columns,
    String? where,
    List<Object?>? whereArgs,
    String? groupBy,
    String? having,
    String? orderBy,
    int? limit,
    int? offset,
    int timeoutMs = 10000,
  }) async {
    final db = await this.db;
    if (db == null) return [];

    try {
      return await db
          .query(
            table,
            distinct: distinct,
            columns: columns,
            where: where,
            whereArgs: whereArgs,
            groupBy: groupBy,
            having: having,
            orderBy: orderBy,
            limit: limit,
            offset: offset,
          )
          .timeout(
            Duration(milliseconds: timeoutMs),
            onTimeout: () {
              AppLogger.warning(
                'SQL query timeout: table=$table, where=$where',
              );
              return []; // 超时返回空结果
            },
          );
    } catch (e) {
      AppLogger.error('SQL query error: table=$table, error=$e');
      rethrow;
    }
  }

  /// 查询某表记录总数
  /// Count number of rows in a table
  Future<int?> count(
    String table, {
    String? where,
    List<Object?>? whereArgs,
  }) async {
    String sql = "SELECT COUNT(*) FROM $table";
    if (strNoEmpty(where)) {
      sql += " WHERE $where";
    }
    return await _scalarQuery<int>(sql, whereArgs);
  }

  /// 查询某一列的值（返回首行）
  /// Pluck a single column value from the first matched row
  Future<T?> pluck<T>(
    String column,
    String table, {
    String? where,
    List<Object?>? whereArgs,
  }) async {
    String sql = "SELECT $column FROM $table";
    if (strNoEmpty(where)) {
      sql += " WHERE $where";
    }
    final result = await _scalarQuery<T>(sql, whereArgs);
    if (result == null) return null;

    // 类型转换（适配 SQLite 类型系统）
    try {
      if (T == int) return int.tryParse(result.toString()) as T?;
      if (T == double) return double.tryParse(result.toString()) as T?;
      if (T == String) return result.toString() as T;
      if (T == Uint8List && result is List<int>) {
        return Uint8List.fromList(result) as T;
      }
    } catch (_) {
      AppLogger.debug('pluck<$T> 类型转换失败: $result');
    }

    return null;
  }

  /// 删除记录（带重试机制）
  /// Delete records (with retry logic)
  Future<int> delete(
    String table, {
    String? where,
    List<Object?>? whereArgs,
    int retries = 3,
  }) async {
    final result = await _dbLock.synchronized(() async {
      for (var attempt = 0; attempt < retries; attempt++) {
        try {
          final db = await this.db;
          if (db == null) return 0;
          return await db.delete(table, where: where, whereArgs: whereArgs);
        } catch (e) {
          if (_isDatabaseLockedError(e) && attempt < retries - 1) {
            await Future<dynamic>.delayed(
              Duration(milliseconds: 100 * (attempt + 1)),
            );
            continue;
          }
          AppLogger.error('Delete error: $e');
          rethrow;
        }
      }
      return 0;
    });

    // 清除相关缓存
    if (result > 0) {
      clearQueryCache(table);
    }

    return result;
  }

  /// 使用事务进行批处理操作
  /// Execute batch operations within a transaction
  Future<T> transaction<T>(
    Future<T> Function(Transaction txn) action, {
    bool exclusive = false,
  }) async {
    // db==null 属于基础设施未就绪/初始化失败，异常必须带上具体原因：
    // 上层（如消息处理）会把该异常打进失败日志，只写 "Database is null"
    // 无法区分启动竞态与错钥等持久性故障。
    if (exclusive) {
      // 排他事务需要全局锁
      return await _dbLock.synchronized(() async {
        final db = await this.db;
        if (db == null) {
          throw Exception(
            'Database unavailable: ${_lastDbNullReason ?? 'init 返回 null（原因未记录）'}',
          );
        }
        return await db.transaction(action);
      });
    } else {
      // 普通事务，依赖WAL模式的并发支持
      final db = await this.db;
      if (db == null) {
        throw Exception(
          'Database unavailable: ${_lastDbNullReason ?? 'init 返回 null（原因未记录）'}',
        );
      }
      return await db.transaction(action);
    }
  }

  /// 批量插入（带全局锁）
  /// Insert multiple records in batch (with global lock)
  Future<void> batchInsert(
    String table,
    List<Map<String, dynamic>> dataList, {
    int batchSize = 500,
  }) async {
    if (dataList.isEmpty) return;
    await _dbLock.synchronized(() async {
      final db = await this.db;
      if (db == null) return;
      // 分批处理，避免单次事务过大
      for (int i = 0; i < dataList.length; i += batchSize) {
        final batch = db.batch();
        final end = (i + batchSize) < dataList.length
            ? (i + batchSize)
            : dataList.length;
        for (int j = i; j < end; j++) {
          batch.insert(
            table,
            dataList[j],
            conflictAlgorithm: ConflictAlgorithm.replace,
          );
        }
        await batch.commit(noResult: true);
      }
    });
  }

  /// 判断数据库被锁定错误
  /// Check if error is 'database is locked'
  bool _isDatabaseLockedError(dynamic e) {
    final errorStr = e.toString().toLowerCase();
    return errorStr.contains('database is locked') ||
        errorStr.contains('database is closed') ||
        errorStr.contains('sqlite_locked') ||
        errorStr.contains('database is busy');
  }

  /// 清除查询缓存
  /// 当数据变更时调用，确保缓存一致性
  void clearQueryCache([String? pattern]) {
    if (pattern == null) {
      _cacheService.clearAllCache();
    } else {
      _cacheService.invalidateCache(pattern);
    }
  }

  /// 获取查询缓存统计信息
  Map<String, dynamic> getCacheStats() => _cacheService.getCacheStats();

  /// 清理过期缓存
  void cleanupExpiredCache() => _cacheService.cleanupExpiredCaches();
}
