library;

import 'package:imboy/service/migration_manifest.dart';

/// v42 配对降级边（与 v40 惯例一致：reversible upgrade 必须有显式
/// downgrade 边）。DROP TABLE 只丢 L4 影子水位（派生态，可重投影），
/// legacy 毫秒游标权威不受影响。
final kDowngradeEdgesV42 = [
  MigrationEdge(
    id: 'downgrade_v42_device_sync_cursor',
    fromVersion: 42,
    toVersion: 41,
    description: 'Drop the device sync cursor shadow table.',
    reversible: false,
    dataLoss: false,
    requiresResync: false,
    preconditions: ['v42 schema complete'],
    postconditions: [
      'device_sync_cursor is removed; message and preference rows are unchanged',
      'Legacy millisecond cursors remain authoritative',
    ],
    affectedObjects: ['device_sync_cursor'],
    headerComment: '\n-- VERSION: 42\n-- DESC: drop L4 device sync cursor shadow table\n\n',
    sql:
        'DROP TABLE IF EXISTS device_sync_cursor;\nPRAGMA user_version = 41;\n',
  ),
];
