library;

import 'package:imboy/service/migration_manifest.dart';
import 'package:imboy/service/device_sync/device_sync_cursor_store.dart';

/// v42：注册 L4 设备游标影子表（M08A 激活卡）。
///
/// SQL 与 DeviceSyncCursorStore 的 canonical DDL（deviceSyncCursorDdl）
/// 单一真源同文——休眠机卡片（GAP-1）交付 DDL，本卡（接线）把它登记进
/// 迁移清单，落实 expand-then-contract 部署序（C-04 冻结 §7：迁移先于
/// release 启动 → 契约一发出全链已在）。
///
/// 可逆性与 v40 惯例对齐（reversible:true + 配对 downgrade 边）：降级
/// DROP TABLE 只丢弃 L4 影子水位（可由 devack 流确定性重投影/重新引导
/// 的派生态），legacy 毫秒游标（Keys.offlineCursor*）始终权威，零用户
/// 数据损失、无需服务端重同步。
final kUpgradeEdgesV42 = [
  MigrationEdge(
    id: 'upgrade_v42_device_sync_cursor',
    fromVersion: 41,
    toVersion: 42,
    description: 'Register the L4 device sync cursor shadow table.',
    reversible: true,
    dataLoss: false,
    requiresResync: false,
    preconditions: ['v41 schema complete'],
    postconditions: [
      'device_sync_cursor exists with the canonical three-watermark DDL',
      'Rows are keyed by (env, uid, did, partition_key)',
    ],
    affectedObjects: ['device_sync_cursor'],
    headerComment: '\n-- VERSION: 42\n-- DESC: L4 device sync cursor shadow table (M08A)\n\n',
    sql: '$deviceSyncCursorDdl;\nPRAGMA user_version = 42;\n',
  ),
];
