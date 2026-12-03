part of 'moment_create_page.dart';

class _MediaThumb extends StatelessWidget {
  final double size;
  final UploadItem<Map<String, dynamic>> item;
  final Uint8List? recoveryPreview;
  final bool recovered;
  final VoidCallback onRemove;
  final VoidCallback? onRetry;

  const _MediaThumb({
    required this.size,
    required this.item,
    required this.recoveryPreview,
    required this.recovered,
    required this.onRemove,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    final result = item.result;
    final previewUrl = result == null ? '' : pickMediaPreviewUrl(result);
    final isVideo =
        result != null && parseModelString(result['type']) == 'video';
    return Stack(
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            borderRadius: AppRadius.borderRadiusMedium,
            color: Theme.of(context).brightness == Brightness.dark
                ? AppColors.darkSurfaceContainer
                : AppColors.lightSurfaceContainer,
          ),
          clipBehavior: Clip.antiAlias,
          child: _buildImage(context, previewUrl),
        ),
        if (isVideo && item.isDone)
          const Positioned.fill(
            child: Center(
              child: Icon(
                CupertinoIcons.play_circle_fill,
                color: AppColors.onPrimary,
                size: 26,
              ),
            ),
          ),
        if (item.isUploading || item.isPending)
          const Positioned.fill(
            child: _ThumbOverlay(
              child: CupertinoActivityIndicator(color: AppColors.onPrimary),
            ),
          ),
        if (item.isFailed)
          Positioned.fill(
            child: CellPressable(
              onTap: onRetry,
              child: _ThumbOverlay(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      CupertinoIcons.arrow_clockwise,
                      size: 22,
                      color: AppColors.onPrimary,
                    ),
                    Text(
                      context.t.common.buttonRetry,
                      style: context.textStyle(
                        FontSizeType.footnote,
                        color: AppColors.onPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        Positioned(
          right: 0,
          top: 0,
          // 视觉仍是右上角那颗小 x，但命中区撑到 44×44（DESIGN.md §13.2 硬规则）。
          // 原先 padding:2 + icon:14 只有 ~18×18，缩略图挨得又近，很容易误删旁边一张。
          child: CellPressable(
            onTap: onRemove,
            child: Semantics(
              label: context.t.common.delete,
              child: SizedBox(
                width: 44,
                height: 44,
                child: Align(
                  alignment: Alignment.topRight,
                  child: Container(
                    padding: const EdgeInsets.all(AppSpacing.tiny),
                    decoration: BoxDecoration(
                      color: AppColors.darkBackground.withValues(alpha: 0.5),
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(AppRadius.tiny),
                      ),
                    ),
                    child: const Icon(
                      CupertinoIcons.xmark,
                      size: 14,
                      color: AppColors.onPrimary,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  /// 本地源优先：相册项用 AssetEntity 缩略图、相机照片用 Image.file——
  /// 全程即时可见且 done 后免网络重载；仅无本地图的场景（录像文件无法
  /// Image.file 预览）才回退网络封面/图标占位。
  Widget _buildImage(BuildContext context, String previewUrl) {
    if (recovered) {
      final bytes = recoveryPreview;
      if (bytes == null) return const Icon(CupertinoIcons.photo);
      return Image.memory(
        bytes,
        fit: BoxFit.cover,
        cacheWidth: (size * MediaQuery.devicePixelRatioOf(context)).round(),
        errorBuilder: (_, _, _) => const Icon(CupertinoIcons.photo),
      );
    }
    final asset = item.asset;
    if (asset != null) {
      return Image(
        image: AssetEntityImageProvider(asset, isOriginal: false),
        fit: BoxFit.cover,
      );
    }
    final file = item.file;
    if (file != null && !item.isVideoFile) {
      // cacheWidth 按 cell 物理像素解码，避免相机原图全尺寸驻留内存。
      return Image.file(
        file,
        fit: BoxFit.cover,
        cacheWidth: (size * MediaQuery.devicePixelRatioOf(context)).round(),
      );
    }
    if (previewUrl.isNotEmpty) {
      return Image(image: cachedImageProvider(previewUrl), fit: BoxFit.cover);
    }
    if (item.isVideoFile) {
      // 录像上传中/失败：无本地缩略图，用视频图标占位。
      return const Center(
        child: Icon(
          CupertinoIcons.videocam_fill,
          size: 30,
          color: AppColors.iosGray,
        ),
      );
    }
    return const Icon(CupertinoIcons.photo);
  }
}

/// 缩略图上的半透明深色遮罩，居中承载转圈或重试角标。
class _ThumbOverlay extends StatelessWidget {
  final Widget child;
  const _ThumbOverlay({required this.child});

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.darkBackground.withValues(alpha: 0.45),
      child: Center(child: child),
    );
  }
}

class _MediaAddButton extends StatelessWidget {
  final double size;
  final VoidCallback onTap;
  const _MediaAddButton({required this.size, required this.onTap});
  @override
  Widget build(BuildContext context) {
    return CellPressable(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          borderRadius: AppRadius.borderRadiusMedium,
          color: AppColors.iosGray.withValues(alpha: 0.12),
        ),
        child: Center(
          child: Icon(
            CupertinoIcons.add,
            size: 30,
            color: AppColors.iosGray,
            semanticLabel: t.common.buttonAdd,
          ),
        ),
      ),
    );
  }
}
