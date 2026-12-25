part of 'resumable_attachment_uploader.dart';

/// 按相册资产标识导出字节；[origin] 为 true 时导出原图字节，否则导出标准派生文件字节。
typedef AssetRecoveryBytesLoader = Future<Uint8List?> Function(
  String assetId, {
  required bool origin,
});

Future<Uint8List?> _defaultAssetRecoveryBytes(
  String assetId, {
  required bool origin,
}) async {
  if (kIsWeb) return null;
  final entity = await photo_manager.AssetEntity.fromId(assetId);
  if (entity == null) return null;
  final file = origin ? await entity.originFile : await entity.file;
  if (file == null) return null;
  return file.readAsBytes();
}

extension BusinessRecoverySourceRestore on ResumableAttachmentUploader {
  /// 缓存丢失且任务未由服务端确认时，按持久化的源标识重新取得原始字节。
  ///
  /// 只有与任务 `plainSize` + `plainSha256` 完全匹配的候选才会返回；全部候选
  /// 不可用或不匹配时返回 null，交由调用方降级为用户重选或 cacheLost。
  Future<Uint8List?> _restoreFromPersistedSource(
    AttachmentUploadTask task,
  ) async {
    final origin = AttachmentRecoveryOrigin.decode(task.recoveryOrigin);
    if (origin == null) return null;
    bool matches(Uint8List? candidate) =>
        candidate != null &&
        candidate.length == task.plainSize &&
        sha256.convert(candidate).toString() == task.plainSha256;

    final sourcePath = origin.sourcePath;
    if (sourcePath != null && sourcePath.isNotEmpty) {
      try {
        final bytes = await File(sourcePath).readAsBytes();
        _requireSession(task.userId);
        if (matches(bytes)) return bytes;
      } on Object {
        // 原路径不可读（文件已移动/删除）时继续尝试其他候选。
      }
    }

    final assetId = origin.assetId;
    if (assetId != null && assetId.isNotEmpty) {
      final loader = assetBytesLoader ?? _defaultAssetRecoveryBytes;
      for (final fromOrigin in const [true, false]) {
        Uint8List? bytes;
        try {
          bytes = await loader(assetId, origin: fromOrigin);
        } on Object {
          bytes = null;
        }
        _requireSession(task.userId);
        if (matches(bytes)) return bytes;
      }
    }
    return null;
  }
}
