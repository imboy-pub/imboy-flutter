// DF-14 群相册 → 群文件 → 媒体内容 本地后端 API 闭环 flow 测试（Flutter 主机，无设备）。
//
// 复刻生产客户端链路：
//   1. 群文件上传（直传 Garage S3 → 确认 → 绑定）→ 列表回读 →
//      GET /api/v1/attachment/view_url 签发 → 下载内容比对；
//   2. 群相册创建 → 相册列表回读 → 照片上传（代码生成 1x1 PNG，非真实照片）→
//      照片列表回读。
//
// 运行（本地后端 + Garage 对象存储需在线）：
//   API_BASE_URL=http://127.0.0.1:9800 TEST_PHONE=... TEST_PASSWORD=... \
//   IMBOY_SOLIDIFIED_KEY=... TEST_ALLOW_API_WRITES=true \
//   flutter test integration_test/demo_flow/group_content_local_api_flow_test.dart \
//     --concurrency=1
//
// 安全约束：
// - 只允许本地/开发后端；生产 URL 拒绝（复用 ApiTestClient 门禁）。
// - 上传内容为代码生成文本/最小 PNG，无 PII、无真实照片。
// - 测试数据命名带 DEMO-FLOW-20260817 前缀；不删除文件/相册。
@TestOn('vm')
library;

import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:imboy/component/http/http_response.dart';
import 'package:imboy/store/api/attachment_direct_api.dart';

import 'package:crypto/crypto.dart' as crypto;
import 'package:dio/dio.dart';
import 'package:test/test.dart';

import '../../test/unit_test/api/api_test_client.dart';

const _prefix = 'DEMO-FLOW-20260827';
final _runTs = DateTime.now().millisecondsSinceEpoch ~/ 1000;

void _log(String msg) => stderr.writeln('[DF14-LOCAL] $msg');

List<Map<String, dynamic>> _asList(dynamic payload) {
  final list = payload is Map
      ? (payload['list'] ?? payload['items'] ?? payload['data'])
      : payload;
  if (list is! List) return const [];
  return list
      .whereType<Map<dynamic, dynamic>>()
      .map((e) => Map<String, dynamic>.from(e))
      .toList();
}

Map<String, dynamic>? _findByName(
  Iterable<Map<String, dynamic>> items,
  List<String> keys,
  String name,
) {
  for (final item in items) {
    for (final key in keys) {
      if (item[key]?.toString() == name) return item;
    }
  }
  return null;
}

Future<String> _uploadGroupObject(
  ApiTestClient client,
  String gid,
  String name,
  String mime,
  List<int> bytes,
) async {
  final result = await DirectAttachmentApi.uploadSource(
    DirectUploadSource.bytes(Uint8List.fromList(bytes)),
    fileName: name,
    mime: mime,
    scope: 'group',
    scopeRef: gid,
    sessionFn: (path, {body}) async {
      final response = path.endsWith('/status')
          ? await client.get(path, queryParameters: body)
          : await client.post(path, data: body);
      if (response['code'] != 0) {
        return IMBoyHttpResponse.failure(
          errCode: response['code'] as int?,
          errMsg: 'Group direct upload failed at $path',
          payload: response['payload'],
        );
      }
      return IMBoyHttpResponse.success(response['payload']);
    },
  );
  expect(result.state, DirectAttachmentApi.stateConfirmed);
  expect(result.objectKey, isNotEmpty);
  return result.objectKey;
}

/// 1x1 白色 PNG（代码生成，非真实照片）。
final List<int> _tinyPng = base64Decode(
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mP8z8'
  'BQDwAEhQGAhKmMIQAAAABJRU5ErkJggg==',
);

void main() {
  late ApiTestClient client;
  bool loggedIn = false;
  String gid = '';

  setUpAll(() async {
    client = ApiTestClient(baseUrl: ApiTestConfig.apiBaseUrl);
    if (!ApiTestConfig.isConfigured ||
        !ApiTestConfig.allowBusinessWrites ||
        ApiTestConfig.targetsProductionOrUnknown) {
      fail('需要隔离测试账号、开发后端及 TEST_ALLOW_API_WRITES=true');
    }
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

    // 2026-08-27 起 attr=join 改为 attr=owner：join 过滤不含当前账号自建群，
    // 连续两轮未命中导致重复建群（见 flow 文档 08-19 漂移记录）。
    final page = await client.get(
      '/api/v1/group/page',
      queryParameters: {'page': 1, 'size': 50, 'attr': 'owner'},
    );
    if (page['code'] == 0) {
      final items = _asList(page['payload']);
      _log('group/page(attr=owner) 返回 ${items.length} 个群');
      // 本地测试账号是多会话共用的：按本 flow 的确切群名匹配，
      // 避免误选其他会话创建的 DEMO-FLOW 前缀群。
      const expectedTitle = 'DEMO-FLOW-20260817-COLLAB';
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
      const newTitle = 'DEMO-FLOW-20260817-COLLAB';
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
        data: {'gid': gid, 'title': newTitle},
      );
      ApiAssert.success(edit, context: '命名测试群');
      _log('已创建测试群 gid=$gid title=$newTitle');
    } else {
      _log('复用 DEMO-FLOW 测试群 gid=$gid');
    }
  });

  tearDownAll(() => client.close());

  test('前置：登录并定位 DEMO-FLOW 测试群', () {
    expect(loggedIn, isTrue);
    expect(gid, isNotEmpty);
  });

  test('群文件闭环：上传 1KB 代码生成文本 → 列表回读 → view_url 授权访问', () async {
    final fileName = '$_prefix-FILE-$_runTs.txt';
    final content =
        'DEMO-FLOW-20260827 local group file upload probe '
        'run=$_runTs ${List.filled(24, '0123456789').join()}';
    final bytes = utf8.encode(content);
    _log('上传文件 $fileName bytes=${bytes.length}');

    final objectKey = await _uploadGroupObject(
      client,
      gid,
      fileName,
      'text/plain',
      bytes,
    );
    final bound = await client.post(
      '/api/v1/group/file/bind',
      data: {
        'gid': gid,
        'file_name': fileName,
        'file_type': 'text/plain',
        'object_key': objectKey,
        'file_size': bytes.length,
        'file_md5': '',
      },
    );
    ApiAssert.success(bound, context: '群文件绑定');

    final listResp = await client.get(
      '/api/v1/group/file/list',
      queryParameters: {'gid': gid, 'page': 1, 'size': 20},
    );
    ApiAssert.success(listResp, context: '群文件列表');
    final file = _findByName(_asList(listResp['payload']), [
      'file_name',
      'name',
      'title',
    ], fileName);
    expect(file, isNotNull, reason: '文件列表回读必须包含新上传文件');
    final view = await client.get(
      '/api/v1/attachment/view_url',
      queryParameters: {'object_key': objectKey},
    );
    ApiAssert.success(view, context: 'view_url 签发');
    final url = (view['payload'] as Map)['url'] as String;
    final dio = Dio(BaseOptions(followRedirects: false));
    try {
      final download = await dio.get<List<int>>(
        url,
        options: Options(responseType: ResponseType.bytes),
      );
      expect(download.data, orderedEquals(bytes));
    } finally {
      dio.close();
    }
  }, timeout: const Timeout(Duration(minutes: 3)));

  test('群相册闭环：创建 → 列表回读 → 照片上传 → 照片列表回读', () async {
    final albumName = '$_prefix-ALBUM-$_runTs';
    final created = await client.post(
      '/api/v1/group_album/create',
      data: {'gid': gid, 'album_name': albumName},
    );
    _log('创建相册 code=${created['code']} msg=${created['msg']}');
    ApiAssert.success(created, context: '创建群相册');
    final payload = created['payload'] as Map?;
    final albumId = payload != null
        ? '${payload['album_id'] ?? payload['id'] ?? ''}'
        : '';
    expect(albumId, isNotEmpty, reason: '创建相册响应缺少 album_id');

    final listResp = await client.get(
      '/api/v1/group_album/list',
      queryParameters: {'gid': gid, 'page': 1, 'size': 20},
    );
    ApiAssert.success(listResp, context: '相册列表');
    final album = _findByName(_asList(listResp['payload']), [
      'album_name',
      'name',
      'title',
    ], albumName);
    expect(album, isNotNull, reason: '相册列表回读必须包含新相册');
    _log('相册列表回读命中 album_id=$albumId');

    final photoName = '$_prefix-PHOTO-$_runTs.png';
    final key = await _uploadGroupObject(
      client,
      gid,
      photoName,
      'image/png',
      _tinyPng,
    );
    final bound = await client.post(
      '/api/v1/group_album/photo/bind',
      data: {
        'gid': gid,
        'album_id': albumId,
        'photo_name': photoName,
        'photo_size': _tinyPng.length,
        'mime_type': 'image/png',
        'sha256': crypto.sha256.convert(_tinyPng).toString(),
        'object_key': key,
      },
    );
    ApiAssert.success(bound, context: '群相册照片绑定');

    final photos = await client.get(
      '/api/v1/group_album/photo/list',
      queryParameters: {'album_id': albumId, 'page': 1, 'size': 20},
    );
    ApiAssert.success(photos, context: '照片列表');
    final photo = _findByName(_asList(photos['payload']), [
      'photo_name',
      'name',
      'title',
    ], photoName);
    expect(photo, isNotNull, reason: '照片列表回读必须包含新照片');
    _log('照片列表回读命中 photo_id=${photo?['photo_id'] ?? photo?['id']}');
  }, timeout: const Timeout(Duration(minutes: 3)));
}
