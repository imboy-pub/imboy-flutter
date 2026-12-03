/// Authenticated business response. Presigned URLs and headers stay in memory.
class CsDirectAssetSession {
  const CsDirectAssetSession._(
    this.key,
    this.attempt,
    this.state,
    this.grant,
    this.rejectedAttempt,
  );

  final String key;
  final int? attempt;
  final String state;
  final CsDirectAssetGrant? grant;
  final int? rejectedAttempt;

  static int? positiveInteger(Object? value) {
    if (value is int) return value > 0 ? value : null;
    if (value is! String || !RegExp(r'^[1-9][0-9]*$').hasMatch(value)) {
      return null;
    }
    return int.tryParse(value);
  }

  factory CsDirectAssetSession.parse(Object? payload, {String? expectedKey}) {
    if (payload is! Map) throw const FormatException('invalid upload session');
    final key = payload['object_key'];
    final rawState = payload['session_state'];
    final state = payload['direct_state'] == 'CONFIRMED'
        ? 'confirmed'
        : rawState == 'GRANTED'
        ? 'registered'
        : rawState;
    final rawAttempt = payload['attempt_id'];
    final attempt = positiveInteger(rawAttempt);
    if (key is! String ||
        key.isEmpty ||
        key.length > 512 ||
        key.contains('..') ||
        (expectedKey != null && key != expectedKey) ||
        !const {
          'registered',
          'confirmed',
          'rejected',
          'expired',
        }.contains(state) ||
        (rawAttempt != null && attempt == null)) {
      throw const FormatException('invalid upload binding');
    }
    final raw = payload['upload'];
    return CsDirectAssetSession._(
      key,
      attempt,
      state as String,
      raw == null ? null : CsDirectAssetGrant.parse(raw),
      payload['attempt_state'] == 'REJECTED'
          ? positiveInteger(payload['attempt_status_id'])
          : null,
    );
  }
}

class CsDirectAssetGrant {
  const CsDirectAssetGrant._(this.target, this.headers);
  final Uri target;
  final Map<String, String> headers;

  factory CsDirectAssetGrant.parse(Object? raw) {
    if (raw is! Map || raw['method'] != 'PUT' || raw['transport'] != 's3_put') {
      throw const FormatException('invalid storage transport');
    }
    final url = raw['url'];
    if (url is! String) throw const FormatException('invalid storage URL');
    final uri = Uri.tryParse(url);
    if (uri == null ||
        url.trim() != url ||
        url.contains('\\') ||
        !uri.hasAuthority ||
        uri.userInfo.isNotEmpty ||
        uri.hasFragment ||
        !(uri.scheme == 'https' ||
            (uri.scheme == 'http' &&
                const {'localhost', '127.0.0.1'}.contains(uri.host)))) {
      throw const FormatException('invalid storage target');
    }
    final headers = <String, String>{};
    void add(Object? name, Object? value) {
      final key = name is String ? name.toLowerCase() : '';
      if (!const {'content-type', 'x-amz-checksum-sha256'}.contains(key) ||
          headers.containsKey(key) ||
          value is! String ||
          value.isEmpty ||
          RegExp(r'[\x00-\x1f\x7f]').hasMatch(value)) {
        throw const FormatException('invalid storage header');
      }
      headers[key] = value;
    }

    final entries = raw['required_headers'];
    if (entries is Map) {
      entries.forEach(add);
    } else if (entries is List) {
      for (final entry in entries) {
        if (entry is! Map) {
          throw const FormatException('invalid storage headers');
        }
        add(entry['key'], entry['value']);
      }
    }
    if (headers.length != 2) {
      throw const FormatException('missing storage headers');
    }
    return CsDirectAssetGrant._(uri, Map.unmodifiable(headers));
  }
}
