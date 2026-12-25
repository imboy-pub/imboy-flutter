import 'dart:typed_data';

import 'package:photo_manager/photo_manager.dart' as photo_manager;

/// 按相册资产标识导出字节；[origin] 为 true 时导出原图字节，否则导出派生文件字节。
typedef AssetRecoveryBytesLoader = Future<Uint8List?> Function(
  String assetId, {
  required bool origin,
});

/// 默认相册加载器：通过 `photo_manager` 按 PHAsset.localIdentifier 重新获取资产。
Future<Uint8List?> defaultAssetRecoveryBytes(
  String assetId, {
  required bool origin,
}) async {
  final entity = await photo_manager.AssetEntity.fromId(assetId);
  if (entity == null) return null;
  final file = origin ? await entity.originFile : await entity.file;
  if (file == null) return null;
  return file.readAsBytes();
}
