import 'dart:convert';

const attachmentRecoveryDraft = 'business_attachment_recovery_draft';

/// 本地暂存缺失且服务端未确认时的显式恢复原因；与 abandon/inbox 契约字面量一致。
const attachmentCacheLostReason =
    'upload cache lost; new task and key required';
const attachmentRecoveryDispatching =
    'business_attachment_recovery_dispatching';

enum AttachmentRecoverySurface {
  channelPublish,
  channelCompose,
  channelEdit,
  momentCreate,
  directChat,
  groupChat,
  profileAvatar,
  profileBackground;

  String get scope => switch (this) {
    momentCreate => 'moment',
    directChat => 'c2c',
    groupChat => 'group',
    profileAvatar || profileBackground => 'public',
    _ => 'channel',
  };

  String? get profileField => switch (this) {
    profileAvatar => 'avatar',
    profileBackground => 'background',
    _ => null,
  };
}

/// Local resume metadata. It is independent of the messaging outbox intent.
class AttachmentRecoveryOrigin {
  const AttachmentRecoveryOrigin(
    this.surface, {
    this.name,
    this.width,
    this.height,
    this.durationMs,
    this.videoPair,
    this.assetId,
    this.sourcePath,
  });

  final AttachmentRecoverySurface surface;
  final String? name;
  final int? width;
  final int? height;
  final int? durationMs;
  final String? videoPair;

  /// 相册资产标识（iOS/macOS 为 PHAsset.localIdentifier，Android 为 MediaStore id），
  /// 用于缓存丢失后按同一资产重新导出字节并校验 plainSha256。
  final String? assetId;

  /// 文件选择器或录音等本地文件来源的原始路径，用于缓存丢失后直接读取原文件。
  final String? sourcePath;

  /// 视频对（缩略图 + 压缩视频）是派生文件，无法由原相册资产或原路径复现，
  /// 因此不继承 [assetId] / [sourcePath]，避免恢复时误读整段原视频字节。
  AttachmentRecoveryOrigin forVideo(String pair, int w, int h, int duration) =>
      AttachmentRecoveryOrigin(
        surface,
        name: name,
        width: w,
        height: h,
        durationMs: duration,
        videoPair: pair,
      );

  String encode() => jsonEncode({
    'surface': surface.name,
    'name': ?name,
    'width': ?width,
    'height': ?height,
    'duration_ms': ?durationMs,
    'video_pair': ?videoPair,
    'asset_id': ?assetId,
    'source_path': ?sourcePath,
  });

  static AttachmentRecoveryOrigin? decode(String? encoded) {
    if (encoded == null) return null;
    try {
      final fields = jsonDecode(encoded) as Map<String, dynamic>;
      return AttachmentRecoveryOrigin(
        AttachmentRecoverySurface.values.byName(fields['surface'] as String),
        name: fields['name'] as String?,
        width: fields['width'] as int?,
        height: fields['height'] as int?,
        durationMs: fields['duration_ms'] as int?,
        videoPair: fields['video_pair'] as String?,
        assetId: fields['asset_id'] as String?,
        sourcePath: fields['source_path'] as String?,
      );
    } on Object {
      return null;
    }
  }
}

const attachmentRecoveryDispatchPrefix = '$attachmentRecoveryDispatching:';

/// Completes a single dispatch reservation after a positive response, or
/// returns it to the draft inbox when the request was definitively never
/// started.
typedef SettleAttachmentRecoveryDispatch = Future<void> Function({
  required bool submitted,
});

typedef ReserveAttachmentRecoveryDispatch =
    Future<SettleAttachmentRecoveryDispatch> Function(
      bool Function() isTargetCurrent,
      String requestId,
    );

bool isAttachmentRecoveryDispatching(String? reason) =>
    reason == attachmentRecoveryDispatching ||
    (reason?.startsWith(attachmentRecoveryDispatchPrefix) ?? false);
