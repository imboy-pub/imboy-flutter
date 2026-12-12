import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart' show MethodChannel, PlatformException;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_secure_storage_platform_interface/flutter_secure_storage_platform_interface.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:imboy/app_core/feature_flags/app_feature_registry.dart';
import 'package:imboy/component/http/http_client.dart';
import 'package:imboy/component/ui/app_loading.dart';
import 'package:imboy/config/const.dart';
import 'package:imboy/config/init.dart';
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/service/message_offline.dart';
import 'package:imboy/service/message.dart';
import 'package:imboy/service/channel_service.dart';
import 'package:imboy/service/message_s2c.dart';
import 'package:imboy/service/sqlite.dart';
import 'package:imboy/service/storage.dart';
import 'package:imboy/store/repository/message_repo_sqlite.dart';
import 'package:imboy/store/model/message_model.dart';
import 'package:imboy/store/repository/user_repo_local.dart';

import '../../fixtures/sqlite_migration/migration_inventory.dart';
import '../../fixtures/sqlite_migration/sqlite_migration_fixtures.dart';

class _PagedAdapter implements HttpClientAdapter {
  final acknowledged = <String>{};
  final cursors = <int>[];
  bool stall = false;
  bool c2gMode = false;
  bool tiedTimestamps = false;
  bool walMode = false;
  bool channelRecoveryMode = false;
  bool channelAvailable = false;
  bool s2cInboxUnavailable = false;
  bool c2gInboxUnavailable = false;
  bool deferGroupLeave = false;
  bool walDeleteMode = false;
  bool walDeleteRetryRequired = false;
  final deleteCursors = <String>[];
  static final deleteId = 's2cdel:${List.filled(64, 'A').join()}';
  bool walMutationMode = false;
  bool walReadMode = false;
  bool embeddedReadSource = false;
  bool mutationSourceAvailable = false;
  final mutationCursors = <String>[];
  static final mutationId = 'c2cmut:${List.filled(64, 'B').join()}';
  static const mutationSourceId = '116837000000000141';
  int nextOfflineFailures = 0;
  int channelReads = 0;
  final walCursors = <String>[];

  final groupCursors = <String?>[];
  String? rejectAckId;
  void Function()? onTwentiethAck;
  Completer<void>? finalAckObserved;
  Completer<void>? releaseFinalAck;
  Future<void> Function()? afterAck;
  void Function()? afterPull;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    if (options.path == API.msgOfflineAck) {
      final ids = (options.data['msg_ids'] as List).cast<String>();
      if (rejectAckId != null && ids.contains(rejectAckId)) {
        rejectAckId = null;
        return response({'code': 1, 'payload': <String, dynamic>{}});
      }
      acknowledged.addAll(ids);
      await afterAck?.call();
      if (acknowledged.length == 20) onTwentiethAck?.call();
      if (acknowledged.length == 23 && finalAckObserved != null) {
        finalAckObserved!.complete();
        await releaseFinalAck!.future;
      }
      return response({'code': 0, 'payload': <String, dynamic>{}});
    }
    if (channelRecoveryMode && options.path == '/api/v1/channel/300') {
      channelReads++;
      return response(
        channelAvailable
            ? {
                'code': 0,
                'payload': {'id': '300', 'name': 'Synthetic', 'user_role': 0},
              }
            : {'code': 503, 'msg': 'unavailable'},
      );
    }
    if (options.path != API.msgOffline) throw StateError('Unexpected request');
    if (nextOfflineFailures > 0) {
      nextOfflineFailures--;
      return response({'code': 503, 'msg': 'transient'});
    }
    final result = offlinePage(options);
    afterPull?.call();
    return result;
  }

  ResponseBody offlinePage(RequestOptions options) {
    if (walMutationMode) {
      final cursor = options.queryParameters['c2c_mutation_cursor'] as String;
      mutationCursors.add(cursor);
      final start = cursor == 'wal:start';
      return response({
        'code': 0,
        'payload': {
          if (start && mutationSourceAvailable)
            'c2c': {
              'list': [
                {
                  'msg_id': mutationSourceId,
                  'from': walReadMode ? '995011' : '995012',
                  'to': walReadMode ? '995012' : '995011',
                  'msg_type': 'text',
                  'created_at': 1750000000000,
                  'payload': {'text': 'original'},
                },
              ],
              'has_more': false,
            },
          'c2c_mutation': {
            'list': [
              if (!start && !acknowledged.contains(mutationId))
                {
                  'msg_id': mutationId,
                  'from': '995012',
                  'to': '995011',
                  'action': 'c2c_mutation_committed',
                  'payload': {
                    'kind': walReadMode ? 'read' : 'edit',
                    'actor': '995012',
                    'peer': '995011',
                    if (walReadMode)
                      'msg_ids': [mutationSourceId]
                    else
                      'original_msg_id': mutationSourceId,
                    if (embeddedReadSource)
                      'source_messages': [
                        {
                          'id': mutationSourceId,
                          'type': 'C2C',
                          'conv_seq': 42,
                          'from': '995011',
                          'to': '995012',
                          'msg_type': 'text',
                          'created_at': 1750000000000,
                          'payload': {'text': 'original'},
                        },
                      ],
                    'request_id': 'edit-1',
                    'accepted_at_ms': 1750000000001,
                    'content': 'edited',
                  },
                },
            ],
            'has_more': start,
            'next_cursor': start ? 'wal:20' : 'wal:start',
          },
        },
      });
    }
    if (walDeleteMode) {
      final cursor = options.queryParameters['s2c_delete_cursor'] as String;
      deleteCursors.add(cursor);
      final start = cursor == 'wal:start';
      return response({
        'code': 0,
        'payload': {
          's2c_delete': {
            'list': [
              if (!start && !acknowledged.contains(deleteId))
                {
                  'msg_id': deleteId,
                  'from': '995011',
                  'to': '995011',
                  'action': 'C2G_DEL_FOR_ME',
                  'payload': {'old_msg_id': 'source-delete', 'gid': '995013'},
                },
            ],
            'has_more': start,
            'next_cursor': start ? 'wal:20' : 'wal:start',
            'retry_required': !start && walDeleteRetryRequired,
          },
        },
      });
    }
    if (channelRecoveryMode) {
      return response({
        'code': 0,
        'payload': {
          if (c2gInboxUnavailable || s2cInboxUnavailable)
            'unavailable_types': [
              if (c2gInboxUnavailable) 'c2g',
              if (s2cInboxUnavailable) 's2c',
            ],
          if (s2cInboxUnavailable) ...{
            'c2c': {
              'list': [
                {
                  'msg_id': '116837000000000124',
                  'from': '995012',
                  'to': '995011',
                  'msg_type': 'text',
                  'payload': {'text': 'available during S2C outage'},
                  'created_at': 1750000000000,
                },
              ],
              'has_more': false,
              'next_last_msg_at': 1750000000000,
            },
          } else
            's2c': {
              'list': [
                if (deferGroupLeave)
                  {
                    'msg_id': 's2cnotice:pending-leave',
                    'from': '995011',
                    'to': '995011',
                    'action': 'group_member_leave',
                    'payload': {
                      'gid': 12,
                      'leave_uid': 995011,
                      'leave_epoch': 3,
                      'leave_version': 2,
                    },
                    'created_at': 1750000000000,
                  },
                if (!acknowledged.contains('channel-recovery-1'))
                  {
                    'msg_id': 'channel-recovery-1',
                    'from': '0',
                    'to': '995011',
                    'action': 'channel_admin_removed',
                    'payload': {'channel_id': '300'},
                    'created_at': 1750000000001,
                  },
              ],
              'has_more': false,
              'next_last_msg_at': 1750000000001,
            },
        },
      });
    }
    if (c2gMode) return groupPage(options);
    if (walMode) {
      final token = options.queryParameters['c2c_cursor'] as String;
      walCursors.add(token);
      final step = token == 'wal:start' ? 1 : int.parse(token.substring(4)) + 1;
      return response({
        'code': 0,
        'payload': {
          'c2c': {
            'list': step == 23
                ? [
                    {
                      'msg_id': '116837000000000123',
                      'from': '995012',
                      'to': '995011',
                      'msg_type': 'text',
                      'payload': {'text': 'late'},
                      'created_at': 1749999999999,
                    },
                  ]
                : <Map<String, dynamic>>[],
            'has_more': step < 23,
            'next_cursor': step < 23 ? 'wal:$step' : 'wal:start',
          },
        },
      });
    }
    final cursor =
        int.tryParse('${options.queryParameters['c2c_last_msg_at']}') ?? 0;
    cursors.add(cursor);
    final page = tiedTimestamps
        ? acknowledged.length + 1
        : cursor == 0
        ? 1
        : cursor - 1750000000000 + 1;
    final section = {
      'list': stall || page > 23
          ? <Map<String, dynamic>>[]
          : [
              {
                'msg_id': '${116837000000000100 + page}',
                'from': '995012',
                'to': '995011',
                'msg_type': 'text',
                'payload': {'text': ''},
                'created_at': 1750000000000 + (tiedTimestamps ? 1 : page),
              },
            ],
      'has_more': stall || page < 23,
      if (!stall)
        'next_last_msg_at': 1750000000000 + (tiedTimestamps ? 1 : page),
    };
    return response({
      'code': 0,
      'payload': {'c2c': section},
    });
  }

  ResponseBody groupPage(RequestOptions options) {
    final token = options.queryParameters['c2g_cursor'] as String?;
    groupCursors.add(token);
    final page = token == null ? 1 : int.parse(token.substring(1)) + 1;
    return response({
      'code': 0,
      'payload': {
        'c2g': {
          'list': page > 23
              ? <Map<String, dynamic>>[]
              : [
                  {
                    'msg_id': '${116837000000000100 + page}',
                    'from': '995012',
                    'to': '995013',
                    'msg_type': 'text',
                    'payload': {'text': ''},
                    'created_at': 1750000000000,
                    'conv_seq': page,
                  },
                ],
          'has_more': page < 23,
          'next_last_msg_at': 1750000000000,
          'next_cursor': 'g${page > 23 ? 23 : page}',
        },
      },
    });
  }

  ResponseBody response(Map<String, dynamic> value) => ResponseBody.fromString(
    jsonEncode(value),
    200,
    headers: {
      'content-type': ['application/json'],
    },
  );
  @override
  void close({bool force = false}) {}
}

// requestPull completes one bounded cycle. Its continuation must finish ACK
// processing and cursor persistence before assertions or disposal are safe.
Future<void> _waitForPullIdle(MessageOfflineService service) async {
  final elapsed = Stopwatch()..start();
  while (elapsed.elapsed < const Duration(seconds: 10)) {
    final stats = service.getPullStats();
    if (stats['in_flight'] == false && stats['pending_pull_request'] == false) {
      return;
    }
    await Future<void>.delayed(const Duration(milliseconds: 10));
  }
  throw TimeoutException(
    'Offline pull did not finish: ${service.getPullStats()}',
  );
}

String _encode(Object value) =>
    base64Url.encode(utf8.encode(jsonEncode(value))).replaceAll('=', '');

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Database db;
  late ProviderContainer container;
  late _PagedAdapter adapter;
  late MessageOfflineService service;

  setUp(() async {
    SharedPreferences.setMockInitialValues({Keys.currentUid: '995011'});
    await StorageService.init();
    FlutterSecureStorage.setMockInitialValues({
      'secure_token':
          '${_encode({'alg': 'none'})}.${_encode({'exp': 4102444800, 'uid': 995011})}.test',
    });
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
    // v35 起消息四表含 conv_seq/accepted_at（R07 phase1）；C2G 离线路径
    // 在服务端提供 conv_seq 时写入该列，fixture 必须对齐当前库版本，
    // 否则 INSERT 报 no such column（SqfliteFfiException）。
    db = await openFixtureDatabaseAtVersion(
      version: kInventoryCurrentDbVersion,
    );
    SqliteService.setDbForTest(db);
    container = ProviderContainer();
    MessageRepo.setProviderContainer(container);
    AppFeatureRegistry.replaceSnapshotForTest({'e2ee': false});
    adapter = _PagedAdapter();
    HttpClient.adapterForTest = adapter;
    serviceContainer.put(HttpClient());
    service = MessageOfflineService.instance;
  });

  tearDown(() async {
    service.onDispose();
    container.dispose();
    SqliteService.setDbForTest(null);
    await db.close();
    HttpClient.adapterForTest = null;
    serviceContainer.clear();
    await AppFeatureRegistry.clear();
  });

  testWidgets('channel 503 drains pending S2C after recovery without a nudge', (
    tester,
  ) async {
    await tester.runAsync(() async {
      MessageS2CService.resetS2CDedupForTest();
      adapter.channelRecoveryMode = true;
      final dio = ChannelService.to.api.dio;
      final oldAdapter = dio.httpClientAdapter;
      dio.httpClientAdapter = adapter;
      addTearDown(() => dio.httpClientAdapter = oldAdapter);
      final acked = Completer<void>();
      adapter.afterAck = () async {
        if (!acked.isCompleted) acked.complete();
      };
      expect(
        await service.requestPull(source: 'channel_recovery_test'),
        isFalse,
      );
      expect(adapter.channelReads, 1);
      expect(adapter.acknowledged, isEmpty);
      expect(MessageOfflineService.readStoredCursor(Keys.offlineCursorS2c), 0);

      adapter.channelAvailable = true;
      await acked.future.timeout(const Duration(seconds: 9));
      await _waitForPullIdle(service);
      expect(service.getPullStats()['last_result'], 'success');
      expect(
        MessageOfflineService.readStoredCursor(Keys.offlineCursorS2c),
        1750000000001,
      );
      expect(adapter.channelReads, 2);
      expect(adapter.acknowledged, {'channel-recovery-1'});
      expect(
        (await ChannelService.to.repo.getChannel('300'))?.userRole.toInt(),
        0,
      );
    });
  });

  testWidgets('unavailable C2G stays incomplete and retries without a nudge', (
    tester,
  ) async {
    await tester.runAsync(() async {
      MessageS2CService.resetS2CDedupForTest();
      adapter.channelRecoveryMode = true;
      adapter.channelAvailable = true;
      adapter.c2gInboxUnavailable = true;
      final dio = ChannelService.to.api.dio;
      final oldAdapter = dio.httpClientAdapter;
      dio.httpClientAdapter = adapter;
      addTearDown(() => dio.httpClientAdapter = oldAdapter);

      expect(
        await service.requestPull(source: 'unavailable_c2g_test'),
        isFalse,
      );
      expect(adapter.acknowledged, {'channel-recovery-1'});
      expect(service.getPullStats()['last_result'], 'partial');
      adapter.c2gInboxUnavailable = false;
      for (
        var i = 0;
        i < 90 && service.getPullStats()['last_result'] != 'success';
        i++
      ) {
        await Future<void>.delayed(const Duration(milliseconds: 100));
      }
      expect(service.getPullStats()['last_result'], 'success');
      expect(adapter.acknowledged, {'channel-recovery-1'});
    });
  });

  testWidgets('unavailable S2C inbox retries without a server nudge', (
    tester,
  ) async {
    await tester.runAsync(() async {
      MessageS2CService.resetS2CDedupForTest();
      adapter.channelRecoveryMode = true;
      adapter.channelAvailable = true;
      adapter.s2cInboxUnavailable = true;
      final dio = ChannelService.to.api.dio;
      final oldAdapter = dio.httpClientAdapter;
      dio.httpClientAdapter = adapter;
      addTearDown(() => dio.httpClientAdapter = oldAdapter);
      final s2cAcked = Completer<void>();
      var ackRequests = 0;
      adapter.afterAck = () async {
        ackRequests++;
        if (adapter.acknowledged.contains('channel-recovery-1') &&
            !s2cAcked.isCompleted) {
          s2cAcked.complete();
        }
      };
      expect(
        await service.requestPull(source: 'unavailable_s2c_test'),
        isFalse,
      );
      expect(adapter.channelReads, 0);
      expect(adapter.acknowledged, {'116837000000000124'});
      expect(ackRequests, 1);
      expect(MessageOfflineService.readStoredCursor(Keys.offlineCursorS2c), 0);

      adapter.s2cInboxUnavailable = false;
      await s2cAcked.future.timeout(const Duration(seconds: 9));
      await _waitForPullIdle(service);
      expect(service.getPullStats()['last_result'], 'success');
      expect(
        MessageOfflineService.readStoredCursor(Keys.offlineCursorS2c),
        1750000000001,
      );
      expect(adapter.channelReads, 1);
      expect(adapter.acknowledged, {
        '116837000000000124',
        'channel-recovery-1',
      });
      expect(ackRequests, 2);
      expect(
        (await ChannelService.to.repo.getChannel('300'))?.userRole.toInt(),
        0,
      );
    });
  });

  testWidgets('partial S2C ACK keeps the cursor and retries without a nudge', (
    tester,
  ) async {
    await tester.runAsync(() async {
      MessageS2CService.resetS2CDedupForTest();
      adapter.channelRecoveryMode = true;
      adapter.channelAvailable = true;
      adapter.deferGroupLeave = true;
      final dio = ChannelService.to.api.dio;
      final oldAdapter = dio.httpClientAdapter;
      dio.httpClientAdapter = adapter;
      addTearDown(() => dio.httpClientAdapter = oldAdapter);

      expect(await service.requestPull(source: 'partial_s2c_test'), isFalse);
      expect(adapter.acknowledged, {'channel-recovery-1'});
      expect(MessageOfflineService.readStoredCursor(Keys.offlineCursorS2c), 0);

      // The server hides the old leave once a newer membership supersedes it.
      adapter.deferGroupLeave = false;
      final deadline = DateTime.now().add(const Duration(seconds: 9));
      while (service.getPullStats()['last_result'] != 'success' &&
          DateTime.now().isBefore(deadline)) {
        await Future<void>.delayed(const Duration(milliseconds: 25));
      }
      expect(service.getPullStats()['last_result'], 'success');
      expect(
        MessageOfflineService.readStoredCursor(Keys.offlineCursorS2c),
        1750000000001,
      );
      expect(adapter.acknowledged, {'channel-recovery-1'});
    });
  });

  testWidgets('WAL commit hint drains during the normal idle cooldown', (
    tester,
  ) async {
    await tester.runAsync(() async {
      MessageS2CService.resetS2CDedupForTest();
      MessageService.setProviderContainer(container);
      final oldDid = deviceId;
      deviceId = 'test-device';
      addTearDown(() => deviceId = oldDid);
      adapter.walMutationMode = true;
      adapter.acknowledged.add(_PagedAdapter.mutationId);
      service.onInit();
      expect(await service.requestPull(source: 'initial', force: true), isTrue);
      adapter.acknowledged.remove(_PagedAdapter.mutationId);
      adapter.mutationSourceAvailable = true;

      await MessageS2CService.switchS2C({
        'id': 'wal-commit-hint',
        'to': '995011',
        'action': 'pull_offline_msg',
        'payload': {'wal_committed': true},
      }, propagateErrors: true);
      await Future<void>.delayed(Duration.zero);
      await _waitForPullIdle(service);
      expect(adapter.acknowledged, contains(_PagedAdapter.mutationId));
      expect(adapter.mutationCursors, [
        'wal:start',
        'wal:20',
        'wal:start',
        'wal:20',
      ]);
    });
  });

  testWidgets('WAL commit hint retries a failed HTTP pull without traffic', (
    tester,
  ) async {
    await tester.runAsync(() async {
      MessageS2CService.resetS2CDedupForTest();
      MessageService.setProviderContainer(container);
      final oldDid = deviceId;
      deviceId = 'test-device';
      addTearDown(() => deviceId = oldDid);
      adapter.walMutationMode = true;
      adapter.mutationSourceAvailable = true;
      adapter.nextOfflineFailures = 1;
      service.onInit();

      await MessageS2CService.switchS2C({
        'id': 'wal-commit-hint-retry',
        'to': '995011',
        'action': 'pull_offline_msg',
        'payload': {'wal_committed': true},
      }, propagateErrors: true);
      final elapsed = Stopwatch()..start();
      while (!adapter.acknowledged.contains(_PagedAdapter.mutationId) &&
          elapsed.elapsed < const Duration(seconds: 9)) {
        await Future<void>.delayed(const Duration(milliseconds: 25));
      }
      await _waitForPullIdle(service);
      expect(adapter.acknowledged, contains(_PagedAdapter.mutationId));
      expect(adapter.mutationCursors, ['wal:start', 'wal:20']);
      expect(service.getPullStats()['failed_total'], 1);
    });
  });

  testWidgets('WAL C2C peer read waits for its local target before ACK', (
    tester,
  ) async {
    await tester.runAsync(() async {
      MessageS2CService.resetS2CDedupForTest();
      MessageService.setProviderContainer(container);
      final oldDid = deviceId;
      deviceId = 'test-device';
      addTearDown(() => deviceId = oldDid);
      adapter.walMutationMode = true;
      adapter.walReadMode = true;
      await StorageService.setMap(Keys.currentUser, {
        'id': '995011',
        'nickname': 'Reader fixture',
      });
      expect(
        await service.requestPull(source: 'wal_peer_read', force: true),
        isFalse,
      );
      expect(adapter.acknowledged, isNot(contains(_PagedAdapter.mutationId)));
      adapter.embeddedReadSource = true;
      expect(
        await service.requestPull(source: 'wal_peer_read', force: true),
        isTrue,
      );
      final row = await MessageService.to
          .getMessageRepo('C2C')
          .find(_PagedAdapter.mutationSourceId);
      expect(row?.status, IMBoyMessageStatus.seen);
      expect(adapter.acknowledged, contains(_PagedAdapter.mutationId));
    });
  });

  testWidgets('WAL C2C edit crosses an empty page and ACKs after local apply', (
    tester,
  ) async {
    await tester.runAsync(() async {
      MessageS2CService.resetS2CDedupForTest();
      MessageService.setProviderContainer(container);
      final oldDid = deviceId;
      deviceId = 'test-device';
      addTearDown(() => deviceId = oldDid);
      adapter.walMutationMode = true;
      expect(
        await service.requestPull(source: 'mutation_wal', force: true),
        isFalse,
      );
      expect(adapter.acknowledged, isNot(contains(_PagedAdapter.mutationId)));
      expect(adapter.mutationCursors, ['wal:start', 'wal:20']);

      adapter.mutationSourceAvailable = true;
      expect(
        await service.requestPull(source: 'mutation_wal', force: true),
        isTrue,
      );
      expect(adapter.acknowledged, contains(_PagedAdapter.mutationId));
      expect(adapter.mutationCursors, [
        'wal:start',
        'wal:20',
        'wal:start',
        'wal:20',
      ]);
      final message = await MessageService.to
          .getMessageRepo('C2C')
          .find(_PagedAdapter.mutationSourceId);
      expect(message?.payload.toString(), contains('edited'));

      await MessageS2CService.switchS2C({
        'id': 'c2cmut:synthetic-revoke',
        'from': '995012',
        'to': '995011',
        'action': 'c2c_mutation_committed',
        'payload': {
          'kind': 'revoke',
          'actor': '995012',
          'peer': '995011',
          'original_msg_id': _PagedAdapter.mutationSourceId,
          'request_id': 'revoke-1',
          'accepted_at_ms': 1750000000002,
        },
      }, propagateErrors: true);
      final revoked = await MessageService.to
          .getMessageRepo('C2C')
          .find(_PagedAdapter.mutationSourceId);
      expect(revoked?.status, isNot(message?.status));

      MessageS2CService.resetS2CDedupForTest();
      adapter.acknowledged.remove(_PagedAdapter.mutationId);
      adapter.mutationSourceAvailable = false;
      expect(
        await service.requestPull(source: 'mutation_retry', force: true),
        isTrue,
      );
      expect(adapter.acknowledged, contains(_PagedAdapter.mutationId));
      final afterReplay = await MessageService.to
          .getMessageRepo('C2C')
          .find(_PagedAdapter.mutationSourceId);
      expect(afterReplay?.status, revoked?.status);
    });
  });

  testWidgets('WAL deletes replay empty pages and retry an unconfirmed ACK', (
    tester,
  ) async {
    await tester.runAsync(() async {
      MessageS2CService.resetS2CDedupForTest();
      final oldDid = deviceId;
      deviceId = 'test-device';
      addTearDown(() => deviceId = oldDid);
      adapter.walDeleteMode = true;
      adapter.rejectAckId = _PagedAdapter.deleteId;
      expect(
        await service.requestPull(source: 'delete_wal', force: true),
        isFalse,
      );
      expect(adapter.acknowledged, isEmpty);
      expect(adapter.deleteCursors, ['wal:start', 'wal:20']);
      final local = await db.query(
        'local_message_hide',
        where: 'message_id = ?',
        whereArgs: ['source-delete'],
      );
      expect(local, hasLength(1));
      expect(
        await service.requestPull(source: 'delete_wal_retry', force: true),
        isTrue,
      );
      expect(adapter.deleteCursors, [
        'wal:start',
        'wal:20',
        'wal:start',
        'wal:20',
      ]);
      expect(adapter.acknowledged, {_PagedAdapter.deleteId});
      expect(
        await db.query(
          'local_message_hide',
          where: 'message_id = ?',
          whereArgs: ['source-delete'],
        ),
        hasLength(1),
      );
    });
  });

  testWidgets(
    'deferred S2C visibility keeps valid WAL ACKs and retries automatically',
    (tester) async {
      await tester.runAsync(() async {
        MessageS2CService.resetS2CDedupForTest();
        final oldDid = deviceId;
        deviceId = 'test-device';
        addTearDown(() => deviceId = oldDid);
        adapter.walDeleteMode = true;
        adapter.walDeleteRetryRequired = true;
        service.onInit();
        expect(
          await service.requestPull(source: 'deferred_notice', force: true),
          isFalse,
        );
        expect(adapter.acknowledged, {_PagedAdapter.deleteId});

        adapter.walDeleteRetryRequired = false;
        final deadline = DateTime.now().add(const Duration(seconds: 8));
        while (adapter.deleteCursors.length < 4 &&
            DateTime.now().isBefore(deadline)) {
          await Future<void>.delayed(const Duration(milliseconds: 50));
        }
        expect(adapter.deleteCursors, [
          'wal:start',
          'wal:20',
          'wal:start',
          'wal:20',
        ]);
        expect(adapter.acknowledged, {_PagedAdapter.deleteId});
      });
    },
  );

  void registerSessionTest() {
    testWidgets('session change after ACK prevents cursor advancement', (
      tester,
    ) async {
      const channel = MethodChannel(
        'plugins.it_nomads.com/flutter_secure_storage',
      );
      await tester.pumpWidget(
        MaterialApp(builder: AppLoading.init(), home: const SizedBox()),
      );
      await tester.runAsync(() async {
        final originalStorage = FlutterSecureStoragePlatform.instance;
        adapter.afterAck = () async {
          FlutterSecureStoragePlatform.instance =
              MethodChannelFlutterSecureStorage();
          TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
              .setMockMethodCallHandler(channel, (call) async {
                if (call.method == 'write' &&
                    (call.arguments as Map)['key'] == 'secure_token') {
                  throw PlatformException(code: 'synthetic-login-stop');
                }
                return null;
              });
          await expectLater(
            UserRepoLocal.to.loginAfter('synthetic-session', {
              'uid': '995013',
              'token': 'synthetic-token',
              'refreshtoken': 'synthetic-refresh',
            }),
            throwsA(isA<PlatformException>()),
          );
        };
        try {
          expect(
            await service.requestPull(source: 'session_test', force: true),
            isFalse,
          );
          expect(adapter.acknowledged, hasLength(1));
          expect(adapter.cursors, [0]);
          expect(
            MessageOfflineService.readStoredCursor(Keys.offlineCursorC2c),
            0,
          );
          expect(await db.query('msg_c2c'), hasLength(1));
        } finally {
          FlutterSecureStoragePlatform.instance = originalStorage;
          TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
              .setMockMethodCallHandler(channel, null);
        }
      });
    });
  }

  testWidgets('HTTP guard rejects source change before request dispatch', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(builder: AppLoading.init(), home: const SizedBox()),
    );
    await tester.runAsync(() async {
      final client = HttpClient.client;
      client.dio.interceptors.insert(
        0,
        InterceptorsWrapper(
          onRequest: (options, handler) {
            client.dio.options.baseUrl = 'http://127.0.0.1:1';
            handler.next(options);
          },
        ),
      );
      expect(
        await service.requestPull(source: 'guard_test', force: true),
        isFalse,
      );
      expect(adapter.cursors, isEmpty);
      expect(adapter.acknowledged, isEmpty);
      expect(await db.query('msg_c2c'), isEmpty);
    });
  });
  testWidgets('changed HTTP source stops before persistence and ACK', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(builder: AppLoading.init(), home: const SizedBox()),
    );
    await tester.runAsync(() async {
      final client = HttpClient.client;
      adapter.afterPull = () {
        client.dio.options.baseUrl = 'http://127.0.0.1:1';
      };
      expect(
        await service.requestPull(source: 'source_test', force: true),
        isFalse,
      );
      expect(adapter.cursors, [0]);
      expect(adapter.acknowledged, isEmpty);
      expect(await db.query('msg_c2c'), isEmpty);
      expect(MessageOfflineService.readStoredCursor(Keys.offlineCursorC2c), 0);
    });
  });
  testWidgets(
    'one pull event drains more than 20 pages without another signal',
    (tester) async {
      await tester.pumpWidget(
        MaterialApp(builder: AppLoading.init(), home: const SizedBox()),
      );
      await tester.runAsync(() async {
        expect(
          await service.requestPull(source: 'pagination_test', force: true),
          isTrue,
        );
        await _waitForPullIdle(service);
        expect(adapter.acknowledged, hasLength(23));
        expect(await db.query('msg_c2c'), hasLength(23));
        expect((await db.query('conversation')).single['unread_num'], 23);
        expect(
          adapter.cursors,
          orderedEquals([0, ...List.generate(22, (i) => 1750000000001 + i)]),
        );
        expect(
          MessageOfflineService.readStoredCursor(Keys.offlineCursorC2c),
          1750000000023,
        );
      });
      await tester.pumpAndSettle();
    },
  );
  testWidgets('WAL scan resumes across empty pages and ignores old clock', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(builder: AppLoading.init(), home: const SizedBox()),
    );
    await tester.runAsync(() async {
      adapter.walMode = true;
      await StorageService.to.setInt(Keys.offlineCursorC2c, 1750000000001);
      service.onInit();
      expect(
        await service.requestPull(source: 'wal_cursor', force: true),
        isTrue,
      );
      await _waitForPullIdle(service);
      expect(adapter.walCursors, hasLength(23));
      expect(adapter.walCursors[20], 'wal:20');
      expect(adapter.acknowledged, {'116837000000000123'});
      expect(await db.query('msg_c2c'), hasLength(1));
      expect(
        MessageOfflineService.readStoredCursor(Keys.offlineCursorC2c),
        1750000000001,
      );
    });
  });

  testWidgets('device ACK drains tied timestamps beyond 20 pages', (
    tester,
  ) async {
    adapter.tiedTimestamps = true;
    await tester.pumpWidget(
      MaterialApp(builder: AppLoading.init(), home: const SizedBox()),
    );
    await tester.runAsync(() async {
      expect(
        await service.requestPull(source: 'tied_device_pages', force: true),
        isTrue,
      );
      await _waitForPullIdle(service);
      expect(adapter.acknowledged, hasLength(23));
      expect(adapter.cursors, [0, ...List.filled(22, 1750000000001)]);
      expect(await db.query('msg_c2c'), hasLength(23));
      expect((await db.query('conversation')).single['unread_num'], 23);
      expect(service.getPullStats()['failed_total'], 0);
      expect(
        MessageOfflineService.readStoredCursor(Keys.offlineCursorC2c),
        1750000000001,
      );
    });
  });

  testWidgets(
    'C2G composite cursor drains tied timestamps beyond20 pages and resumes',
    (tester) async {
      adapter.c2gMode = true;
      service.onDispose();
      await StorageService.to.remove(Keys.currentUid);
      service = MessageOfflineService.instance;
      await StorageService.to.setString(Keys.currentUid, '995011');
      await tester.pumpWidget(
        MaterialApp(builder: AppLoading.init(), home: const SizedBox()),
      );
      await tester.runAsync(() async {
        // Construct barriers in the real-async zone used by the HTTP adapter.
        adapter.finalAckObserved = Completer<void>();
        adapter.releaseFinalAck = Completer<void>();
        expect(
          await service.requestPull(source: 'c2g_cursor', force: true),
          isTrue,
        );
        final key = '${Keys.offlineCursorC2gPage}_${currentEnv}_995011';
        try {
          await adapter.finalAckObserved!.future.timeout(
            const Duration(seconds: 10),
          );
          // Reproduce the former race deterministically: all 23 ACKs are
          // observed, but the last response has not reached cursor persistence.
          expect(adapter.acknowledged, hasLength(23));
          expect(service.getPullStats()['in_flight'], isTrue);
          expect(StorageService.to.getString(key), 'g20');
        } finally {
          adapter.releaseFinalAck!.complete();
        }
        await _waitForPullIdle(service);
        expect(adapter.acknowledged, hasLength(23));
        expect(await db.query('msg_c2g'), hasLength(23));
        expect((await db.query('conversation')).single['unread_num'], 23);
        expect(
          adapter.groupCursors,
          orderedEquals([null, ...List.generate(22, (i) => 'g${i + 1}')]),
        );
        expect(StorageService.to.getString(key), 'g23');
        expect(
          StorageService.to.getString(
            '${Keys.offlineCursorC2gPage}_${currentEnv}_995014',
          ),
          isEmpty,
        );
        service.onDispose();
        service = MessageOfflineService.instance;
        expect(
          await service.requestPull(source: 'restart_cursor', force: true),
          isTrue,
        );
        expect(adapter.groupCursors.last, 'g23');
        expect((await db.query('conversation')).single['unread_num'], 23);
      });
    },
  );

  testWidgets('C2G failed ACK does not publish a composite cursor', (
    tester,
  ) async {
    adapter.c2gMode = true;
    adapter.rejectAckId = '116837000000000103';
    await tester.pumpWidget(
      MaterialApp(builder: AppLoading.init(), home: const SizedBox()),
    );
    await tester.runAsync(() async {
      expect(
        await service.requestPull(source: 'c2g_failed_ack', force: true),
        isFalse,
      );
      final key = '${Keys.offlineCursorC2gPage}_${currentEnv}_995011';
      expect(StorageService.to.getString(key), isEmpty);
      expect(adapter.acknowledged, hasLength(2));
      expect(await db.query('msg_c2g'), hasLength(3));
      expect(
        await service.requestPull(source: 'c2g_retry', force: true),
        isTrue,
      );
      await _waitForPullIdle(service);
      expect(adapter.acknowledged, hasLength(23));
      expect(await db.query('msg_c2g'), hasLength(23));
      expect((await db.query('conversation')).single['unread_num'], 23);
      expect(StorageService.to.getString(key), 'g23');
      expect(
        adapter.groupCursors.where((cursor) => cursor == null),
        hasLength(2),
      );
    });
  });

  testWidgets('disposed service does not launch a continuation', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(builder: AppLoading.init(), home: const SizedBox()),
    );
    adapter.onTwentiethAck = service.onDispose;
    await tester.runAsync(() async {
      expect(
        await service.requestPull(source: 'disposed_pagination', force: true),
        isTrue,
      );
      await Future<void>.delayed(const Duration(milliseconds: 500));
      expect(adapter.acknowledged, hasLength(20));
      expect(adapter.cursors, hasLength(20));
    });
    await tester.pumpAndSettle();
  });

  testWidgets('has_more without cursor progress fails instead of looping', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(builder: AppLoading.init(), home: const SizedBox()),
    );
    adapter.stall = true;
    adapter.afterPull = () {
      unawaited(service.requestPull(source: 'merged_during_stall'));
    };
    await tester.runAsync(() async {
      expect(
        await service.requestPull(source: 'stalled_pagination', force: true),
        isFalse,
      );
      await Future<void>.delayed(const Duration(milliseconds: 500));
      expect(adapter.cursors, hasLength(1));
      expect(adapter.acknowledged, isEmpty);
      expect(service.getPullStats()['succeeded_total'], 0);
      expect(service.getPullStats()['failed_total'], 1);
      expect(service.getPullStats()['last_pull_http_requests'], 1);
      expect(service.getPullStats()['merged_total'], 1);
      expect(service.getPullStats()['pending_pull_request'], isFalse);
      expect(service.getPullStats()['next_allowed_in_ms'], greaterThan(0));
      expect(MessageOfflineService.readStoredCursor(Keys.offlineCursorC2c), 0);
    });
    await tester.pumpAndSettle();
    expect(find.text(t.common.pullOfflineMessagesAbnormal), findsNothing);
  });
  testWidgets(
    'ACK failure retains cursor and retry deduplicates before draining',
    (tester) async {
      await tester.pumpWidget(
        MaterialApp(builder: AppLoading.init(), home: const SizedBox()),
      );
      adapter.rejectAckId = '116837000000000103';
      await tester.runAsync(() async {
        expect(
          await service.requestPull(source: 'ack_failure', force: true),
          isFalse,
        );
        expect(
          MessageOfflineService.readStoredCursor(Keys.offlineCursorC2c),
          0,
        );
        expect(adapter.acknowledged, hasLength(2));
        expect(await db.query('msg_c2c'), hasLength(3));
        expect(service.getPullStats()['succeeded_total'], 0);
        expect(
          await service.requestPull(source: 'ack_recovery', force: true),
          isTrue,
        );
        await _waitForPullIdle(service);
        expect(adapter.cursors[3], 0);
        expect(adapter.acknowledged, hasLength(23));
        expect(await db.query('msg_c2c'), hasLength(23));
        expect((await db.query('conversation')).single['unread_num'], 23);
        expect(
          MessageOfflineService.readStoredCursor(Keys.offlineCursorC2c),
          1750000000023,
        );
        expect(service.getPullStats()['failed_total'], 1);
      });
      await tester.pumpAndSettle();
    },
  );
  registerSessionTest();
}
