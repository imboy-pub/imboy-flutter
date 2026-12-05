part of 'attachment_upload_task_recovery_test.dart';

void _registerChatAttachmentRecoveryTests(
  AttachmentUploadTaskRepo Function() repository,
  _MemKeyStore Function() keyStore,
  _Fakes Function() fakes,
) {
  _registerDeniedGroupRecoveryTrayTests(repository);

  for (final (isGroup, legacy) in [
    (false, false),
    (false, true),
    (true, false),
    (true, true),
  ]) {
    final scope = isGroup ? 'group' : 'c2c';
    final type = isGroup ? 'C2G' : 'C2C';
    final uk3 = '${type}_101_202';
    final table = 'msg_${type.toLowerCase()}';
    test(
      'chat recovery ($type) (legacy=$legacy) waits for explicit send and preserves the journal identity',
      () async {
        final repo = repository();
        final db = (await SqliteService.to.db)!;
        await _createMessageOutboxTables(db, table: table);
        final f = fakes();
        final bytes = _testBytes();
        const anchor = 'explicit-c2c-anchor';
        const id = 'explicit-c2c-task';
        final handler = ChatAttachmentHandler(
          peerId: _uidB,
          conversationUk3: uk3,
          type: type,
          currentUserOverride: const User(id: _uidA),
          onMessageCreated: (_) async => true,
        );
        final intent = handler.pendingMessageIntent(
          anchor,
          'image',
          size: bytes.length,
        );
        if (legacy) intent.remove('requires_recovery_confirmation');
        final origin = chatRecoveryOrigin(scope, intent);
        expect(origin == null, legacy);
        ResumableAttachmentUploader newUploader() =>
            ResumableAttachmentUploader(
              repo: repo,
              keyStore: keyStore(),
              encrypt: isGroup,
              sessionGuard: (_) => true,
              cacheDirectory: _uploadCache,
              cacheWriter: (write, _) => write(),
            );
        final started = newUploader().upload(
          idempotencyKey: id,
          userId: _uidA,
          bytes: bytes,
          fileName: 'explicit.png',
          mime: 'image/png',
          bindingHashHex: isGroup ? _binding : '',
          scope: scope,
          scopeRef: isGroup ? _uidB : 'c2c:101:202',
          anchorMsgId: anchor,
          messageIntent: intent,
          recoveryOrigin: origin,
          prepareOnly: !isGroup,
          presignFn: f.presign,
          putFn: f.put,
          confirmFn: f.confirm,
          checkpoint: (event) async {
            if (isGroup && event.stage == UploadCheckpointStage.sealed) {
              throw _KillSignal('sealed before PUT');
            }
          },
        );
        if (isGroup) {
          await expectLater(started, throwsA(isA<_KillSignal>()));
          expect(f.presignCalls, hasLength(1));
        } else {
          await started;
        }
        final uploader = newUploader();
        final previousPresigns = f.presignCalls.length;
        final task = (await repo.listRecoveryRequired(_uidA)).single;
        expect(task.id, id);
        expect(task.plainSize, bytes.length);
        expect(task.plainSha256, sha256.convert(bytes).toString());
        expect(await repo.listRecoveryRequired(_uidB), isEmpty);
        expect(
          await uploader.resumeAll(
            _uidA,
            presignFn: f.presign,
            putFn: f.put,
            confirmFn: f.confirm,
          ),
          isEmpty,
        );
        expect(f.presignCalls, hasLength(previousPresigns));
        expect(f.putBodies, isEmpty);
        expect(f.confirmBodies, isEmpty);
        expect(
          await uploader.resumeAll(
            _uidA,
            anchorMsgId: anchor,
            explicitChat: true,
            presignFn: f.presign,
            putFn: f.put,
            confirmFn: f.confirm,
          ),
          [f.objectKey],
        );
        final resumed = (await repo.find(id))!;
        if (isGroup) {
          expect(resumed.cipher, AttachmentDescriptor.supportedCipher);
          expect(resumed.bindingHash, _binding);
          expect(resumed.objectKey, task.objectKey);
          expect(resumed.ciphertextSha256, task.ciphertextSha256);
          expect(
            resumed.ciphertextSha256,
            sha256.convert(f.putBodies.single).toString(),
          );
          expect(f.putBodies.single, isNot(bytes));
        } else {
          expect(f.putBodies.single, bytes);
        }
        expect(await db.query(table), isEmpty);
        expect((await repo.listRecoveryRequired(_uidA)).single.id, id);
        if (isGroup) {
          var checks = 0;
          var muteAfter = 0;
          final native = ChatAttachmentHandler(
            peerId: _uidB,
            conversationUk3: uk3,
            type: type,
            onMessageCreated: (_) async => true,
            isMutedCheck: () => ++checks > muteAfter,
          );
          expect(
            await native.submitRecoveredUpload(anchor),
            RecoveredChatSendOutcome.permissionDenied,
          );
          expect(await db.query(table), isEmpty);
          checks = 0;
          muteAfter = 2;
          await expectLater(
            native.submitRecoveredUpload(anchor),
            throwsStateError,
          );
          expect(checks, 3);
          expect(await db.query(table), isEmpty);
          expect(MessageRetry.instance.getRetryInfo(anchor), isNull);
          final persistedMute = ChatAttachmentHandler(
            peerId: _uidB,
            conversationUk3: uk3,
            type: type,
            onMessageCreated: (_) async => true,
            isMutedCheck: () => false,
            checkRecoveredGroupSend: () async => false,
          );
          expect(
            await persistedMute.submitRecoveredUpload(anchor),
            RecoveredChatSendOutcome.permissionDenied,
          );
          expect(await db.query(table), isEmpty);
          expect(MessageRetry.instance.getRetryInfo(anchor), isNull);
          for (final revocation in [
            GroupMemberUpdateEvent(
              groupId: _uidB,
              userId: _uidA,
              changeType: 'leave',
            ),
            GroupMemberUpdateEvent(
              groupId: _uidB,
              userId: _uidA,
              changeType: 'kick',
            ),
            GroupMemberUpdateEvent(
              groupId: _uidB,
              userId: '200',
              changeType: 'dissolve',
            ),
          ]) {
            final permission = GroupUploadRecoveryMembership(_uidB, _uidA);
            addTearDown(permission.dispose);
            AppEventBus.fire(
              GroupMemberUpdateEvent(
                groupId: _uidB,
                userId: '200',
                changeType: 'leave',
              ),
            );
            await Future<void>.delayed(Duration.zero);
            permission.requireCurrent();
            AppEventBus.fire(revocation);
            AppEventBus.fire(
              GroupMemberUpdateEvent(
                groupId: _uidB,
                userId: _uidA,
                changeType: 'join',
              ),
            );
            await Future<void>.delayed(Duration.zero);
            final allowed = ChatAttachmentHandler(
              peerId: _uidB,
              conversationUk3: uk3,
              type: type,
              onMessageCreated: (_) async => true,
            );
            await expectLater(
              allowed.submitRecoveredUpload(
                anchor,
                checkTarget: permission.requireCurrent,
              ),
              throwsStateError,
            );
            expect(await db.query(table), isEmpty);
            expect(MessageRetry.instance.getRetryInfo(anchor), isNull);
          }
        }
        final prepared = <String>[];
        Future<MessageModel> prepare(
          Map<String, dynamic> saved,
          Message message,
        ) async {
          prepared.add(message.id);
          return MessageModel(
            message.id,
            autoId: 0,
            type: type,
            status: IMBoyMessageStatus.sending,
            fromId: 101,
            toId: 202,
            payload: '',
            e2ee: {'protocol': isGroup ? 'megolm' : 'olm', 'meta_version': 3},
            isAuthor: 1,
            conversationUk3: uk3,
            msgType: 'image',
            createdAt: DateTime.now().millisecondsSinceEpoch,
          );
        }

        if (isGroup) {
          var canSend = true;
          final fenced = ResumableAttachmentUploader(
            repo: repo,
            keyStore: keyStore(),
            sessionGuard: (_) => true,
            requireCurrent: () {
              if (!canSend) {
                throw StateError('muted during message preparation');
              }
            },
          );
          await fenced.recoverBusinessOutbox(
            _uidA,
            anchorMsgId: anchor,
            explicitChat: true,
            prepareMessage: (saved, message) async {
              final model = await prepare(saved, message);
              canSend = false;
              return model;
            },
            notifyRetry: (_, _) => fail('muted upload entered dispatch'),
          );
          expect(canSend, isFalse);
          expect(await db.query(table), isEmpty);
          prepared.clear();
        }
        if (isGroup) {
          for (final allowedCalls in [0, 1]) {
            var checks = 0;
            await uploader.recoverBusinessOutbox(
              _uidA,
              anchorMsgId: anchor,
              explicitChat: true,
              verifyGroupSend: () async => ++checks <= allowedCalls,
              prepareMessage: prepare,
              notifyRetry: (_, _) => fail('remote denial entered dispatch'),
            );
            expect(checks, allowedCalls + 1);
            expect(prepared, allowedCalls == 0 ? isEmpty : [anchor]);
            expect(await db.query(table), isEmpty);
            prepared.clear();
          }
        }
        await uploader.recoverBusinessOutbox(_uidA, prepareMessage: prepare);
        expect(prepared, isEmpty);
        expect(await db.rawQuery('SELECT id FROM $table'), isEmpty);
        for (var i = 0; i < 2; i++) {
          await uploader.recoverBusinessOutbox(
            _uidA,
            anchorMsgId: anchor,
            explicitChat: true,
            prepareMessage: prepare,
            notifyEcho: (_) {},
            notifyRetry: (_, _) {},
          );
        }
        expect(prepared, [anchor]);
        expect(await db.rawQuery('SELECT id FROM $table'), [
          {'id': anchor},
        ]);
        expect(await repo.listRecoveryRequired(_uidA), isEmpty);
        if (isGroup) {
          final saved = (await repo.find(id))!.businessIntent!;
          final intent = jsonDecode(saved) as Map<String, dynamic>;
          final dispatches = <String>[];
          for (final state in ['outbox_ready', 'dispatch_reserved_v2']) {
            await repo.saveBusinessIntent(
              anchor,
              _uidA,
              jsonEncode({...intent, 'state': state}),
            );
            final denied = await uploader.submitSelectedChatAttachment(
              _uidA,
              anchor,
              uk3,
              verifyGroupSend: () async => false,
              notifyRetry: (anchor, _) => dispatches.add(anchor),
            );
            expect(denied, RecoveredChatSendOutcome.permissionDenied);
            expect(denied.canPresent, isFalse);
            expect(dispatches, isEmpty);
            expect(
              (jsonDecode((await repo.find(id))!.businessIntent!)
                  as Map)['state'],
              state,
            );
          }
          final approved = await uploader.submitSelectedChatAttachment(
            _uidA,
            anchor,
            uk3,
            verifyGroupSend: () async => true,
            notifyRetry: (anchor, _) => dispatches.add(anchor),
          );
          expect(approved, RecoveredChatSendOutcome.scheduled);
          expect(dispatches, [anchor]);
          await repo.saveBusinessIntent(
            anchor,
            _uidA,
            jsonEncode({...intent, 'state': 'committed'}),
          );
          final committed = await uploader.submitSelectedChatAttachment(
            _uidA,
            anchor,
            uk3,
            verifyGroupSend: () async =>
                fail('committed is independent of permissions'),
            notifyRetry: (_, _) => fail('committed must not dispatch'),
          );
          expect(committed, RecoveredChatSendOutcome.committed);
          await repo.saveBusinessIntent(anchor, _uidA, saved);
        }
        if (legacy) {
          final current = (await repo.find(id))!;
          final saved =
              jsonDecode(current.businessIntent!) as Map<String, dynamic>
                ..remove(AttachmentUploadTask.legacyDirectSendApproval);
          final generated = <String>[];
          for (final stage in [
            'outbox_ready',
            'dispatch_reserved_v2',
            'commit_unknown',
          ]) {
            await repo.saveBusinessIntent(
              anchor,
              _uidA,
              jsonEncode({...saved, 'state': stage}),
            );
            const currentSession = true;
            await uploader.recoverBusinessOutbox(
              _uidA,
              notifyRetry: (id, _) => generated.add(id),
            );
            expect(generated, isEmpty);
            expect(
              await repo.claimOutboxDispatch(
                anchor,
                _uidA,
                isCurrent: () => currentSession,
              ),
              isFalse,
            );
            expect(
              await repo.beginOutboxSend(
                anchor,
                _uidA,
                isCurrent: () => currentSession,
              ),
              isFalse,
            );
            if (stage == 'commit_unknown') {
              expect(
                await repo.authorizeLegacyChatOutbox(
                  anchor,
                  _uidA,
                  _uidB,
                  isCurrent: () => currentSession,
                ),
                isFalse,
              );
            }
          }
          await repo.saveBusinessIntent(
            anchor,
            _uidA,
            jsonEncode({...saved, 'state': 'dispatch_reserved_v2'}),
          );
          expect(
            await repo.authorizeLegacyChatOutbox(
              anchor,
              _uidA,
              '999',
              isCurrent: () => true,
            ),
            isFalse,
          );
          final reply = {
            'state': 'unknown',
            'chat_type': type.toLowerCase(),
            'peer_id': _uidB,
            'message_id': anchor,
          };
          await uploader.recoverBusinessOutbox(
            _uidA,
            anchorMsgId: anchor,
            explicitChat: true,
            resultApi: _ResultApi({...reply, 'peer_id': '999'}),
            notifyRetry: (id, _) => generated.add(id),
          );
          expect(generated, isEmpty);
          final resultApi = _ResultApi(reply);
          await uploader.recoverBusinessOutbox(
            _uidA,
            anchorMsgId: anchor,
            explicitChat: true,
            resultApi: resultApi,
            notifyRetry: (id, _) => generated.add(id),
          );
          expect(resultApi.queries.single['message_id'], anchor);
          expect(generated, [anchor]);
          expect(
            await repo.claimOutboxDispatch(
              anchor,
              _uidA,
              isCurrent: () => true,
            ),
            isTrue,
          );
          expect(
            await repo.beginOutboxSend(anchor, _uidA, isCurrent: () => true),
            isTrue,
          );
          expect(
            await repo.beginOutboxSend(anchor, _uidA, isCurrent: () => true),
            isFalse,
          );
          expect(await db.rawQuery('SELECT id FROM $table'), [
            {'id': anchor},
          ]);
        }
      },
    );
  }
}

void _registerDeniedGroupRecoveryTrayTests(
  AttachmentUploadTaskRepo Function() repository,
) {
  for (final stage in ['outbox_ready', 'dispatch_reserved_v2']) {
    testWidgets('denied recovered group $stage stays in the Web tray', (
      tester,
    ) async {
      final anchor = 'group-tray-denied-$stage';
      const uk3 = 'C2G_101_202';
      const name = 'sealed-recovery-fixture.png';
      final api = _GroupRecoveryDeniedAdapter();
      final originalAdapter = app_http.HttpClient.adapterForTest;
      app_http.HttpClient.adapterForTest = api;
      final messenger =
          TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
      const secure = MethodChannel(
        'plugins.it_nomads.com/flutter_secure_storage',
      );
      messenger.setMockMethodCallHandler(
        secure,
        (call) async =>
            call.method == 'read' &&
                (call.arguments as Map)['key'] == 'secure_token'
            ? 'e30.eyJleHAiOjQxMDI0NDQ4MDB9.signature'
            : null,
      );
      addTearDown(() {
        app_http.HttpClient.adapterForTest = originalAdapter;
        messenger.setMockMethodCallHandler(secure, null);
      });
      late AttachmentUploadTask task;
      late MessageRetry retries;
      await tester.runAsync(() async {
        await StorageService.to.setString(
          Keys.currentUser,
          jsonEncode({'uid': _uidA, 'nickname': 'fixture'}),
        );
        final db = (await SqliteService.to.db)!;
        for (final table in ['msg_c2c', 'msg_c2g', 'msg_c2s']) {
          await _createMessageOutboxTables(db, table: table);
        }
        retries = MessageRetry.instance;
        await retries.debugWaitForIdle();
        addTearDown(retries.dispose);
        await db.execute(
          'CREATE TABLE conversation (id INTEGER PRIMARY KEY, user_id TEXT, peer_id TEXT, avatar TEXT, title TEXT, subtitle TEXT, region TEXT, sign TEXT, last_time INTEGER, last_msg_id TEXT, last_msg_status INTEGER, unread_num INTEGER, mention_unread INTEGER, is_muted INTEGER, payload TEXT, type TEXT, msg_type TEXT, is_show INTEGER)',
        );
        await db.insert('conversation', {
          'id': 1,
          'user_id': _uidA,
          'peer_id': _uidB,
          'type': 'C2G',
          'last_msg_id': 'old-accepted-message',
          'last_time': 1700000001000,
        });
        await db.insert('msg_c2g', {
          'id': anchor,
          'type': 'C2G',
          'from_id': 101,
          'to_id': 202,
          'payload': jsonEncode({
            'name': name,
            'uri': 'fixture/image.png',
            'size': 42,
            'width': 2,
            'height': 2,
          }),
          'created_at': 1700000002000,
          'is_author': 1,
          'status': 10,
          'conversation_uk3': uk3,
          'msg_type': 'image',
        });
        final owner = AccountLocalTaskOwner.capture();
        await db.insert('attachment_upload_task', {
          'id': 'group-tray-id',
          'user_id': _uidA,
          'scope': 'group',
          'scope_ref': _uidB,
          'file_name': name,
          'mime': 'image/png',
          'plain_size': 42,
          'plain_sha256': _binding,
          'anchor_msg_id': anchor,
          'stage': AttachmentUploadStage.confirmed.value,
          'upload_path': BrowserUploadMaterial.pending(
            owner.storageDigest,
            'group-tray-id',
          ),
          'recovery_origin': const AttachmentRecoveryOrigin(
            AttachmentRecoverySurface.groupChat,
          ).encode(),
          'business_intent': jsonEncode({
            'state': stage,
            'message_id': anchor,
            'author_id': _uidA,
            'peer_id': _uidB,
            'chat_type': 'c2g',
            'conversation_uk3': uk3,
            'expected_objects': 1,
            'message_template': {'name': name},
          }),
          'created_at': 1,
          'updated_at': 1,
        });
        task = (await repository().find('group-tray-id'))!;
      });
      final echoes = <Message>[];
      final observer = AppEventBus.on<DataWrapperEvent<dynamic>>().listen((
        event,
      ) {
        final message = event.data;
        if (message is Message && message.id == anchor) echoes.add(message);
      });
      addTearDown(observer.cancel);
      final focus = FocusNode();
      addTearDown(focus.dispose);
      final key = GlobalKey();
      await tester.pumpWidget(
        TranslationProvider(
          child: MaterialApp(
            home: Scaffold(
              body: WebAttachmentInput(
                key: key,
                selection: const ChatSelection(peerId: _uidB, chatType: 'C2G'),
                currentUserId: _uidA,
                isCurrent: () => true,
                inputFocus: focus,
                regionKey: GlobalKey(),
              ),
            ),
          ),
        ),
      );
      Future<void> settleIo() async {
        for (var attempt = 0; attempt < 25; attempt++) {
          await tester.runAsync(
            () => Future<void>.delayed(const Duration(milliseconds: 10)),
          );
          await tester.pump(const Duration(milliseconds: 20));
        }
      }

      await settleIo();
      final dynamic state = key.currentState;
      expect(state.restoreUploadForTest(task), isTrue);
      await tester.pump();
      await tester.runAsync(() => tester.tap(find.text(t.common.retry)));
      await settleIo();
      expect(find.byType(AlertDialog), findsOneWidget);
      final confirm = find.descendant(
        of: find.byType(AlertDialog),
        matching: find.widgetWithText(TextButton, t.common.buttonSend),
      );
      await tester.runAsync(() => tester.tap(confirm));
      await settleIo();
      expect(api.permissionReads, 1);
      expect(find.textContaining(name), findsOneWidget);
      expect(find.text(t.common.retry), findsOneWidget);
      await tester.runAsync(() async {
        final db = (await SqliteService.to.db)!;
        expect(
          (await db.query('conversation')).single['last_msg_id'],
          'old-accepted-message',
        );
        expect((await db.query('msg_c2g')).single['id'], anchor);
      });
      expect(echoes, isEmpty);
      expect(retries.getRetryInfo(anchor), isNull);
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.runAsync(retries.debugWaitForIdle);
    });
  }
}

class _GroupRecoveryDeniedAdapter implements HttpClientAdapter {
  var permissionReads = 0;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    expect(options.path, API.groupDetail);
    expect(options.queryParameters, {
      'gid': _uidB,
      'include_send_permission': '1',
    });
    permissionReads++;
    return ResponseBody.fromString(
      '{"code":0,"payload":{"id":202,"send_permission":{"send_allowed":false,"gid":202,"self_uid":101}}}',
      200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}
