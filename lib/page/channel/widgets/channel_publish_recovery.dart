part of 'channel_publish_bar.dart';

extension on _ChannelPublishBarState {
  Widget _attachmentButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    final textColor = AppColors.getTextColor(
      Theme.of(context).brightness,
      isSecondary: true,
    );

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 64,
        // 2px 垂直留白：48 高附件栏内 icon(22)+间距(2)+tiny 文字行高已近满，
        // padding 4 在大字体缩放下溢出 2px
        padding: const EdgeInsets.symmetric(vertical: 2),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 22, color: textColor),
            const SizedBox(height: 2),
            Text(
              label,
              style: context.textStyle(FontSizeType.tiny, color: textColor),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  Future<bool> _photoPermissionGranted() async {
    try {
      final ps = await PhotoManager.requestPermissionExtend().timeout(
        const Duration(seconds: 15),
      );
      return ps == PermissionState.authorized || ps == PermissionState.limited;
    } on Object catch (e) {
      debugPrint(
        '[channel][publish_bar] requestPermissionExtend failed, '
        'errType=${e.runtimeType}',
      );
      return false;
    }
  }

  /// macOS 绕行：系统文件选择器选图（仅图片；视频仍走授权后的相册路径）。
  /// 取消/失败返回空列表，异常已就地 toast。
  Future<List<File>> _pickImageFilesViaFilePicker() async {
    try {
      final result = await FilePicker.pickFiles(type: FileType.image);
      return [
        for (final f in result)
          if (f.path != null) File(f.path!),
      ];
    } on Object catch (e) {
      debugPrint(
        '[channel][publish_bar] file_picker THREW, errType='
        '${e.runtimeType}',
      );
      if (mounted) {
        AppLoading.showError(
          e is PlatformException
              ? context.t.common.permissionAcquisitionFailed
              : context.t.common.operationFailedAgainLater,
        );
      }
      return const [];
    }
  }

  /// File 项上传器（file_picker 绕行路径）：与 [_uploadSingleAsset] 的图片
  /// 分支同构。isVideo 预留（绕行仅选图片，视频走授权后的相册路径）。
  Future<ChannelMediaUpload?> _uploadImageFile(File file, bool isVideo) async {
    final fileName = file.path.split('/').last;
    final uploadedUri = await _uploadChannelFile(
      file,
      prefix: 'img',
      name: fileName,
      sourcePath: file.path,
    );
    if (uploadedUri == null || uploadedUri.isEmpty) return null;
    return (
      msgType: ChannelMessageType.image,
      content: channelMediaContent(fileName),
      payload: <String, dynamic>{
        'name': fileName,
        'size': await file.length(),
        'uri': uploadedUri,
      },
    );
  }

  Future<String?> _uploadChannelFile(
    File file, {
    required String prefix,
    String? name,
    int? width,
    int? height,
    String? assetId,
    String? sourcePath,
  }) async {
    final scopeRef = _channelScopeRef;
    if (scopeRef == null) return null;
    String? uploadedUrl;
    final completer = Completer<bool>();

    await AttachmentApi.uploadFileViaPresignCompat(
      prefix,
      file,
      (Map<String, dynamic> resp, String url) {
        if (completer.isCompleted) return;
        if ((resp['status']?.toString() ?? '') == 'ok') {
          uploadedUrl = url;
          completer.complete(true);
        } else {
          completer.complete(false);
        }
      },
      (_) {
        if (!completer.isCompleted) completer.complete(false);
      },
      process: true,
      // 图片/文件此前连 scope 都没传，落默认 private：只有上传者可读，
      // 其他订阅者渲染时 view_url 授权失败。
      scope: 'channel',
      scopeRef: scopeRef,
      recoveryOrigin: AttachmentRecoveryOrigin(
        AttachmentRecoverySurface.channelPublish,
        // 记录原始展示名与宽高：相册路径的 file 名在 iOS 是派生 JPEG 的
        // hash 文件名，恢复后的消息需与首次发布时保持同名同尺寸。
        name: name ?? file.uri.pathSegments.last,
        width: width,
        height: height,
        assetId: assetId,
        sourcePath: sourcePath,
      ),
    );

    return (await completer.future) ? uploadedUrl : null;
  }
}

ChannelMediaUpload _recoveredChannelMedia(RecoveredBusinessAttachment value) {
  final mime = value.task.mime;
  final name = value.origin.name ?? value.task.fileName;
  return (
    msgType: mime.startsWith('audio/')
        ? ChannelMessageType.audio
        : mime.startsWith('video/')
        ? ChannelMessageType.video
        : mime.startsWith('image/')
        ? ChannelMessageType.image
        : ChannelMessageType.file,
    content: mime.startsWith('audio/') ? '[voice]' : channelMediaContent(name),
    payload: {
      'uri': value.objectKey,
      'name': name,
      'size': value.task.plainSize,
      'w': value.origin.width ?? 0,
      'h': value.origin.height ?? 0,
      if (mime.startsWith('audio/'))
        'duration_ms': value.origin.durationMs ?? 0,
      if (mime.startsWith('video/'))
        'duration': (value.origin.durationMs ?? 0) ~/ 1000,
      if (value.thumbnail != null) 'thumb': {'uri': value.thumbnail},
    },
  );
}

class _RecoveredChannelPublishRow extends StatelessWidget {
  const _RecoveredChannelPublishRow({
    required this.recovered,
    required this.onCancel,
    required this.onPublish,
  });

  final RecoveredBusinessAttachment recovered;
  final VoidCallback? onCancel;
  final VoidCallback? onPublish;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Expanded(
        child: Text(
          recovered.origin.name ?? recovered.task.fileName,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
      CupertinoButton(
        onPressed: onCancel,
        child: Text(context.t.common.cancel),
      ),
      CupertinoButton(
        onPressed: onPublish,
        child: Text(context.t.channel.publish),
      ),
    ],
  );
}
