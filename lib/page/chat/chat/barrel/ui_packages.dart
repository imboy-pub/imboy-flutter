/// Flutter UI 相关导入 Barrel
library;

// 核心 Flutter UI (hide RefreshCallback 避免冲突)
export 'package:cupertino_ui/cupertino_ui.dart' hide RefreshCallback;
export 'package:material_ui/material_ui.dart';
export 'package:flutter/foundation.dart';
export 'package:flutter/services.dart';

// 状态管理
export 'package:flutter_riverpod/flutter_riverpod.dart';
export 'package:imboy/component/ui/app_loading.dart';

// Flutter Chat UI (hide TimeAndStatus 和 CustomMessageBuilder 避免冲突)
export 'package:flutter_chat_core/flutter_chat_core.dart'
    hide CustomMessageBuilder;
export 'package:flutter_chat_ui/flutter_chat_ui.dart';

// flyer_chat_* 组件 (hide TimeAndStatus 避免冲突)
// A4（FCH-20261130-V3）：flyer_chat_audio/video/location_message 三个依赖随
// Flyer Chat 迁移删除，export 一并移除——正式 AudioMessage/VideoMessage 路径
// 由 chat_page 直调 IMBoy Builder（message_audio_builder.dart /
// imboyVideoMessageBuilder），位置主渲染路径本就走 IMBoy
// LocationMessageTypePlugin/LocationMessageBuilder。
export 'package:flyer_chat_file_message/flyer_chat_file_message.dart'
    hide TimeAndStatus;
export 'package:flyer_chat_image_message/flyer_chat_image_message.dart'
    hide TimeAndStatus;
export 'package:flyer_chat_system_message/flyer_chat_system_message.dart';
export 'package:flyer_chat_text_message/flyer_chat_text_message.dart'
    hide TimeAndStatus;
export 'package:flyer_chat_text_stream_message/flyer_chat_text_stream_message.dart'
    hide TimeAndStatus;

// 其他 UI 库 (image 包单独导入避免 Color 冲突)
export 'package:xid/xid.dart';
export 'package:visibility_detector/visibility_detector.dart';
export 'package:connectivity_plus/connectivity_plus.dart';
export 'package:file_picker/file_picker.dart';
export 'package:map_launcher/map_launcher.dart';
export 'package:mime/mime.dart';
export 'package:photo_view/photo_view.dart';
export 'package:wechat_assets_picker/wechat_assets_picker.dart';
