import 'package:imboy/service/migration_manifest.dart';

const kUpgradeEdgesV43 = [
  MigrationEdge(
    id: 'upgrade_v43_enterprise_notice_inbox',
    fromVersion: 42,
    toVersion: 43,
    description: 'Persist enterprise notices and pending read confirmations.',
    reversible: false,
    dataLoss: false,
    requiresResync: false,
    preconditions: ['v42 schema complete'],
    postconditions: ['Enterprise notices have a unique textual ID'],
    affectedObjects: ['enterprise_notice_inbox'],
    headerComment: '\n-- VERSION: 43\n-- DESC: enterprise notice inbox\n\n',
    sql: '''CREATE TABLE enterprise_notice_inbox (
  id TEXT NOT NULL PRIMARY KEY,
  title TEXT NOT NULL,
  body TEXT NOT NULL,
  state INTEGER NOT NULL DEFAULT 0 CHECK (state IN (0, 1, 2))
);
PRAGMA user_version = 43;
''',
  ),
];
