part of 'imboy_cache_manager.dart';

/// 验证图片数据是否有效
bool _isValidImageData(List<int> bytes) {
  if (bytes.isEmpty || bytes.length < 8) {
    return false;
  }

  // 检查常见图片格式的魔数（文件头）
  final header = bytes.sublist(0, 8);

  // JPEG: FF D8 FF
  if (header[0] == 0xFF && header[1] == 0xD8 && header[2] == 0xFF) {
    return true;
  }

  // PNG: 89 50 4E 47 0D 0A 1A 0A
  if (header[0] == 0x89 &&
      header[1] == 0x50 &&
      header[2] == 0x4E &&
      header[3] == 0x47 &&
      header[4] == 0x0D &&
      header[5] == 0x0A &&
      header[6] == 0x1A &&
      header[7] == 0x0A) {
    return true;
  }

  // GIF: 47 49 46 38 (GIF8)
  if (header[0] == 0x47 &&
      header[1] == 0x49 &&
      header[2] == 0x46 &&
      header[3] == 0x38) {
    return true;
  }

  // WebP: 52 49 46 46 ... 57 45 42 50
  if (header[0] == 0x52 &&
      header[1] == 0x49 &&
      header[2] == 0x46 &&
      header[3] == 0x46 &&
      bytes.length > 11 &&
      bytes[8] == 0x57 &&
      bytes[9] == 0x45 &&
      bytes[10] == 0x42 &&
      bytes[11] == 0x50) {
    return true;
  }

  // BMP: 42 4D
  if (header[0] == 0x42 && header[1] == 0x4D) {
    return true;
  }

  // HEIC/HEIF: ISO Base Media File Format — ftyp box at offset 4
  if (bytes.length >= 12 &&
      bytes[4] == 0x66 &&
      bytes[5] == 0x74 &&
      bytes[6] == 0x79 &&
      bytes[7] == 0x70) {
    final brand = String.fromCharCodes(bytes.sublist(8, 12));
    if (brand.startsWith('hei') ||
        brand.startsWith('hev') ||
        brand == 'mif1' ||
        brand == 'msf1') {
      return true;
    }
  }

  return false;
}
