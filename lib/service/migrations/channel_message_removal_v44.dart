import 'package:imboy/service/migration_manifest.dart';

const channelMessageRemovalTable = 'channel_message_removal';
const _guard = 'channel_message_removed_insert_guard';

final kChannelMessageRemovalUpgradeV44 = MigrationEdge(
  id: 'upgrade_v45_channel_message_removal',
  fromVersion: 44,
  toVersion: 45,
  description:
      'Prevent late channel publications from reviving removed messages.',
  reversible: true,
  dataLoss: false,
  requiresResync: false,
  preconditions: ['v44 schema complete'],
  postconditions: ['Channel message removals survive out-of-order replay'],
  affectedObjects: [channelMessageRemovalTable, _guard],
  headerComment: '\n-- VERSION: 45\n-- DESC: channel message removals\n',
  sql:
      '''
CREATE TABLE $channelMessageRemovalTable (
  channel_id TEXT NOT NULL,
  message_id TEXT NOT NULL,
  PRIMARY KEY (channel_id, message_id)
);
CREATE TRIGGER $_guard BEFORE INSERT ON channel_message
WHEN EXISTS (
  SELECT 1 FROM $channelMessageRemovalTable
  WHERE channel_id = CAST(NEW.channel_id AS TEXT)
    AND message_id = CAST(NEW.id AS TEXT)
)
BEGIN SELECT RAISE(IGNORE); END;
PRAGMA user_version = 45;
''',
);

final kChannelMessageRemovalDowngradeV44 = MigrationEdge(
  id: 'downgrade_v45_channel_message_removal',
  fromVersion: 45,
  toVersion: 44,
  description: 'Remove the local channel replay guard.',
  reversible: false,
  dataLoss: true,
  requiresResync: true,
  preconditions: ['v45 schema complete'],
  postconditions: ['Channel message removal markers are discarded'],
  affectedObjects: [channelMessageRemovalTable, _guard],
  headerComment: '\n-- VERSION: 45\n-- DESC: drop channel message removals\n',
  sql:
      '''
DROP TRIGGER $_guard;
DROP TABLE $channelMessageRemovalTable;
PRAGMA user_version = 44;
''',
);
