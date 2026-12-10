import 'package:dio/dio.dart';
import 'package:imboy/component/http/http_client.dart';
import 'package:imboy/component/http/http_request_policy.dart';
import 'package:imboy/component/http/http_response.dart';
import 'package:sqflite_common/sqlite_api.dart';

typedef EnterpriseNotice = ({String id, String title, String body});

class EnterpriseNoticeInbox {
  EnterpriseNoticeInbox(this._db, this._requireCurrent, {this.cancel});

  final Database _db;
  final void Function() _requireCurrent;
  final CancelToken? cancel;
  static const _table = 'enterprise_notice_inbox';
  static const _endpoint = '/api/v1/user/enterprise_notices';

  Options get _options => Options(
    extra: {httpRequestGuard: _requireCurrent, httpNoAutoRetry: true},
  );

  Future<void> deliver(
    Future<bool> Function(EnterpriseNotice notice) present, {
    Future<List<EnterpriseNotice>> Function()? fetch,
    Future<void> Function(List<String>)? sendConfirmation,
  }) async {
    Object? confirmationError;
    StackTrace? confirmationStack;
    final send = sendConfirmation ?? _sendConfirmation;
    while (true) {
      final notice = await _next();
      _requireCurrent();
      final presented = notice != null && await present(notice);
      if (confirmationError == null) {
        try {
          await _flush(send);
        } catch (error, stack) {
          _requireCurrent();
          confirmationError = error;
          confirmationStack = stack;
        }
      }
      if (presented) continue;
      if (confirmationError != null) {
        Error.throwWithStackTrace(confirmationError, confirmationStack!);
      }
      if (notice != null) return;
      _requireCurrent();
      final received = await (fetch ?? _fetch)();
      if (received.isEmpty || !await _persist(received)) return;
    }
  }

  Future<void> acknowledge(String id) async {
    _requireCurrent();
    final updated = await _db.update(
      _table,
      {'state': 1, 'title': '', 'body': ''},
      where: 'id = ? AND state = 0',
      whereArgs: [id],
    );
    if (updated != 1) throw StateError('Enterprise notice is missing');
    _requireCurrent();
  }

  Future<EnterpriseNotice?> _next() async {
    _requireCurrent();
    final rows = await _db.query(
      _table,
      where: 'state = 0',
      orderBy: 'rowid',
      limit: 1,
    );
    return rows.isEmpty ? null : _decode(rows.single);
  }

  Future<bool> _persist(List<EnterpriseNotice> notices) =>
      _db.transaction((tx) async {
        _requireCurrent();
        var added = false;
        for (final notice in notices) {
          _requireCurrent();
          final rows = await tx.query(
            _table,
            columns: ['id'],
            where: 'id = ?',
            whereArgs: [notice.id],
          );
          if (rows.isNotEmpty) continue;
          await tx.insert(_table, {
            'id': notice.id,
            'title': notice.title,
            'body': notice.body,
          });
          added = true;
        }
        _requireCurrent();
        return added;
      });

  Future<void> _flush(Future<void> Function(List<String>) send) async {
    while (true) {
      _requireCurrent();
      final rows = await _db.query(
        _table,
        columns: ['id'],
        where: 'state = 1',
        orderBy: 'rowid',
        limit: 20,
      );
      if (rows.isEmpty) return;
      final ids = [for (final row in rows) row['id']! as String];
      _requireCurrent();
      await send(ids);
      _requireCurrent();
      await _db.update(
        _table,
        {'state': 2},
        where:
            'state = 1 AND id IN (${List.filled(ids.length, '?').join(',')})',
        whereArgs: ids,
      );
    }
  }

  Future<List<EnterpriseNotice>> _fetch() async {
    final response = await HttpClient.client.get(
      _endpoint,
      options: _options,
      cancelToken: cancel,
    );
    if (!response.ok) {
      throw StateError('Enterprise notice fetch failed (${response.code})');
    }
    final rows =
        IMBoyHttpResponse.payloadAsMap(response.payload)['list'] as List;
    return [
      for (final row in rows) _decode(Map<String, Object?>.from(row as Map)),
    ];
  }

  Future<void> _sendConfirmation(List<String> ids) async {
    final response = await HttpClient.client.post(
      '$_endpoint/confirm',
      data: {'ids': ids},
      options: _options,
      cancelToken: cancel,
    );
    if (!response.ok) {
      throw StateError(
        'Enterprise notice confirmation failed (${response.code})',
      );
    }
  }

  static EnterpriseNotice _decode(Map<String, Object?> row) => (
    id: row['id']! as String,
    title: row['title']! as String,
    body: row['body']! as String,
  );
}
