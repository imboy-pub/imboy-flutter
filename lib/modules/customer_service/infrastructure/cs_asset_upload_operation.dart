import 'dart:convert';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:imboy/service/auth_session_scope.dart';
import 'package:imboy/service/web_writer_gate.dart';
import 'package:imboy/component/http/http_retry_interceptor.dart';
import 'package:imboy/service/account_local_task_registry.dart';
import 'package:imboy/modules/enterprise/domain/enterprise_models.dart';
import 'package:imboy/modules/enterprise/infrastructure/enterprise_api.dart';

import 'cs_asset_put_transport.dart';
import 'cs_asset_content.dart';
import 'cs_direct_asset_session.dart';

import 'package:imboy/service/account_draft_store.dart';
import 'package:imboy/service/talk_record/talk_record_platform_adapters.dart'
    show TalkRecordIds;

enum CsAssetUploadStage {
  preparing,
  presigning,
  uploading,
  confirming,
  complete,
  cancelled,
  failed,
  unknown,
}

enum CsAssetOperationFailure {
  cancelled,
  scopeChanged,
  sizeRejected,
  putRejected,
  requestFailed,
  alreadyStarted,
  confirmationRejected,
}

class CsAssetOperationException implements Exception {
  const CsAssetOperationException(
    this.failure, {
    this.status,
    required this.requestStarted,
  });
  final CsAssetOperationFailure failure;
  final int? status;
  final bool requestStarted;
  bool get isBusinessAuthorizationRefused =>
      failure == CsAssetOperationFailure.requestFailed &&
      (status == 401 || status == 403);
  @override
  String toString() => 'asset operation ${failure.name}';
}

class CsAssetUploadOperation {
  CsAssetUploadOperation({bool Function()? isCurrent, this.onChanged})
    : _isCurrent = isCurrent ?? (() => true);
  final bool Function() _isCurrent;
  final void Function()? onChanged;
  final CancelToken _cancel = CancelToken();
  CsAssetUploadStage stage = CsAssetUploadStage.preparing;
  int sentBytes = 0, totalBytes = 0;

  /// 最近一次失败的**判定事实**（失败阶段、服务端状态码）。
  ///
  /// 只用于把「请求取值不成立」与服务端拒绝对调用方解释清楚（文案分类 +
  /// 现场排查），不参与 [canRetry] 判定——重试语义仍由 `_retryable` 决定。
  CsAssetOperationFailure? lastFailure;
  int? lastStatus;
  bool requestStarted = false, _used = false;
  bool _retryable = true;
  bool _notifying = false;
  bool get canRetry =>
      _current && (!requestStarted || (_retryable && !_cancel.isCancelled));
  bool Function()? _scopeGuard;
  bool Function()? _accountIsCurrent;
  void bindScope(bool Function() guard) {
    if (_used || _scopeGuard != null) {
      throw const CsAssetOperationException(
        CsAssetOperationFailure.alreadyStarted,
        requestStarted: false,
      );
    }
    _scopeGuard = guard;
  }

  bool get _current =>
      (!kIsWeb || isWebWriterReady) &&
      (_accountIsCurrent?.call() ?? true) &&
      _isCurrent() &&
      (_scopeGuard?.call() ?? true);
  void cancel() {
    if (_cancel.isCancelled ||
        (stage == CsAssetUploadStage.complete && !_notifying) ||
        stage == CsAssetUploadStage.failed) {
      return;
    }
    _cancel.cancel();
    _stage(
      requestStarted
          ? CsAssetUploadStage.unknown
          : CsAssetUploadStage.cancelled,
    );
  }

  void _stage(CsAssetUploadStage next) {
    if (stage == next) return;
    stage = next;
    if (!_current) return;
    final wasNotifying = _notifying;
    _notifying = true;
    try {
      onChanged?.call();
    } finally {
      _notifying = wasNotifying;
    }
  }

  void check() {
    if (!_current || _cancel.isCancelled) {
      _stage(
        requestStarted
            ? CsAssetUploadStage.unknown
            : CsAssetUploadStage.cancelled,
      );
      throw CsAssetOperationException(
        _cancel.isCancelled
            ? CsAssetOperationFailure.cancelled
            : CsAssetOperationFailure.scopeChanged,
        requestStarted: requestStarted,
      );
    }
  }

  void begin(int size) {
    check();
    if (_used) {
      throw CsAssetOperationException(
        CsAssetOperationFailure.alreadyStarted,
        requestStarted: requestStarted,
      );
    }
    _used = true;
    if (size <= 0 || size > 25 * 1024 * 1024) {
      lastFailure = CsAssetOperationFailure.sizeRejected;
      _stage(CsAssetUploadStage.failed);
      throw const CsAssetOperationException(
        CsAssetOperationFailure.sizeRejected,
        requestStarted: false,
      );
    }
    totalBytes = size;
  }

  void _request(CsAssetUploadStage next) {
    check();
    _stage(next);
    check();
    requestStarted = true;
    _retryable = false;
  }

  void progress(int sent, int total) {
    if (!_current || _cancel.isCancelled) return;
    sentBytes = sent.clamp(0, totalBytes);
    onChanged?.call();
  }

  Future<EnterpriseAsset> upload({
    required EnterpriseApi api,
    required CsAssetPutTransport Function() transportFactory,
    required String org,
    required String workspace,
    required String conversation,
    required String mime,
    required Uint8List bytes,
    required String fileName,
  }) => AccountLocalTaskRegistry.instance.run<EnterpriseAsset>(
    AccountLocalTaskOwner.capture(),
    onCancel: cancel,
    operation: (task) async {
      task.throwIfCancelled();
      {
        final session = authSessionReader.current;
        final endpoint = api.dio.options.baseUrl.isEmpty
            ? task.owner.endpoint
            : api.dio.options.baseUrl;
        _accountIsCurrent = () {
          final owner = AccountLocalTaskOwner.capture();
          return (!kIsWeb || isWebWriterReady) &&
              !task.isCancelled &&
              authSessionReader.isCurrent(session) &&
              owner == task.owner &&
              (api.dio.options.baseUrl.isEmpty
                      ? owner.endpoint
                      : api.dio.options.baseUrl) ==
                  endpoint;
        };
      }
      begin(bytes.length);
      final input = _CsUploadInput(
        org,
        workspace,
        conversation,
        mime,
        Uint8List.fromList(bytes).asUnmodifiableView(),
        fileName,
      );
      api.dio.interceptors.removeWhere(
        (i) => i is HttpRetryInterceptor || i is LogInterceptor,
      );
      try {
        return await _perform(api, transportFactory, input);
      } on CsAssetOperationException {
        rethrow;
      } on Object catch (error) {
        check();
        return _fail(error);
      }
    },
  );

  Future<EnterpriseAsset> _perform(
    EnterpriseApi api,
    CsAssetPutTransport Function() factory,
    _CsUploadInput input,
  ) async {
    final hash = sha256.convert(input.bytes).toString();
    final owner = AccountLocalTaskOwner.capture();
    final fingerprint = sha256.convert(
      utf8.encode(
        jsonEncode([
          input.org,
          input.workspace,
          input.conversation,
          input.mime,
          input.fileName,
          hash,
        ]),
      ),
    );
    final journalKey = owner.preferenceKey('cs_asset_direct_v1:$fingerprint');
    if (!_activeJournals.add(journalKey)) {
      throw const CsAssetOperationException(
        CsAssetOperationFailure.alreadyStarted,
        requestStarted: false,
      );
    }
    try {
      final store = AccountDraftStore.capture('cs-asset-direct', journalKey);
      final saved = store.read().text;
      final checkpoint = saved.isEmpty
          ? <String, dynamic>{'id': TalkRecordIds.newUuidV4()}
          : jsonDecode(saved) as Map<String, dynamic>;
      Future<void> save() async {
        check();
        await store.save(jsonEncode(checkpoint));
        check();
      }

      final oldKey = checkpoint['object_key'] as String?;
      if (saved.isEmpty) await save();
      Future<CsDirectAssetSession> session(
        String operation, {
        String? objectKey,
      }) async {
        _request(CsAssetUploadStage.presigning);
        final response = await api.post(
          '/api/v1/enterprise/organizations/${input.org}/assets/presign',
          data: {
            'workspace_id': input.workspace,
            'operation': operation,
            'object_key': ?objectKey,
            if (operation == 'status')
              'attempt_id': ?(checkpoint['attempt'] as int?),
            if (operation == 'register') ...{
              'client_upload_id': checkpoint['id'],
              'conversation_id': input.conversation,
              'mime': input.mime,
              'object_hash': hash,
              'size_bytes': input.bytes.length,
              if (input.fileName.isNotEmpty) 'file_name': input.fileName,
            },
          },
          cancelToken: _cancel,
        );
        check();
        if (!response.ok) {
          throw EnterpriseApiException(response.code, 'upload session refused');
        }
        return CsDirectAssetSession.parse(
          response.payload,
          expectedKey: objectKey,
        );
      }

      var ticket = oldKey == null
          ? await session('register')
          : await session('status', objectKey: oldKey);
      checkpoint['object_key'] = ticket.key;
      await save();
      if (ticket.state == 'rejected' || ticket.state == 'expired') {
        await store.clear();
        _stage(CsAssetUploadStage.failed);
        throw const CsAssetOperationException(
          CsAssetOperationFailure.confirmationRejected,
          requestStarted: true,
        );
      }
      final rejectedAttempt = ticket.rejectedAttempt;
      final restartAttempt =
          ticket.state != 'confirmed' &&
          rejectedAttempt != null &&
          rejectedAttempt == checkpoint['attempt'];
      if (restartAttempt) {
        checkpoint.remove('put_done');
        await save();
      }
      if (ticket.state != 'confirmed' && checkpoint['put_done'] != true) {
        if (restartAttempt || ticket.grant == null) {
          ticket = await session('renew', objectKey: ticket.key);
        }
      }
      // Another caller can complete the same logical asset while renew runs.
      if (ticket.state != 'confirmed' && checkpoint['put_done'] != true) {
        final grant = ticket.grant;
        if (grant == null ||
            ticket.attempt == null ||
            grant.headers['content-type'] != input.mime) {
          throw const FormatException('missing direct upload attempt');
        }
        checkpoint['attempt'] = ticket.attempt;
        await save();
        final transport = factory();
        try {
          _request(CsAssetUploadStage.uploading);
          await transport.putDirect(
            url: grant.target.toString(),
            permittedOrigin: grant.target,
            bytes: input.bytes,
            requiredHeaders: grant.headers,
            cancelToken: _cancel,
            onSendProgress: progress,
          );
        } finally {
          transport.close();
        }
        check();
        checkpoint['put_done'] = true;
        await save();
      }
      _request(CsAssetUploadStage.confirming);
      final asset = await _confirm(
        api,
        ticket.key,
        checkpoint['attempt'] as int?,
        input,
        hash,
      );
      check();
      await store.clear();
      check();
      _stage(CsAssetUploadStage.complete);
      check();
      return asset;
    } finally {
      _activeJournals.remove(journalKey);
    }
  }

  static final Set<String> _activeJournals = {};

  Future<EnterpriseAsset> _confirm(
    EnterpriseApi api,
    String objectKey,
    int? attempt,
    _CsUploadInput input,
    String hash,
  ) async {
    sendConfirmation() => api.post(
      '/api/v1/enterprise/organizations/${input.org}/assets/confirm',
      data: {
        'workspace_id': input.workspace,
        'object_key': objectKey,
        'attempt_id': ?attempt,
      },
      cancelToken: _cancel,
    );
    var response = await sendConfirmation();
    check();
    for (final seconds in const [1, 2, 4, 6, 8]) {
      if (response.ok ||
          response.code != 409 ||
          response.msg != 'proof_pending') {
        break;
      }
      await Future<void>.delayed(Duration(seconds: seconds));
      check();
      response = await sendConfirmation();
      check();
    }
    if (!response.ok) {
      throw EnterpriseApiException(
        response.code,
        'asset confirmation rejected',
      );
    }
    final raw = response.payload;
    final rawId = raw is Map ? raw['asset_id'] : null;
    final rawConv = raw is Map ? raw['conversation_id'] : null;
    if (raw is! Map ||
        !(rawId is int || rawId is String) ||
        !CsVerifiedAssetContent.isAssetId(rawId.toString()) ||
        !_boundId(rawConv, input.conversation) ||
        raw['status'] != 'active' ||
        raw['object_hash'] != hash ||
        raw['mime'] != input.mime ||
        CsDirectAssetSession.positiveInteger(raw['size_bytes']) !=
            input.bytes.length) {
      _stage(CsAssetUploadStage.unknown);
      throw const CsAssetOperationException(
        CsAssetOperationFailure.confirmationRejected,
        requestStarted: true,
      );
    }
    // Organization is the frozen authenticated request scope, not a server view field.
    return EnterpriseAsset(
      id: rawId.toString(),
      organizationId: input.org,
      conversationId: input.conversation,
      status: 'active',
      mime: input.mime,
      size: input.bytes.length,
    );
  }

  bool _boundId(Object? raw, String expected) {
    final text = raw is String
        ? raw
        : raw is int
        ? raw.toString()
        : '';
    return CsVerifiedAssetContent.isAssetId(text) && text == expected;
  }

  Never _fail(Object error) {
    final storagePut = error is CsAssetPutException;
    final status = error is EnterpriseApiException
        ? error.code
        : storagePut
        ? error.status
        : null;
    final definite = status != null && status >= 400 && status < 500;
    // 400/404/415/422 是「请求取值或目标不成立」——同一份字节重试必然再次
    // 被拒（mime/大小/文件名越界），只给「停止」不给误导性重试入口；
    // 409/410（凭证过期、hash 冲突）可由一次新的 presign 恢复，保持可重试。
    final retriable =
        status != 400 && status != 404 && status != 415 && status != 422;
    final failure = storagePut
        ? CsAssetOperationFailure.putRejected
        : CsAssetOperationFailure.requestFailed;
    final exception = CsAssetOperationException(
      failure,
      status: status,
      requestStarted: requestStarted,
    );
    _retryable =
        _current &&
        (definite || storagePut || error is DioException) &&
        retriable &&
        !exception.isBusinessAuthorizationRefused;
    lastFailure = failure;
    lastStatus = status;
    _stage(
      definite || _retryable
          ? CsAssetUploadStage.failed
          : CsAssetUploadStage.unknown,
    );
    throw exception;
  }
}

class _CsUploadInput {
  const _CsUploadInput(
    this.org,
    this.workspace,
    this.conversation,
    this.mime,
    this.bytes,
    this.fileName,
  );
  final String org, workspace, conversation, mime, fileName;
  final Uint8List bytes;
}
