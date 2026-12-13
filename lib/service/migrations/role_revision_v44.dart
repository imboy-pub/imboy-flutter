import 'package:imboy/service/migration_manifest.dart';

const channelRoleRevisionTable = 'channel_role_revision';

final kChannelRoleUpgradeV44 = MigrationEdge(
  id: 'upgrade_v44_channel_role_revision',
  fromVersion: 43,
  toVersion: 44,
  description: 'Persist channel role replay revisions.',
  reversible: true,
  dataLoss: false,
  requiresResync: false,
  preconditions: ['v43 schema complete'],
  postconditions: [
    'Channel role replay revisions are stored per local account',
  ],
  affectedObjects: [channelRoleRevisionTable],
  headerComment: '\n-- VERSION: 44\n-- DESC: channel role revision\n',
  sql:
      '''
CREATE TABLE $channelRoleRevisionTable (
  channel_id TEXT PRIMARY KEY,
  revision TEXT NOT NULL
);
PRAGMA user_version = 44;
''',
);

final kChannelRoleDowngradeV44 = MigrationEdge(
  id: 'downgrade_v44_channel_role_revision',
  fromVersion: 44,
  toVersion: 43,
  description: 'Drop the channel role replay revision watermark.',
  reversible: false,
  dataLoss: false,
  requiresResync: false,
  preconditions: ['v44 schema complete'],
  postconditions: ['Existing channel and message records are preserved'],
  affectedObjects: [channelRoleRevisionTable],
  headerComment: '\n-- VERSION: 44\n-- DESC: drop channel role revision\n',
  sql: 'DROP TABLE $channelRoleRevisionTable;\nPRAGMA user_version = 43;\n',
);
