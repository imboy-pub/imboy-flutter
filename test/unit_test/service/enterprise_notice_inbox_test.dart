import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/service/enterprise_notice_inbox.dart';
import 'package:imboy/service/migrations/upgrade_edges_v43.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

const _notice = (id: '9007199254740993', title: 'Organization', body: 'Linked');

void main() {
  late Directory dir;
  late Database db;
  late EnterpriseNoticeInbox inbox;
  late bool valid;
  late List<String> sent;

  Future<Database> open(String owner) => databaseFactoryFfi.openDatabase(
    '${dir.path}/$owner.db',
    options: OpenDatabaseOptions(
      version: 43,
      onCreate: (db, _) async {
        for (final sql in kUpgradeEdgesV43.single.sqlStatements) {
          await db.execute(sql);
        }
      },
    ),
  );

  void requireCurrent() {
    if (!valid) throw StateError('stale session');
  }

  Future<void> reopen(String owner) async {
    await db.close();
    db = await open(owner);
    inbox = EnterpriseNoticeInbox(db, requireCurrent);
  }

  Future<void> send(List<String> ids) async => sent.addAll(ids);
  Future<List<EnterpriseNotice>> empty() async => [];

  setUpAll(sqfliteFfiInit);
  setUp(() async {
    dir = await Directory.systemTemp.createTemp('enterprise-notice-');
    db = await open('owner');
    valid = true;
    sent = [];
    inbox = EnterpriseNoticeInbox(db, requireCurrent);
  });
  tearDown(() async {
    await db.close();
    await dir.delete(recursive: true);
  });

  test(
    'presentation throws after durable commit, then reopens offline',
    () async {
      await expectLater(
        inbox.deliver(
          (notice) async => throw StateError('presentation failed'),
          fetch: () async => [_notice, _notice],
          sendConfirmation: send,
        ),
        throwsStateError,
      );
      expect(sent, isEmpty);
      await reopen('owner');
      final recovered = <EnterpriseNotice>[];
      await inbox.deliver(
        (notice) async {
          recovered.add(notice);
          return false;
        },
        fetch: () async => throw StateError('offline'),
        sendConfirmation: send,
      );
      expect(recovered, [_notice]);
      expect(sent, isEmpty);
    },
  );

  test('ack survives connection loss; replay never displays again', () async {
    await expectLater(
      inbox.deliver(
        (notice) async {
          await inbox.acknowledge(notice.id);
          return true;
        },
        fetch: () async => [_notice],
        sendConfirmation: (ids) async {
          await send(ids);
          throw StateError('response lost');
        },
      ),
      throwsStateError,
    );
    await reopen('owner');
    Future<bool> unexpected(EnterpriseNotice notice) async =>
        throw StateError('already confirmed');
    await inbox.deliver(
      unexpected,
      fetch: () async => [_notice],
      sendConfirmation: send,
    );
    await inbox.deliver(
      unexpected,
      fetch: () async => [_notice],
      sendConfirmation: send,
    );
    expect(sent, [_notice.id, _notice.id]);
  });

  test('stale response cannot write during account switch', () async {
    final started = Completer<void>();
    final result = Completer<List<EnterpriseNotice>>();
    final delivery = inbox.deliver(
      (_) async => fail('stale dialog'),
      fetch: () {
        started.complete();
        return result.future;
      },
      sendConfirmation: send,
    );
    await started.future;
    valid = false;
    result.complete([_notice]);
    await expectLater(delivery, throwsStateError);
    expect(await db.query('enterprise_notice_inbox'), isEmpty);
    await reopen('other');
    valid = true;
    await inbox.deliver(
      (_) async => fail('cross-account dialog'),
      fetch: empty,
      sendConfirmation: send,
    );
    expect(sent, isEmpty);
  });

  test('each device retains its own pending presentation', () async {
    final secondDb = await open('second-device');
    addTearDown(secondDb.close);
    final secondDevice = EnterpriseNoticeInbox(secondDb, requireCurrent);
    Future<List<EnterpriseNotice>> fetch() async =>
        sent.isEmpty ? [_notice] : [];
    await secondDevice.deliver(
      (_) async => false,
      fetch: fetch,
      sendConfirmation: send,
    );
    await inbox.deliver(
      (notice) async {
        await inbox.acknowledge(notice.id);
        return true;
      },
      fetch: fetch,
      sendConfirmation: send,
    );
    final displayed = <EnterpriseNotice>[];
    await secondDevice.deliver(
      (notice) async {
        displayed.add(notice);
        return false;
      },
      fetch: fetch,
      sendConfirmation: send,
    );
    expect(displayed, [_notice]);
    expect(sent, [_notice.id]);
  });

  test('fetches the next page after explicitly confirming the first', () async {
    final notices = [
      for (var index = 0; index < 23; index++)
        (id: '${index + 1}', title: _notice.title, body: _notice.body),
    ];
    final displayed = <EnterpriseNotice>[];
    await inbox.deliver(
      (notice) async {
        displayed.add(notice);
        await inbox.acknowledge(notice.id);
        return true;
      },
      fetch: () async => notices.skip(sent.length).take(20).toList(),
      sendConfirmation: send,
    );
    expect(displayed, notices);
    expect(sent, notices.map((notice) => notice.id));
  });

  test(
    'dismissal and failed local write leave notification recoverable',
    () async {
      await inbox.deliver(
        (_) async => false,
        fetch: () async => [_notice],
        sendConfirmation: send,
      );
      await db.execute(
        '''CREATE TRIGGER reject_notice_ack BEFORE UPDATE
      ON enterprise_notice_inbox BEGIN SELECT RAISE(ABORT, 'fixture failure'); END''',
      );
      await expectLater(
        inbox.deliver(
          (notice) async {
            await inbox.acknowledge(notice.id);
            return true;
          },
          fetch: empty,
          sendConfirmation: send,
        ),
        throwsA(isA<DatabaseException>()),
      );
      expect(sent, isEmpty);
      await reopen('owner');
      final displayed = <EnterpriseNotice>[];
      await inbox.deliver(
        (notice) async {
          displayed.add(notice);
          return false;
        },
        fetch: empty,
        sendConfirmation: send,
      );
      expect(displayed, [_notice]);
      expect(sent, isEmpty);
    },
  );
}
