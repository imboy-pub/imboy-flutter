import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:imboy/page/group/group_detail/group_detail_provider.dart';
import 'package:imboy/store/model/people_model.dart';
import 'package:imboy/config/const.dart';
import 'package:imboy/page/group/group_detail/remove_member_provider.dart';
import 'package:imboy/service/group_peer_leave.dart';
import 'package:imboy/store/api/group_member_api.dart';
import 'package:imboy/page/group/group_list/group_list_service.dart';
import 'package:imboy/service/event_bus.dart';
import 'package:imboy/service/events/common_events.dart';
import 'package:imboy/service/sqlite.dart';
import 'package:imboy/service/storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

/// FL-G01 / G-13.4 毒丸防线：memberLeave 的本地健壮性合同。
///
/// 后台：他人退群 S2C（group_member_leave）经离线批次事务处理
/// （propagateErrors: true），memberLeave 在本地无群行时 `g!` 抛
/// Null check error，会卡死整批消息 ACK 并触发服务端重推循环。
/// 这三个用例钉住期望行为：
/// 1. 本地无群行 → 不抛异常、不产生幽灵群行；
/// 2. member_count 下限 0（对齐领域层负计数规整惯例）；
/// 3. 正常路径 member_count-1 回归保护。
///
/// G-13.2 补充：memberLeave 全函数兜底——任何异常（含 **Error**，
/// 如底层驱动抛的 StateError）都不得逃逸到离线批次事务，否则整批
/// 普通消息不 ACK，服务端重推形成毒丸循环。

/// isOpen=true 但任何查询都抛 Error 的测试哨兵（模拟驱动层故障：
/// sqflite 在句柄关闭/损坏时抛的是 StateError 这类 Error 而非 Exception）。
class _ThrowingErrorDb implements Database {
  @override
  bool get isOpen => true;

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw StateError('injected driver error');
}

class _LeaveApi extends GroupMemberApi {
  _LeaveApi(this.beforeReply);
  final Future<void> Function() beforeReply;

  @override
  Future<Map<String, dynamic>?> leave({
    required String gid,
    required List<String> memberUserIds,
  }) async {
    await beforeReply();
    return {'gid': gid};
  }
}

void main() {
  late Database db;

  setUp(() async {
    SharedPreferences.setMockInitialValues({
      Keys.currentUid: '9007199254740995',
    });
    await StorageService.init();
    sqfliteFfiInit();
    db = await databaseFactoryFfi.openDatabase(inMemoryDatabasePath);
    SqliteService.setDbForTest(db);
    await db.execute('''
      CREATE TABLE "group" (
        id TEXT NOT NULL, type INTEGER, join_limit INTEGER,
        content_limit INTEGER, owner_uid TEXT, creator_uid TEXT,
        member_max INTEGER, member_count INTEGER, introduction TEXT,
        avatar TEXT, title TEXT, status INTEGER,
        updated_at INTEGER, created_at INTEGER
      )
    ''');
    await db.execute('''
      CREATE TABLE group_member (
        id INTEGER, group_id TEXT, user_id TEXT, nickname TEXT,
        avatar TEXT, sign TEXT, account TEXT, invite_code TEXT,
        alias TEXT, description TEXT, role INTEGER, is_join INTEGER,
        join_mode TEXT, status INTEGER, mute_until INTEGER,
        updated_at INTEGER, created_at INTEGER
      )
    ''');
  });

  tearDown(() async {
    SqliteService.setDbForTest(null);
    await db.close();
  });

  test('G-13.2: memberLeave 抛 Error 时就地兜底，不向离线批次逃逸', () async {
    // 注入「任何查询都抛 StateError（Error）」的驱动故障。
    // 修复前：StateError 穿透 memberLeave 一路逃到离线批次事务
    // （propagateErrors: true）→ 整批普通消息不 ACK → 毒丸重推循环。
    SqliteService.setDbForTest(_ThrowingErrorDb());
    final leaveEvents = <GroupMemberUpdateEvent>[];
    final sub = AppEventBus.on<GroupMemberUpdateEvent>().listen(
      leaveEvents.add,
    );
    try {
      // 期望：memberLeave 自己吞掉 Error 并完成（离线事务不感知），
      // 退群头像缓存失效事件仍按既有语义 fire（服务器已裁决退群）。
      await GroupListService().memberLeave(
        groupId: '9007199254741010',
        userId: '9007199254740993',
      );
      await Future<void>.delayed(Duration.zero);
      expect(
        leaveEvents.where((e) => e.changeType == 'leave'),
        isNotEmpty,
        reason: '本地兜底后仍须 fire 群头像缓存失效事件',
      );
    } finally {
      await sub.cancel();
      SqliteService.setDbForTest(null);
    }
  });

  test('FL-G01: 本地无群行时 memberLeave 不崩溃且不产生幽灵群行', () async {
    // 群行不存在（新装账号 / 已解散清理 / 群未同步），他人退群通知到达。
    // 修复前：g! 抛 "Null check operator used on a null value"。
    await GroupListService().memberLeave(
      groupId: '9007199254741001',
      userId: '9007199254740993',
    );

    final rows = await db.query('group');
    expect(rows, isEmpty, reason: '不得凭空写出幽灵群行');
  });

  test('FL-G13.4: member_count 为 0 时他人退群不得减成负数', () async {
    await db.insert('group', {'id': '9007199254741002', 'member_count': 0});

    await GroupListService().memberLeave(
      groupId: '9007199254741002',
      userId: '9007199254740993',
    );

    final rows = await db.query(
      'group',
      where: 'id = ?',
      whereArgs: ['9007199254741002'],
    );
    expect(rows, hasLength(1));
    expect(rows.first['member_count'], 0, reason: 'member_count 不得为负');
  });

  test('回归: 正常路径他人退群 member_count-1 且成员行删除', () async {
    await db.insert('group', {'id': '9007199254741003', 'member_count': 5});
    await db.insert('group_member', {
      'group_id': '9007199254741003',
      'user_id': '9007199254740993',
      'role': 1,
    });

    await GroupListService().memberLeave(
      groupId: '9007199254741003',
      userId: '9007199254740993',
    );

    final rows = await db.query(
      'group',
      where: 'id = ?',
      whereArgs: ['9007199254741003'],
    );
    expect(rows.first['member_count'], 4);

    final members = await db.query(
      'group_member',
      where: 'group_id = ? and user_id = ?',
      whereArgs: ['9007199254741003', '9007199254740993'],
    );
    expect(members, isEmpty);
  });

  group('remove member reply ordering', () {
    const uid = '9007199254740995';
    const gid = '9007199254741003';
    const peer = '9007199254740993';
    setUp(() async {
      await db.insert('group', {
        'id': gid,
        'owner_uid': uid,
        'member_count': 5,
      });
      await db.insert('group_member', {
        'id': 17,
        'group_id': gid,
        'user_id': peer,
        'role': 1,
        'status': 1,
      });
    });

    Future<void> notice() async {
      await GroupPeerLeave.apply(
        uid: uid,
        gid: gid,
        actor: peer,
        epoch: '1',
        version: '2',
        isCurrent: () => true,
        verify: () async => '1',
      );
    }

    Future<void> check(int count, int members) async {
      expect((await db.query('group')).single['member_count'], count);
      expect(await db.query('group_member'), hasLength(members));
    }

    for (final first in [true, false]) {
      test('WAL first = $first, repeated notice counts once', () async {
        final api = _LeaveApi(() async {
          if (first) await notice();
        });
        expect(
          await RemoveMemberService(api: api).leaveGroup(gid, [peer]),
          isTrue,
        );
        await notice();
        await notice();
        await check(4, 0);
      });
    }

    test(
      'HTTP completion during WAL verification preserves the watermark',
      () async {
        final service = RemoveMemberService(api: _LeaveApi(() async {}));
        expect(
          await GroupPeerLeave.apply(
            uid: uid,
            gid: gid,
            actor: peer,
            epoch: '1',
            version: '2',
            isCurrent: () => true,
            verify: () async {
              expect(await service.leaveGroup(gid, [peer]), isTrue);
              return '1';
            },
          ),
          isFalse,
        );
        await check(4, 0);
        expect(
          (await db.query('local_group_journal_peer_leave')).single['version'],
          '2',
        );
      },
    );

    test('a new membership is not popped as a successful removal', () async {
      final api = _LeaveApi(() async {
        await notice();
        await db.insert('group_member', {
          'id': 18,
          'group_id': gid,
          'user_id': peer,
          'role': 1,
          'status': 1,
        });
        await db.update('group', {'member_count': 5});
      });
      expect(
        await RemoveMemberService(api: api).leaveGroup(gid, [peer]),
        isFalse,
      );
      await check(5, 1);
      expect((await db.query('group_member')).single['id'], 18);
    });

    test(
      'a partial rejoin refreshes selection after committing other rows',
      () async {
        await db.insert('group_member', {
          'id': 19,
          'group_id': gid,
          'user_id': '11',
          'role': 1,
          'status': 1,
        });
        final api = _LeaveApi(() async {
          await db.update(
            'group_member',
            {'id': 20},
            where: 'user_id = ?',
            whereArgs: [peer],
          );
        });
        var refreshed = false;
        final ok = await RemoveMemberService(api: api).leaveGroup(
          gid,
          [peer, '11'],
          onStale: () async {
            await check(4, 1);
            expect((await db.query('group_member')).single['id'], 20);
            refreshed = true;
          },
        );
        expect(ok, isFalse);
        expect(refreshed, isTrue);
      },
    );

    test('an account switch invalidates the HTTP reply', () async {
      final api = _LeaveApi(() async {
        await StorageService.to.setString(Keys.currentUid, '101');
      });
      expect(
        await RemoveMemberService(api: api).leaveGroup(gid, [peer]),
        isFalse,
      );
      await check(5, 1);
    });

    test('a mixed batch counts only remaining active rows', () async {
      for (final id in [11, 12]) {
        await db.insert('group_member', {
          'id': id,
          'group_id': gid,
          'user_id': '$id',
          'role': 1,
          'status': id == 11 ? 1 : 0,
        });
      }
      final service = RemoveMemberService(api: _LeaveApi(notice));
      expect(
        await service.leaveGroup(gid, [peer, '11', '11', '12', '13']),
        isTrue,
      );
      await check(3, 0);
    });

    test('stale count never drops below the remaining moderator', () async {
      await db.update('group', {'member_count': 1});
      final service = RemoveMemberService(api: _LeaveApi(() async {}));
      expect(await service.leaveGroup(gid, [peer]), isTrue);
      await notice();
      await check(1, 0);
    });

    test('ignored count update rolls back the deletion', () async {
      await db.execute(
        'CREATE TRIGGER skip_count BEFORE UPDATE ON "group" BEGIN SELECT RAISE(IGNORE); END',
      );
      final service = RemoveMemberService(api: _LeaveApi(() async {}));
      await expectLater(service.leaveGroup(gid, [peer]), throwsStateError);
      await check(5, 1);
    });

    test(
      'a kick outside the 18-avatar preview refreshes the total once',
      () async {
        await db.update('group', {'member_count': 30});
        final container = ProviderContainer();
        addTearDown(container.dispose);
        final detail = container.read(groupDetailProvider.notifier);
        detail.setMemberCount(30);
        detail.setMemberList(
          List.generate(18, (i) => PeopleModel(id: '$i', account: '')),
        );
        final kick = AppEventBus.on<GroupMemberUpdateEvent>().firstWhere(
          (event) => event.groupId == gid && event.changeType == 'kick',
        );
        final service = RemoveMemberService(api: _LeaveApi(() async {}));
        expect(await service.leaveGroup(gid, [peer]), isTrue);
        final event = await kick;
        final count = (await db.query('group')).single['member_count'] as int;
        detail.removeMember(event.userId);
        detail.syncMemberCount(count);
        detail.removeMember(peer);
        final state = container.read(groupDetailProvider);
        expect(state.memberList, hasLength(18));
        expect(state.memberCount, 29);
      },
    );

    test('legacy notice after reply does not decrement twice', () async {
      final service = RemoveMemberService(api: _LeaveApi(() async {}));
      expect(await service.leaveGroup(gid, [peer]), isTrue);
      await check(4, 0);
      await GroupListService().memberLeave(groupId: gid, userId: peer);
      await check(4, 0);
    });
  });
}
