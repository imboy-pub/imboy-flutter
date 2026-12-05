part of 'cs_api_contract_test.dart';

_RecordingAdapter _useAdapter(int statusCode, Map<String, dynamic> body) {
  final adapter = _RecordingAdapter(statusCode, body);
  HttpClient.adapterForTest = adapter;
  addTearDown(() => HttpClient.adapterForTest = null);
  return adapter;
}

void registerApiAttachmentContractCases() {
  group('CSX-01 附件三步冻结契约（presign → 裸 PUT → confirm）', () {
    final bytes = utf8.encode('demo-bytes');
    final objectHash = sha256.convert(bytes).toString(); // 64 位小写 hex（后端复核口径）

    Map<String, dynamic> presignPayload({String? uploadUrl}) => {
      'asset_id': '7266418340025468970',
      'object_key': 'cs/fixture',
      'attempt_id': 1,
      'session_state': 'GRANTED',
      'object_hash': objectHash,
      'mime': 'text/plain',
      'size_bytes': bytes.length,
      'file_name': 'a.txt',
      'retain_until': null,
      'expires_at': 1789000100,
      'upload': {
        'method': 'PUT',
        'transport': 's3_put',
        'required_headers': {
          'content-type': 'text/plain',
          'x-amz-checksum-sha256': base64.encode(sha256.convert(bytes).bytes),
        },
        'url': ?uploadUrl,
      },
    };

    test('presign 请求体键白名单 == 冻结契约；object_hash 是字节 SHA-256', () async {
      final adapter = _useAdapter(
        200,
        okEnvelope(payload: presignPayload(uploadUrl: null)),
      );

      // 企业面 presign_view 恒无 upload.url —— 先只验 presign 请求体。
      final enterpriseApi = EnterpriseApi();
      await enterpriseApi.presignAsset(
        orgId,
        workspaceId: '7266418340025468921',
        conversationId: '7266418340025468950',
        mime: 'text/plain',
        sizeBytes: bytes.length,
        objectHash: objectHash,
        fileName: 'a.txt',
      );

      final req = adapter.requests.single;
      expect(req.$1, 'POST');
      expect(req.$2, '/api/v1/enterprise/organizations/$orgId/assets/presign');
      final body = Map<String, dynamic>.from(req.$3 as Map);
      // 旧键形 {file_name, mime, size}（缺 conversation_id/size_bytes/
      // object_hash）必 422——历史断链形状，禁止回归。
      expect(body.keys.toSet(), {
        'workspace_id',
        'conversation_id',
        'mime',
        'size_bytes',
        'object_hash',
        'file_name',
      });
      expect(body['conversation_id'], '7266418340025468950');
      expect(body['size_bytes'], bytes.length);
      expect(body['object_hash'], objectHash);
      expect(
        RegExp(r'^[0-9a-f]{64}$').hasMatch(body['object_hash'] as String),
        isTrue,
        reason: 'object_hash = 64 位小写 hex SHA-256',
      );
    });

    test(
      '三步顺序：presign → 裸 PUT（嵌套 upload.url，octet-stream）→ confirm（upload_ref）',
      () async {
        final adapter = _useAdapter(
          200,
          okEnvelope(
            payload: presignPayload(
              uploadUrl:
                  'https://storage.invalid/staging/object?signature=synthetic',
            ),
          ),
        );
        final api = CsApi(
          assetApiFactory: () =>
              EnterpriseApi()..dio.options.baseUrl = 'https://member.invalid',
          putTransportFactory: () => CsAssetPutTransport(adapter: adapter),
        );

        final asset = await api.uploadEnterpriseAsset(
          orgId,
          workspaceId: '7266418340025468921',
          conversationId: '7266418340025468950',
          mime: 'text/plain',
          bytes: Uint8List.fromList(bytes),
          fileName: 'a.txt',
        );

        expect(asset.id, '7266418340025468970');
        final reqs = adapter.requests;
        expect(reqs, hasLength(3));
        expect(reqs[0].$1, 'POST');
        expect(reqs[0].$2, contains('/assets/presign'));
        // 裸 PUT：目标是 presign 嵌套 upload.url（非 flat upload_url 键）。
        expect(reqs[1].$1, 'PUT');
        expect(adapter.uris[1], contains('storage.invalid'));
        // confirm 以业务身份确认同一 object_key 和 attempt_id。
        expect(reqs[2].$1, 'POST');
        expect(reqs[2].$2, contains('/assets/confirm'));
        final confirmBody = Map<String, dynamic>.from(reqs[2].$3 as Map);
        expect(confirmBody.keys.toSet(), {
          'workspace_id',
          'object_key',
          'attempt_id',
        });
        expect(confirmBody['object_key'], 'cs/fixture');
        expect(confirmBody['attempt_id'], 1);
      },
    );

    test(
      'fail-closed：presign 无 upload.url（企业面合同形状）→ 不 PUT、不 confirm',
      () async {
        final adapter = _useAdapter(
          200,
          okEnvelope(payload: presignPayload(uploadUrl: null)),
        );
        final api = CsApi();

        Object? caught;
        try {
          await api.uploadEnterpriseAsset(
            orgId,
            workspaceId: '7266418340025468921',
            conversationId: '7266418340025468950',
            mime: 'text/plain',
            bytes: Uint8List.fromList(bytes),
            fileName: 'a.txt',
          );
          fail('无 PUT 目标必须 fail-closed 抛出（绝不自造端点）');
        } on CsApiException catch (e) {
          caught = e;
        }
        expect(caught, isNotNull);
        // 只有 presign 一条请求：绝不对未知端点 PUT 字节、绝不 confirm 未
        // 上传完成的资产。
        expect(adapter.requests, hasLength(1));
        expect(adapter.requests.single.$2, contains('/assets/presign'));
      },
    );

    test('嵌套 upload.url 校验：非 http(s) 目标一律拒绝（fail-closed）', () async {
      final adapter = _useAdapter(
        200,
        okEnvelope(payload: presignPayload(uploadUrl: 'ftp://insecure/put')),
      );
      final api = CsApi();

      await expectLater(
        api.uploadEnterpriseAsset(
          orgId,
          workspaceId: '7266418345468921',
          conversationId: '7266418345468950',
          mime: 'text/plain',
          bytes: Uint8List.fromList(bytes),
          fileName: 'a.txt',
        ),
        throwsA(isA<CsApiException>()),
      );
      expect(adapter.requests, hasLength(1), reason: '不 PUT 到非 http(s)');
    });
  });
}
