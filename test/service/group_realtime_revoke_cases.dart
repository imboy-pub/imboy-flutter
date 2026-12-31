part of 'group_offline_revoke_http_test.dart';

void _registerRealtimeRevokeCases(
  Database Function() writer,
  Database Function() reader,
) {
  Future<bool> receiveEarlyGroupRevoke() =>
      MessageService.to.persistInboundMessage({
        ..._actionRow()..remove('offline_terminal'),
        'id': _action,
        'type': 'C2G',
      });

  Map<String, Object?> revokeContext({required bool group}) {
    final terminal = _originalRow(terminal: true);
    final body = terminal['payload'];
    final type = group ? 'C2G' : 'C2C';
    terminal
      ..remove('offline_terminal')
      ..remove('action')
      ..remove('to')
      ..addAll({
        'chat_type': type.toLowerCase(),
        if (group) 'group_id': backfillGroupId else 'to': backfillCurrentUid,
        'history_action': 'revoke',
        'accepted_at': _acceptedAt,
        'payload': {
          'id': _original,
          'type': type,
          'action': 'message_revoke_ack',
          'payload': body,
        },
      });
    return {
      'code': 0,
      'payload': {
        'context_msg_id': _original,
        'conv_key': group
            ? 'c2g:$backfillGroupId'
            : 'c2c:$backfillCurrentUid:$backfillPeerUid',
        'messages': [terminal],
      },
    };
  }

  for (final hidden in [false, true]) {
    test(hidden ? '实时群撤回保留仅为我删除状态' : '实时群撤回早于原消息时先提交已验证终态', () async {
      if (hidden) {
        await writer().transaction(
          (txn) => LocalMessageHide.record(
            txn,
            AccountLocalTaskOwner.capture().storageDigest,
            MessageRepo.c2gTable,
            _original,
            requiresPfv3: false,
          ),
        );
      }
      await _exercise(
        writer(),
        [],
        historyContextResponse: revokeContext(group: true),
        liveCheck: () async {
          expect(await reader().query(MessageRepo.c2gTable), isEmpty);
          expect(await receiveEarlyGroupRevoke(), isTrue);
          await _observeCommitted(reader(), revoked: true, deleted: hidden);
          expect(
            await MessageService.to.persistInboundMessage({
              ..._originalRow(),
              'id': _original,
              'type': 'C2G',
            }),
            isTrue,
          );
          await _observeCommitted(reader(), revoked: true, deleted: hidden);
        },
      );
    });
  }

  test('实时单聊撤回早于原消息时先提交已验证终态', () async {
    await writer().execute(backfillMsgC2cDDL);
    await writer().execute(messageFtsCreateTableSql(MessageRepo.c2cTable));
    await _exercise(
      writer(),
      [],
      historyContextResponse: revokeContext(group: false),
      historyChatType: 'c2c',
      historyPeerId: backfillPeerUid,
      liveCheck: () async {
        expect(await reader().query(MessageRepo.c2cTable), isEmpty);
        expect(
          await MessageService.to.persistInboundMessage({
            ..._actionRow()..remove('offline_terminal'),
            'id': _action,
            'type': 'C2C',
            'to': backfillCurrentUid,
          }),
          isTrue,
        );
        Future<void> expectTerminal() async {
          final row = (await reader().query(MessageRepo.c2cTable)).single;
          expect(row['id'].toString(), _original);
          expect(row['status'], IMBoyMessageStatus.peerRevoked);
          expect(row['payload'], isNot(contains(_term)));
        }

        await expectTerminal();
        expect(
          await MessageService.to.persistInboundMessage({
            ..._originalRow(),
            'id': _original,
            'type': 'C2C',
            'to': backfillCurrentUid,
          }),
          isTrue,
        );
        await expectTerminal();
      },
    );
  });

  test('旧登录代际的消息不进入当前账号的接收与确认', () async {
    await MessageService.to.processMessage(
      'C2G',
      {..._originalRow(), 'id': _original, 'type': 'C2G'},
      ownerUid: backfillCurrentUid,
      sessionGeneration: -1,
    );
    expect(await reader().query(MessageRepo.c2gTable), isEmpty);
  });

  test('等待服务端确认期间只暂缓对应原消息', () async {
    final requested = Completer<void>();
    final respond = Completer<void>();
    await _exercise(
      writer(),
      [],
      historyContextResponse: revokeContext(group: true),
      beforeHistoryResponse: () async {
        requested.complete();
        await respond.future;
      },
      liveCheck: () async {
        final revoke = receiveEarlyGroupRevoke();
        await requested.future;
        final original = MessageService.to.persistInboundMessage({
          ..._originalRow(),
          'id': _original,
          'type': 'C2G',
        });
        try {
          const other = '1817128709888509011';
          expect(
            await MessageService.to.persistInboundMessage({
              ..._originalRow(),
              'id': other,
              'msg_id': other,
              'type': 'C2G',
              'conv_seq': _actionSeq + 1,
            }),
            isTrue,
          );
          final visible = await reader().query(MessageRepo.c2gTable);
          expect(visible.map((row) => row['id'].toString()), [other]);
        } finally {
          respond.complete();
        }
        expect(await revoke, isTrue);
        expect(await original, isTrue);
        final row = (await reader().query(
          MessageRepo.c2gTable,
          where: 'id = ?',
          whereArgs: [_original],
        )).single;
        expect(row['status'], IMBoyMessageStatus.peerRevoked);
        expect(row['payload'], isNot(contains(_term)));
      },
    );
  });

  for (final alreadyRead in [false, true]) {
    test('C2C 实时撤回仅扣对应未读，重复撤回不影响下一条，首条已读=$alreadyRead', () async {
      await writer().execute(backfillMsgC2cDDL);
      await writer().execute(messageFtsCreateTableSql(MessageRepo.c2cTable));
      final repo = MessageRepo(tableName: MessageRepo.c2cTable);
      Future<void> receive(String id, int offset) async {
        expect(
          await MessageService.to.persistInboundMessage({
            ..._row(
              id: id,
              sequence: _originalSeq + offset,
              createdAt: _createdAt + offset,
              acceptedAt: _acceptedAt + offset,
            ),
            'id': id,
            'type': 'C2C',
            'to': backfillCurrentUid,
          }),
          isTrue,
        );
      }

      Future<Map<String, Object?>> conversation() async =>
          (await reader().query('conversation')).single;
      await receive(_original, 0);
      await receive(_action, 1);
      expect((await conversation())['unread_num'], 2);
      final first = (await repo.find(_original))!;
      if (alreadyRead) {
        await writer().update('conversation', {
          'unread_num': 1,
          'payload': jsonEncode({'last_read_auto_id': first.autoId}),
        });
      }
      for (var attempt = 0; attempt < 2; attempt++) {
        await MessageActions.convertMessageToRevoked(
          originalMsg: first,
          repo: repo,
          revokeUserId: backfillPeerUid,
        );
        final current = await conversation();
        expect(current['last_msg_id'].toString(), _action);
        expect(current['unread_num'], 1);
      }
      await MessageActions.convertMessageToRevoked(
        originalMsg: (await repo.find(_action))!,
        repo: repo,
        revokeUserId: backfillPeerUid,
      );
      final last = await conversation();
      expect(last['unread_num'], 0);
      if (alreadyRead) {
        expect(
          jsonDecode(last['payload'] as String)['last_read_auto_id'],
          first.autoId,
        );
      }
    });
  }

  test('重复撤回重新读取事务内状态并保留已提交终态', () async {
    expect(
      await MessageService.to.persistInboundMessage({
        ..._originalRow(),
        'id': _original,
        'type': 'C2G',
      }),
      isTrue,
    );
    final repo = MessageRepo(tableName: MessageRepo.c2gTable);
    final cached = (await repo.find(_original))!;
    await MessageActions.convertMessageToRevoked(
      originalMsg: cached,
      repo: repo,
      revokeUserId: backfillPeerUid,
    );
    final committed = (await reader().query(MessageRepo.c2gTable)).single;
    await MessageActions.convertMessageToRevoked(
      originalMsg: cached,
      repo: repo,
      revokeUserId: backfillPeerUid,
      originalText: 'later local view',
    );
    expect((await reader().query(MessageRepo.c2gTable)).single, committed);
  });

  test('实时撤回未获归档确认时保留重试且不写终态', () async {
    await _exercise(
      writer(),
      [],
      historyContextResponse: {
        'code': 404,
        'msg': 'history_context_unavailable',
      },
      liveCheck: () async {
        expect(await receiveEarlyGroupRevoke(), isFalse);
        expect(await reader().query(MessageRepo.c2gTable), isEmpty);
      },
    );
  });
}
