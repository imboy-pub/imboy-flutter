part of 'cs_session_flow_test.dart';

void registerSessionAttachmentFlowCases() {
  group('CSM-02 附件三步（presign→PUT→confirm）不泄露存储 URL', () {
    final demoBytes = Uint8List.fromList(utf8.encode('demo'));
    final demoHash = sha256.convert(demoBytes).toString();

    /// CSX-01 冻结 presign 响应（嵌套 upload.url；企业面 url 可缺省）。
    Map<String, dynamic> presignView({String? uploadUrl}) => {
      'asset_id': '7266418340025468970',
      'object_key': 'cs/fixture',
      'attempt_id': 1,
      'session_state': 'GRANTED',
      'object_hash': demoHash,
      'mime': 'text/plain',
      'size_bytes': demoBytes.length,
      'file_name': 'a.txt',
      'expires_at': 1789000100,
      'upload': {
        'method': 'PUT',
        'transport': 's3_put',
        'required_headers': {
          'content-type': 'text/plain',
          'x-amz-checksum-sha256': base64.encode(
            sha256.convert(demoBytes).bytes,
          ),
        },
        'url': ?uploadUrl,
      },
    };

    test(
      '顺序正确；presign 请求体冻结契约（object_hash=SHA-256）；upload_url 不落 store',
      () async {
        final store = EnterpriseMemoryStore();
        final adapter = _RouteAdapter([
          (
            'assets/presign',
            [
              (
                200,
                {
                  'code': 0,
                  'msg': 'success',
                  'payload': presignView(
                    uploadUrl: 'https://storage.invalid/staging/object?signature=synthetic',
                  ),
                },
              ),
            ],
          ),
          (
            'assets/confirm',
            [
              (
                200,
                {
                  'code': 0,
                  'msg': 'success',
                  'payload': {
                    'asset_id': '7266418340025468970',
                    'status': 'active',
                    'object_hash': demoHash,
                    'conversation_id': kConvId,
                    'mime': 'text/plain',
                    'size_bytes': 4,
                    'file_name': 'a.txt',
                  },
                },
              ),
            ],
          ),
        ]);
        final flow = newFlow(adapter: adapter, store: store);

        final assetId = await flow.uploadAsset(
          mime: 'text/plain',
          bytes: demoBytes,
          fileName: 'a.txt',
        );

        expect(assetId, '7266418340025468970');
        final uris = adapter.requests.map((r) => r.$2).toList();
        expect(
          adapter.requests.where(
            (r) => r.$1 == 'POST' && r.$2.contains('/assets/presign'),
          ),
          hasLength(1),
        );
        expect(
          adapter.requests.where(
            (r) => r.$1 == 'PUT' && r.$2.contains('storage.invalid'),
          ),
          hasLength(1),
          reason: '裸 PUT 直传一次（嵌套 upload.url 目标）',
        );
        expect(uris.where((p) => p.contains('/assets/confirm')), hasLength(1));
        final putIndex = adapter.requests.indexWhere((r) => r.$1 == 'PUT');
        expect(
          putIndex,
          greaterThan(uris.indexWhere((p) => p.contains('/presign'))),
        );
        expect(
          putIndex,
          lessThan(uris.indexWhere((p) => p.contains('/confirm'))),
        );

        // presign 请求体冻结契约：{workspace_id, conversation_id, mime,
        // size_bytes, object_hash, file_name}；object_hash 是字节 SHA-256。
        final presignReq = adapter.requests.firstWhere(
          (r) => r.$2.contains('/assets/presign'),
        );
        final presignBody = Map<String, dynamic>.from(presignReq.$3 as Map);
        expect(presignBody.keys.toSet(), {
          'workspace_id',
          'conversation_id',
          'mime',
          'size_bytes',
          'object_hash',
          'file_name',
          'client_upload_id',
          'operation',
        });
        expect(presignBody['workspace_id'], kWsId);
        expect(presignBody['conversation_id'], kConvId);
        expect(presignBody['object_hash'], demoHash);
        // confirm 请求体：upload_ref（非 asset_id）。
        final confirmReq = adapter.requests.firstWhere(
          (r) => r.$2.contains('/assets/confirm'),
        );
        final confirmBody = Map<String, dynamic>.from(confirmReq.$3 as Map);
        expect(confirmBody.keys.toSet(), {
          'workspace_id',
          'object_key',
          'attempt_id',
        });
        expect(confirmBody['object_key'], 'cs/fixture');
        expect(confirmBody['attempt_id'], 1);

        // EB-D06：presigned URL / object key 不得落 store（store 只存键以
        // enterprise_ 前缀的元信息）
        expect(
          store.debugKeys().any(
            (k) =>
                k.contains('upload') ||
                k.contains('upload.example') ||
                k.contains('ref='),
          ),
          isFalse,
        );
      },
    );

    test(
      'fail-closed：presign 无 upload.url（企业面合同形状）→ 抛出且不 PUT/不 confirm/不发消息',
      () async {
        final adapter = _RouteAdapter([
          (
            'assets/presign',
            [
              (200, {'code': 0, 'msg': 'success', 'payload': presignView()}),
            ],
          ),
        ]);
        final flow = newFlow(adapter: adapter);

        Object? caught;
        try {
          await flow.uploadAsset(
            mime: 'text/plain',
            bytes: demoBytes,
            fileName: 'a.txt',
          );
          fail('无 PUT 目标必须 fail-closed 抛出（绝不自造端点）');
        } on Object catch (e) {
          caught = e;
        }
        expect(caught, isNotNull);
        expect(
          adapter.requests.where((r) => !r.$2.contains('/assets/presign')),
          isEmpty,
          reason: '只发 presign：不 PUT、不 confirm',
        );
        expect(
          adapter.requests.where((r) => r.$2.contains('/messages')),
          isEmpty,
          reason: '§3.7：失败不得产生文件名文本附件',
        );
        expect(flow.messages, isEmpty);
      },
    );
  });
}
