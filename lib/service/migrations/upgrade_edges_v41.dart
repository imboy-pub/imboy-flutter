import 'package:imboy/service/migration_manifest.dart';

const kUpgradeEdgesV41 = [
  MigrationEdge(
    id: 'upgrade_v41_attachment_recovery_origin',
    fromVersion: 40,
    toVersion: 41,
    description: 'Persist the business surface that owns an upload task.',
    reversible: false,
    dataLoss: false,
    requiresResync: false,
    preconditions: ['v40 schema complete'],
    postconditions: ['Existing upload rows retain unknown origin'],
    affectedObjects: ['attachment_upload_task'],
    headerComment:
        '\n-- VERSION: 41\n-- DESC: persist attachment recovery origin\n\n',
    sql:
        'ALTER TABLE "attachment_upload_task" ADD COLUMN "recovery_origin" TEXT;\n'
        'PRAGMA user_version = 41;\n',
  ),
];
