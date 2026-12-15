import 'dart:convert';

import 'package:imboy/service/message_type_constants.dart';
import 'package:imboy/store/model/model_parse_utils.dart';
import 'package:imboy/store/model/channel_decimal_id.dart';

/// 频道消息模型
///
/// 频道消息与普通 C2C/Group 消息的区别：
/// - 发送者只能是频道管理员
/// - 消息包含发布者信息（冗余存储）
/// - 支持阅读量和反应统计
class ChannelMessageModel {
  final String id;
  final String channelId;
  final String? authorId;
  final String? authorName;

  /// Trusted sender snapshot from a live channel read.
  final String? systemSenderName;
  final String? authorAvatar;
  final String content;
  final String msgType;
  final Map<String, dynamic>? payload;
  final DateTime createdAt;
  final bool isPinned;
  final bool isEssence;

  List<String> get tags => List<String>.unmodifiable(
    (payload?['tags'] is List)
        ? (payload!['tags'] as List).whereType<String>()
        : const <String>[],
  );
  final int viewCount;
  final Map<String, int>? reactionSummary;

  /// W08（§6.8 查看水位）：发布时服务端分配的单调序号（仅 wire 侧解析；
  /// 本地 SQLite 表不变，legacy envelope 无此键 → null）。
  final int? updateSeq;

  /// 当前用户对该消息已添加的反应类型列表（如 ["like"]），缺省为空。
  /// 由后端消息列表随行返回（my_reactions），本地 SQLite 同步持久化。
  final List<String> myReactions;

  ChannelMessageModel({
    required Object id,
    required Object channelId,
    Object? authorId,
    this.authorName,
    this.systemSenderName,
    this.authorAvatar,
    required this.content,
    required this.msgType,
    this.payload,
    required this.createdAt,
    this.isPinned = false,
    this.isEssence = false,
    this.viewCount = 0,
    this.reactionSummary,
    this.myReactions = const [],
    this.updateSeq,
  }) : id = id.toString(),
       channelId = channelId.toString(),
       authorId = authorId?.toString();

  factory ChannelMessageModel.fromJson(Map<String, dynamic> json) {
    final payloadData = _parsePayload(json['payload']);
    final reactions = _parseReactionSummary(json['reaction_summary']);
    final myReactions = _parseMyReactions(json['my_reactions']);

    final sender = json['system_sender_name'];
    return ChannelMessageModel(
      id: channelDecimalId(json['id'], allowNegative: true) ?? '0',
      channelId: channelDecimalId(json['channel_id']) ?? '0',
      authorId: channelDecimalId(json['author_id'], allowZero: true),
      authorName: parseModelNullableString(json['author_name']),
      systemSenderName: sender is String && sender.trim().isNotEmpty
          ? sender
          : null,
      authorAvatar: parseModelNullableString(json['author_avatar']),
      content: parseModelString(json['content']),
      msgType: parseModelString(json['msg_type'], defaultValue: 'channel_text'),
      payload: payloadData,
      createdAt: parseModelDateTime(json['created_at']),
      isPinned: parseModelBool(json['is_pinned']),
      isEssence: parseModelBool(json['is_essence']),
      viewCount: parseModelInt(json['view_count']),
      reactionSummary: reactions,
      myReactions: myReactions,
      updateSeq: parseModelNullableInt(json['update_seq']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'channel_id': channelId,
      'author_id': authorId,
      'author_name': authorName,
      'author_avatar': authorAvatar,
      'content': content,
      'msg_type': msgType,
      'payload': payload != null ? jsonEncode(payload) : null,
      'created_at': createdAt.millisecondsSinceEpoch,
      'is_pinned': isPinned ? 1 : 0,
      'is_essence': isEssence,
      'view_count': viewCount,
      'reaction_summary': reactionSummary != null
          ? jsonEncode(reactionSummary)
          : null,
      'my_reactions': jsonEncode(myReactions),
    };
  }

  /// 从 SQLite Map 创建
  factory ChannelMessageModel.fromMap(Map<String, dynamic> map) {
    final payloadData = _parsePayload(map['payload']);
    final reactions = _parseReactionSummary(map['reaction_summary']);
    final myReactions = _parseMyReactions(map['my_reactions']);

    return ChannelMessageModel(
      id: channelDecimalId(map['id'], allowNegative: true) ?? '0',
      channelId: channelDecimalId(map['channel_id']) ?? '0',
      authorId: channelDecimalId(map['author_id'], allowZero: true),
      authorName: parseModelNullableString(map['author_name']),
      authorAvatar: parseModelNullableString(map['author_avatar']),
      content: parseModelString(map['content']),
      msgType: parseModelString(map['msg_type'], defaultValue: 'channel_text'),
      payload: payloadData,
      createdAt: parseModelDateTime(map['created_at']),
      isPinned: parseModelBool(map['is_pinned']),
      isEssence: parseModelBool(map['is_essence']),
      viewCount: parseModelInt(map['view_count']),
      reactionSummary: reactions,
      myReactions: myReactions,
    );
  }

  static Map<String, dynamic>? _parsePayload(dynamic value) {
    return parseModelJsonMap(value);
  }

  static Map<String, int>? _parseReactionSummary(dynamic value) {
    if (value == null) return null;

    dynamic source = value;
    if (source is String) {
      if (source.isEmpty) return null;
      try {
        source = jsonDecode(source);
      } catch (_) {
        return null;
      }
    }

    if (source is Map) {
      final result = <String, int>{};
      for (final entry in source.entries) {
        result[entry.key.toString()] = parseModelInt(entry.value);
      }
      return result;
    }

    return null;
  }

  /// 解析 my_reactions：接受 List（服务端 JSON）或 String（SQLite JSON 文本）
  static List<String> _parseMyReactions(dynamic value) {
    if (value == null) return const [];

    dynamic source = value;
    if (source is String) {
      if (source.isEmpty) return const [];
      try {
        source = jsonDecode(source);
      } catch (_) {
        return const [];
      }
    }

    if (source is List) {
      return source.map((e) => e.toString()).toList();
    }

    return const [];
  }

  /// 转换为 SQLite Map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'channel_id': channelId,
      'author_id': authorId,
      'author_name': authorName,
      'author_avatar': authorAvatar,
      'content': content,
      'msg_type': msgType,
      'payload': payload != null ? jsonEncode(payload) : null,
      'created_at': createdAt.millisecondsSinceEpoch,
      'is_pinned': isPinned ? 1 : 0,
      'view_count': viewCount,
      'reaction_summary': reactionSummary != null
          ? jsonEncode(reactionSummary)
          : null,
      'my_reactions': jsonEncode(myReactions),
    };
  }

  /// 渲染/预览用正文。
  ///
  /// 发布端为绕过后端「content 不可为空」校验，纯媒体帖（多图聚合等）
  /// 写入 `[media]` 占位（ChannelMessageType.mediaPlaceholder），
  /// 带 media_only 标记时读取展示文本视为空，普通正文原样保留。
  String get displayContent =>
      msgType == ChannelMessageType.imageText &&
          payload?['media_only'] == true &&
          content.trim() == ChannelMessageType.mediaPlaceholder
      ? ''
      : content;

  /// 获取消息预览文本
  ///
  /// 根据消息类型返回对应格式的预览文本
  String get contentPreview {
    switch (msgType) {
      case 'channel_text':
        return _truncatePreview(content);
      case 'channel_imageText':
        // 纯媒体帖 content 是占位符 → 预览按图片，不漏内部标记
        return displayContent.isEmpty
            ? '[图片]'
            : _truncatePreview(displayContent);
      case 'channel_image':
        return '[图片]';
      case 'channel_video':
        return '[视频]';
      case 'channel_audio':
        return '[语音]';
      case 'channel_file':
        return '[文件]';
      case 'channel_link':
        return '[链接]';
      case 'channel_location':
        return '[位置]';
      default:
        // 尝试从 payload 获取文本
        if (payload != null && payload!['text'] != null) {
          return _truncatePreview(payload!['text'].toString());
        }
        return '[消息]';
    }
  }

  /// 预览文本截断（>50 字符截断加省略号），contentPreview 各分支共用。
  static String _truncatePreview(String text) =>
      text.length > 50 ? '${text.substring(0, 50)}...' : text;

  /// 复制并修改部分字段
  ChannelMessageModel copyWith({
    Object? id,
    Object? channelId,
    Object? authorId,
    String? authorName,
    String? authorAvatar,
    String? content,
    String? msgType,
    Map<String, dynamic>? payload,
    DateTime? createdAt,
    bool? isPinned,
    bool? isEssence,
    int? viewCount,
    Map<String, int>? reactionSummary,
    List<String>? myReactions,
  }) {
    return ChannelMessageModel(
      id: id ?? this.id,
      channelId: channelId ?? this.channelId,
      authorId: authorId ?? this.authorId,
      authorName: authorName ?? this.authorName,
      systemSenderName: systemSenderName,
      authorAvatar: authorAvatar ?? this.authorAvatar,
      content: content ?? this.content,
      msgType: msgType ?? this.msgType,
      payload: payload ?? this.payload,
      createdAt: createdAt ?? this.createdAt,
      isPinned: isPinned ?? this.isPinned,
      isEssence: isEssence ?? this.isEssence,
      viewCount: viewCount ?? this.viewCount,
      reactionSummary: reactionSummary ?? this.reactionSummary,
      myReactions: myReactions ?? this.myReactions,
    );
  }

  @override
  String toString() {
    return 'ChannelMessageModel(id: $id, channelId: $channelId, msgType: $msgType, contentPreview: $contentPreview)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ChannelMessageModel && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}
