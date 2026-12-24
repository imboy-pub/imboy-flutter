part of 'resumable_attachment_uploader.dart';

/// 持久化 outbox 与旧 Caches 暂存路径的解析辅助。
///
/// 新上传写入 Application Support/attachment_outbox，避免被系统清理 Caches；
/// 旧 Caches/attachment_uploads 仅作只读回退，恢复时迁入 outbox。
extension ResumableAttachmentOutboxPaths on ResumableAttachmentUploader {
  static const outboxDirectoryName = 'attachment_outbox';
  static const legacyUploadDirectoryName = 'attachment_uploads';

  String _scopeDigest(String userId) =>
      sha256.convert(utf8.encode('$_environment:$userId')).toString();

  Future<Directory> _outboxRoot() async {
    if (cacheDirectory != null) return cacheDirectory!;
    if (supportDirectory != null) return supportDirectory!();
    try {
      return await getApplicationSupportDirectory();
    } on UnimplementedError {
      // Partial path_provider mocks may only stub the legacy cache path.
      return getApplicationCacheDirectory();
    } on UnsupportedError {
      return getApplicationCacheDirectory();
    }
  }

  Future<File> _cacheFile(AttachmentUploadTask task) async {
    _requireSession(task.userId);
    final root = await _outboxRoot();
    _requireSession(task.userId);
    final scope = _scopeDigest(task.userId);
    final name = sha256.convert(utf8.encode(task.id)).toString();
    final directory = Directory('${root.path}/$outboxDirectoryName/$scope');
    await directory.create(recursive: true);
    _requireSession(task.userId);
    return File('${directory.path}/$name.bin');
  }

  /// 旧版本把明文/密文暂存在 Caches/attachment_uploads；只读回退，不再写入。
  Future<File> _legacyCacheFile(AttachmentUploadTask task) async {
    final root =
        cacheDirectory ??
        await (legacyCacheDirectory ?? getApplicationCacheDirectory)();
    final scope = _scopeDigest(task.userId);
    final name = sha256.convert(utf8.encode(task.id)).toString();
    return File('${root.path}/$legacyUploadDirectoryName/$scope/$name.bin');
  }

  bool _isUnderCacheBase(String path, String base) =>
      path == base ||
      path == '$base.source' ||
      path == '$base.source.enc' ||
      path.startsWith('$base.material-');

  String _resolveRowBase(String path, String cachePath, String legacyPath) =>
      _isUnderCacheBase(path, legacyPath) ? legacyPath : cachePath;

  Future<String> _legacyMigrationPath(AttachmentUploadTask task) async {
    final legacy = (await _legacyCacheFile(task)).path;
    return '${legacy.substring(0, legacy.length - '.bin'.length)}.migration';
  }

  /// 同时扫描新 outbox 与旧缓存的加密源文件及未完成的 part 分片。
  Future<List<File>> _encryptedSourceCandidates(
    AttachmentUploadTask task,
    File target,
  ) async {
    final candidates = <File>[];
    final legacyTarget = File(
      '${(await _legacyCacheFile(task)).path}.source.enc',
    );
    for (final base in [
      target,
      if (legacyTarget.path != target.path) legacyTarget,
    ]) {
      if (await base.exists()) candidates.add(base);
      if (await base.parent.exists()) {
        await for (final entry in base.parent.list()) {
          if (entry is File && entry.path.startsWith('${base.path}.part-')) {
            candidates.add(entry);
          }
        }
      }
    }
    return candidates;
  }
}
