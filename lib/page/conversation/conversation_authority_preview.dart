part of 'conversation_provider.dart';

int _parseAuthoritativeServerTs(dynamic rawTs) {
  final ts = parseModelInt(rawTs);
  if (ts > 0) return ts;
  return parseModelDateTime(
    rawTs,
    defaultValue: DateTime.fromMillisecondsSinceEpoch(0),
  ).millisecondsSinceEpoch;
}

String _resolveAuthoritativeMsgType(
  Map<String, dynamic> lastMsg, {
  bool direct = false,
  String? knownType,
}) {
  final payload = parseModelJsonMap(lastMsg['payload']) ?? <String, dynamic>{};
  // ⚠️ 不要把 `lastMsg['type']` 加进这条回退链：那是**通道类型**（C2C/C2G），
  // 不是消息内容类型。原实现末档正是它 —— 一旦 msg_type 缺失（旧消息），
  // 会话的 msgType 就被写成字面量 `C2G`，渲染层任何类型判断都认不出来。
  final msgType = parseModelString(lastMsg['msg_type'] ?? payload['msg_type']);
  if (msgType.isNotEmpty) return msgType;
  if (direct && _isImagePreviewType(knownType)) return knownType!;
  if (direct && _isLegacyImagePreview(payload.isEmpty ? lastMsg : payload)) {
    return MessageType.image;
  }
  final text = parseModelString(lastMsg['text'] ?? payload['text']);
  return text.isNotEmpty ? 'text' : '';
}

String _resolveAuthoritativeSubtitle(
  Map<String, dynamic> lastMsg,
  String msgType,
) {
  final payload = parseModelJsonMap(lastMsg['payload']) ?? <String, dynamic>{};
  if (_isImagePreviewType(msgType)) {
    return _hasExplicitEmptyPreview(lastMsg)
        ? ''
        : messagePreviewText(msgType, payload);
  }
  final text = parseModelString(lastMsg['text'] ?? payload['text']);
  if (text.isNotEmpty) return text;
  if (msgType == MessageType.text || msgType == MessageType.quote) {
    return parseModelString(lastMsg['content'] ?? payload['content']);
  }
  return '';
}

String _resolveAuthoritativeAvatar(Map<String, dynamic> lastMsg) {
  final payload = parseModelJsonMap(lastMsg['payload']) ?? <String, dynamic>{};
  return parseModelString(
    lastMsg['avatar'] ??
        lastMsg['from_avatar'] ??
        payload['avatar'] ??
        payload['from_avatar'],
  );
}
