// DF-15 群分类/标签 → 群二维码 → 邀请入群 本地后端 API 闭环 flow 测试（纯 Dart）。
//
// 覆盖：
//   1. 群分类创建（DEMO-FLOW-20260817 前缀）→ category/list 回读；
//   2. 群标签添加并绑定测试群 → tag/list 回读；
//   3. 获取服务端群邀请并回读当前成员身份。
//   4. 无效邀请返回业务码 403。
// 本用例只覆盖 API，双机扫码另验。

// 运行：
//   API_BASE_URL=http://127.0.0.1:9800 TEST_PHONE=... TEST_PASSWORD=... \
//   IMBOY_SOLIDIFIED_KEY=... TEST_ALLOW_API_WRITES=true \
//   dart test integration_test/demo_flow/group_organization_local_api_flow_test.dart \
//     --concurrency=1

@TestOn('vm')
library;

import 'dart:io';

import 'package:test/test.dart';

import '../../test/unit_test/api/api_test_client.dart';

const _prefix = 'DEMO-FLOW-20260827';
final _runTs = DateTime.now().millisecondsSinceEpoch ~/ 1000;

void _log(String msg) => stderr.writeln('[DF15-LOCAL] $msg');

List<Map<String, dynamic>> _asList(dynamic payload, String key) {
  final list = payload is Map ? payload[key] : null;
  if (list is! List) return const [];
  return list
      .whereType<Map<dynamic, dynamic>>()
      .map((e) => Map<String, dynamic>.from(e))
      .toList();
}

void main() {
  late ApiTestClient client;
  bool loggedIn = false;
  String gid = '';

  setUpAll(() async {
    client = ApiTestClient(baseUrl: ApiTestConfig.apiBaseUrl);
    if (!ApiTestConfig.isConfigured) return;
    final resp = await client.login(
      account: ApiTestConfig.testPhone,
      password: ApiTestConfig.testPassword,
    );
    loggedIn = resp['code'] == 0;
    if (!loggedIn) {
      _log('登录失败: ${resp['msg']}');
      return;
    }
    _log('登录成功 uid=${client.currentUid}');

    // DEMO-FLOW 群自举（DF-10/DF14 已建，group/add 按成员集合幂等）。
    // 注意：本地测试账号是多会话共用的，group/page(attr=owner) 会列出
    // 其他会话建的 DEMO-FLOW 群；必须按本 flow 的确切群名匹配，
    // 且 attr=join 过滤已激活成员，避免误选。
    const expectedTitle = 'DEMO-FLOW-20260817-COLLAB';
    final page = await client.get(
      '/api/v1/group/page',
      queryParameters: {'page': 1, 'size': 50, 'attr': 'owner'},
    );
    if (page['code'] == 0) {
      final items = payloadList(page['payload']);
      _log('group/page(attr=owner) 返回 ${items.length} 个群');
      for (final item in items) {
        if ((item['title'] ?? item['name'])?.toString() == expectedTitle) {
          final raw = item['group_id'] ?? item['gid'] ?? item['id'];
          if (raw != null) {
            gid = raw.toString();
            break;
          }
        }
      }
    }
    if (gid.isEmpty) {
      final created = await client.post(
        '/api/v1/group/add',
        data: {'member_uids': <String>[]},
      );
      ApiAssert.success(created, context: '创建测试群');
      final group = created['payload'] is Map
          ? (created['payload'] as Map<dynamic, dynamic>)['group']
          : null;
      final raw = group is Map
          ? (group['group_id'] ?? group['gid'] ?? group['id'])
          : null;
      expect(raw, isNotNull, reason: '建群响应缺少 group.id');
      gid = raw.toString();
      final edit = await client.post(
        '/api/v1/group/edit',
        data: {'gid': gid, 'title': expectedTitle},
      );
      ApiAssert.success(edit, context: '命名测试群');
    }
    _log('测试群 gid=$gid title=$expectedTitle');
  });

  tearDownAll(() => client.close());

  test('前置：登录并定位 DEMO-FLOW 测试群', () {
    expect(loggedIn, isTrue);
    expect(gid, isNotEmpty);
  });

  test('群分类闭环：创建 → 列表回读', () async {
    final name = '$_prefix-CAT-$_runTs';
    final created = await client.post(
      '/api/v1/group/category/create',
      data: {'category_name': name},
    );
    _log('创建分类 code=${created['code']} msg=${created['msg']}');
    ApiAssert.success(created, context: '创建群分类');
    final payload = created['payload'];
    final id = payload is Map
        ? (payload['id'] ?? payload['category_id'])
        : null;
    expect(id, isNotNull, reason: '创建分类响应缺少 id: $payload');
    _log('创建分类成功 id=$id');

    final listResp = await client.get('/api/v1/group/category/list');
    ApiAssert.success(listResp, context: '群分组列表');
    final categories = _asList(listResp['payload'], 'categories');
    final hit = categories.any(
      (c) => (c['name'] ?? c['category_name'])?.toString() == name,
    );
    expect(hit, isTrue, reason: '分类列表回读必须包含新分类，共 ${categories.length} 个');
    _log('分类列表回读命中（列表共 ${categories.length} 个分类）');
  });

  test('群二维码：服务端签发、已有成员回读及无效邀请拒绝', () async {
    final issued = await client.post(
      '/api/v1/group/qrcode_token',
      data: {'gid': gid},
    );
    ApiAssert.success(issued, context: '群邀请签发');
    final invite = issued['payload'] as Map;
    expect(invite['gid'].toString(), gid);
    expect(invite['token'], isNotEmpty);
    expect(invite['exp'], isPositive);
    Future<Map<String, dynamic>> readInvite(String token) => client.get(
      '/api/v1/group/qrcode',
      queryParameters: {
        'id': gid,
        'exp': invite['exp'],
        'tk': token,
        's': 'app_qrcode',
      },
    );
    final resp = await readInvite(invite['token'] as String);
    ApiAssert.success(resp, context: '已有成员回读');
    final card = resp['payload'] as Map;
    expect(card['type'], 'group');
    expect(card['id'].toString(), gid);
    expect(card['group_member'], isA<Map<dynamic, dynamic>>());
    final bad = await readInvite('badtoken');
    expect(bad['code'], 403);
  });

  test('群标签闭环：添加并绑定测试群 → 列表回读', () async {
    final name = '$_prefix-TAG-$_runTs';
    final added = await client.post(
      '/api/v1/group/tag/add',
      data: {'gid': gid, 'tag_name': name},
    );
    _log('添加标签 code=${added['code']} msg=${added['msg']}');
    ApiAssert.success(added, context: '添加群标签');

    final listResp = await client.get(
      '/api/v1/group/tag/list',
      queryParameters: {'gid': gid},
    );
    ApiAssert.success(listResp, context: '群标签列表');
    final tags = _asList(listResp['payload'], 'list');
    final hit = tags.any(
      (t) => (t['tag_name'] ?? t['name'])?.toString() == name,
    );
    expect(hit, isTrue, reason: '标签列表回读必须包含新标签，共 ${tags.length} 个');
    _log('标签列表回读命中（群共 ${tags.length} 个标签）');
  });
}

List<Map<String, dynamic>> payloadList(dynamic payload) {
  final list = payload is Map
      ? (payload['list'] ?? payload['items'] ?? payload['data'])
      : payload;
  if (list is! List) return const [];
  return list
      .whereType<Map<dynamic, dynamic>>()
      .map((e) => Map<String, dynamic>.from(e))
      .toList();
}
