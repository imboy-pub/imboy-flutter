import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/theme/default/app_spacing.dart';
import 'package:imboy/theme/default/app_sizes.dart';

import 'dart:async';
import 'dart:io';
import 'dart:math';

import 'package:flutter/services.dart';

import 'package:emoji_picker_flutter/emoji_picker_flutter.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart'
    show ProviderScope, ProviderSubscription;
import 'package:imboy/component/chat/mention_model.dart';
import 'package:imboy/component/chat/mention_list_widget.dart';
import 'package:imboy/component/chat/mention_text_formatter.dart';
import 'package:imboy/component/chat/mention_provider.dart';
import 'package:imboy/theme/default/font_types.dart';
import 'package:imboy/theme/providers/theme_provider.dart';
import 'package:imboy/page/chat/widget/quick_reply_manage_page.dart';
import 'package:imboy/page/chat/widget/chat_input_types.dart';
import 'package:imboy/service/quick_reply_service.dart';
import 'package:imboy/service/account_draft_store.dart';
import 'package:imboy/service/pending_text_send.dart';
import 'package:imboy/service/plaintext_text_limit.dart';
import 'package:imboy/component/ui/app_loading.dart';

export 'package:imboy/service/pending_text_send.dart'
    show ComposerSendReceipt, ComposerSubmission;
import 'package:imboy/service/storage.dart';
import 'package:imboy/store/repository/user_repo_local.dart';
import 'package:imboy/theme/default/app_radius.dart';
import 'package:imboy/theme/default/app_colors.dart';

/// 聊天输入框组件
class ChatInput extends StatefulWidget {
  const ChatInput({
    super.key,
    required this.type,
    required this.peerId,
    required this.onSendPressed,
    required this.composerHeight,
    this.onInputLayerExpandedChanged,
    this.isAttachmentUploading,
    this.onAttachmentPressed,
    this.onTextChanged,
    this.onTextFieldTap,
    this.extraWidget,
    this.voiceWidget,
    this.quoteTipsWidget,
    this.sendButtonVisibilityMode = SendButtonVisibilityMode.editing,
    this.handleSafeArea = true,
    this.backgroundColor,
    this.hintText,
    this.keyboardAppearance,
    this.autocorrect = true,
    this.autofocus = false,
    this.textCapitalization = TextCapitalization.sentences,
    this.keyboardType = TextInputType.multiline,
    this.textInputAction = TextInputAction.newline,
    this.maxLines = 6,
    this.minLines = 1,
    this.maxLength,
    this.contentInsertionConfiguration,
    // @提及功能回调
    this.onMentionsChanged,
    // 禁言状态
    this.isMuted = false,
    this.muteMessage,
  });

  final String type; // 聊天类型
  final String peerId; // 对方ID
  final bool? isAttachmentUploading; // 附件是否正在上传
  final VoidCallback? onAttachmentPressed; // 附件按钮点击事件
  final Future<ComposerSendReceipt> Function(ComposerSubmission)
  onSendPressed; // 发送按钮回调
  final void Function(String)? onTextChanged; // 文本变更回调
  final void Function()? onTextFieldTap; // 输入框点击回调
  final SendButtonVisibilityMode sendButtonVisibilityMode; // 发送按钮模式
  final Widget? extraWidget; // 扩展面板
  final Widget? voiceWidget; // 语音输入组件
  final Widget? quoteTipsWidget; // 引用消息条
  final bool? handleSafeArea; // 是否处理安全区
  final Color? backgroundColor; // 背景色
  final String? hintText; // 输入框提示语
  final Brightness? keyboardAppearance; // 键盘主题
  final bool? autocorrect; // 是否自动校正
  final bool autofocus; // 是否自动获取焦点
  final TextCapitalization textCapitalization; // 首字母大写策略
  final TextInputType? keyboardType; // 键盘类型
  final TextInputAction? textInputAction; // 键盘回车行为
  final int? maxLines; // 最大行数
  final int? minLines; // 最小行数
  final int? maxLength; // 最大输入长度
  final ValueNotifier<double> composerHeight; // 外部传递的输入区高度notifier（用于丝滑动画）
  /// 通知外层当前输入层是否展开（键盘、表情或附加面板）。
  ///
  /// 该状态不能由 ChatPage 通过输入区总高度推断，因为 iOS 安全区会
  /// 让收起状态仍然包含 bottom padding。
  final ValueChanged<bool>? onInputLayerExpandedChanged;
  final ContentInsertionConfiguration? contentInsertionConfiguration; // 内容插入配置
  /// @提及变更回调
  final void Function(List<String> mentionIds)? onMentionsChanged;

  /// 是否被禁言
  final bool isMuted;

  /// 禁言提示文案（如"你已被禁言，剩余 X 分钟"）
  final String? muteMessage;

  @override
  State<ChatInput> createState() => ChatInputState();
}

class ChatInputState extends State<ChatInput> with TickerProviderStateMixin {
  final _inputFocusNode = FocusNode(); // 输入框焦点
  final _keyboardListenerFocusNode = FocusNode(); // 键盘监听器焦点
  final _textController = TextEditingController(); // 文本输入控制器

  // 公开内部方法供外部调用
  FocusNode get inputFocusNode => _inputFocusNode;
  TextEditingController get textController => _textController;
  late AnimationController _bottomHeightController; // 兼容旧动画逻辑
  late final AccountDraftStore _drafts;
  Timer? _debounceTimer;
  bool _sendInFlight = false;
  int _textRevision = 0;
  String _lastDraftText = '';

  final _emojiShowing = ValueNotifier<bool>(false); // 是否显示表情面板
  final _inputType = ValueNotifier<InputType>(InputType.text); // 当前输入类型
  final _sendButtonVisible = ValueNotifier<bool>(false); // 发送按钮可见性
  final _characterCount = ValueNotifier<int>(0); // 字符计数
  final _isFocused = ValueNotifier<bool>(false); // 输入框聚焦状态
  final _showMentionList = ValueNotifier<bool>(false); // 是否显示@提及列表
  final _mentionKeyword = ValueNotifier<String>(''); // @提及搜索关键词
  final _showQuickReplies = ValueNotifier<bool>(false); // 是否显示快捷回复
  // S2: 快捷回复短语支持用户持久化自定义。初始为空，initState 从
  // QuickReplyService 加载（未持久化时自动填入 _defaultQuickReplies）。
  final _quickReplies = ValueNotifier<List<String>>(const []);

  /// @提及数据（用于跟踪文本中的 @提及）
  MentionData _mentionData = const MentionData();

  /// 是否已加载群成员
  bool _membersLoaded = false;

  /// mentionNotifierProvider 是 autoDispose：必须持有订阅使其存活，
  /// 否则 loadGroupMembers 加载完 state 即被销毁，输入 @ 时拿到空候选（#33）
  ProviderSubscription<MentionState>? _mentionSubscription;
  MentionNotifier? _mentionNotifier;

  final double iconSize = 40; // 图标大小
  final double _softKeyHeight = 270; // 软键盘默认高度

  /// 字体大小（Web 兼容）
  double get fontSize => 22 * (Platform.isIOS ? 1.2 : 1.0);

  double _keyboardHeight = 0; // 当前键盘高度

  /// 可缓存的键盘高度下限：键盘弹起/收起动画的中间帧 viewInsets 会给出几十 px
  /// 的瞬时值，缓存下来后表情面板会矮于 EmojiPicker 的固定装饰（48 分类栏 +
  /// 40 底部操作栏 = 88），触发 RenderFlex overflow。真实软键盘均高于此值。
  static const double _minKeyboardHeight = 180;

  /// 仅缓存合法的键盘高度，过滤动画中间帧
  void _cacheKeyboardHeight(double height) {
    if (height >= _minKeyboardHeight) {
      _keyboardHeight = height;
    }
  }

  bool _isTransitioningToTextFromPanel = false; // 是否正在从面板切换回文本（用于丝滑动画）
  bool? _lastInputLayerExpanded;

  /// 键盘监听 observer：与 State 生命周期绑定，仅在 initState 注册一次，
  /// dispose 时 removeObserver，避免"每帧重复注册"导致的泄漏与重建风暴。
  late final ChatKeyboardObserver _keyboardObserver;

  /// 仅供测试：记录 addObserver 被调用的次数。修复后无论 rebuild 多少次都应为 1。
  @visibleForTesting
  int keyboardObserverAddCount = 0;

  ThemeNotifier get _themeNotifier =>
      ProviderScope.containerOf(context).read(themeProvider.notifier);
  Color _themeColor(String key) {
    final scheme = Theme.of(context).colorScheme;
    return switch (key) {
      'primary' => scheme.primary,
      'surface' => scheme.surface,
      'outline' => scheme.outline,
      'textPrimary' => scheme.onSurface,
      'textSecondary' => scheme.onSurfaceVariant,
      'error' => scheme.error,
      _ => _themeNotifier.getThemeColor(key),
    };
  }

  double _themeFontSize(FontSizeType type) =>
      _themeNotifier.getFontSize(type, context: context);

  @override
  void initState() {
    super.initState();
    _drafts = AccountDraftStore.capture(widget.type, widget.peerId);

    _initTextController();
    _initAnimationController();
    _initEventListeners();
    _initFocusListener();
    _initMentionListener();

    // S2: 加载用户自定义快捷回复；未持久化时返回内置默认
    unawaited(_loadQuickReplies());

    _setupKeyboardListener();

    // 如果是群聊，加载群成员列表
    // ProviderScope.containerOf 依赖 InheritedWidget 查找，initState 内部
    // 尚未完成首次 build，需推迟到帧结束后再执行，否则触发
    // "dependOnInheritedWidgetOfExactType called before initState completed"。
    if (widget.type == 'C2G') {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _loadGroupMembers();
      });
    }
  }

  /// 加载群成员列表
  Future<void> _loadGroupMembers() async {
    if (widget.peerId.isEmpty || _membersLoaded) return;

    // 使用 ProviderScope.containerOf 获取 ProviderContainer
    final container = ProviderScope.containerOf(context);
    // 先建立订阅再加载，防止 autoDispose 在加载完成后立即销毁 state
    _mentionSubscription ??= container.listen(
      mentionNotifierProvider,
      (_, _) {},
    );
    _mentionNotifier = container.read(mentionNotifierProvider.notifier);
    await _mentionNotifier!.loadGroupMembers(widget.peerId);
    _membersLoaded = true;
  }

  /// S2: 默认快捷回复（i18n；首次使用时填充到存储）
  List<String> get _defaultQuickReplies => [
    t.common.quickReplyOk,
    t.chat.quickReplyReceived,
    t.chat.quickReplyThanks,
    t.common.understood,
    t.chat.quickReplyWait,
    t.common.noProblem,
    t.common.onMyWay,
    t.common.quickReplyOkThanks,
  ];

  /// S2: 从 StorageService 加载当前用户的快捷回复列表到 _quickReplies。
  /// 未持久化时返回内置默认。适配器 [StorageServiceQuickReplyStore] 桥接
  /// 项目已有的 [StorageService]。
  Future<void> _loadQuickReplies() async {
    final uid = UserRepoLocal.to.currentUid;
    if (uid.isEmpty) {
      // 未登录态安全兜底，避免 key=quick_replies: 污染
      _quickReplies.value = _defaultQuickReplies;
      return;
    }
    final service = QuickReplyService(
      StorageServiceQuickReplyStore(),
      defaults: _defaultQuickReplies,
    );
    final list = await service.load(uid);
    if (mounted) {
      _quickReplies.value = list;
      // 列表是异步加载的，可能晚于用户点中输入框，这里补一次同步，
      // 否则首次聚焦时 _quickReplies 还是空、面板不会出来。
      _syncQuickRepliesVisibility();
    }
  }

  /// 初始化文本控制器（监听输入变化、控制发送按钮显隐）
  void _initTextController() {
    if (widget.sendButtonVisibilityMode == SendButtonVisibilityMode.editing) {
      _sendButtonVisible.value = _textController.text.trim().isNotEmpty;
    } else {
      _sendButtonVisible.value = true;
    }
    _textController.addListener(_handleTextControllerChange);
  }

  /// 初始化动画控制器（用于底部面板展开/收起动画，实际已被丝滑高度控制替代）
  void _initAnimationController() {
    _bottomHeightController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2500),
    );
    _bottomHeightController.animateBack(0);
  }

  /// 初始化焦点监听器
  void _initFocusListener() {
    _inputFocusNode.addListener(() {
      _isFocused.value = _inputFocusNode.hasFocus;
      _notifyInputLayerExpanded(_isInputLayerExpanded());
      if (_inputFocusNode.hasFocus) {
        updateState(InputType.text);
      }
      _syncQuickRepliesVisibility();
    });
  }

  /// 同步快捷回复面板的显隐。
  ///
  /// 此前 `_showQuickReplies` 初值 false，全文件只有 `_insertQuickReply` 里
  /// 把它置回 false，**没有任何一处置为 true** —— 面板永远短路成
  /// `SizedBox.shrink()`，连带面板末尾的「管理」入口和 `QuickReplyManagePage`
  /// 一起成了不可达代码（QA#49）。
  ///
  /// 触发规则（本次定的默认，可调）：**输入框获得焦点且内容为空**时显示。
  /// 选它是因为面板本身就是输入框上方 60pt 的横向条、非模态，
  /// 定位就是「随手可点」；用户一开始打字就自动收起，不挡输入。
  void _syncQuickRepliesVisibility() {
    _showQuickReplies.value =
        _inputFocusNode.hasFocus &&
        _textController.text.trim().isEmpty &&
        _quickReplies.value.isNotEmpty;
  }

  /// 初始化事件监听器（输入框获取焦点自动切回文本模式）
  void _initEventListeners() {
    /// 加载本地草稿（避免信息丢失提升用户体验）
    final draft = _drafts.read();
    if (draft.text.isNotEmpty) {
      _setText(draft.text);
      // C3: 恢复上次离开时的光标位置（clamp 到合法区间，防止数据损坏）
      final cursor = draft.cursor;
      if (cursor != null) {
        final clamped = cursor.clamp(0, _textController.text.length);
        _textController.selection = TextSelection.collapsed(offset: clamped);
      }
    }

    // 监听输入框焦点变化，自动切换到文本输入模式
    // 已移至 _initFocusListener()
  }

  /// 设置键盘监听器（获取键盘高度，兼容多机型，动态设置输入区高度实现丝滑）
  void _setupKeyboardListener() {
    // 立即检查一次键盘状态
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final newKeyboardHeight = MediaQuery.viewInsetsOf(context).bottom;

      if (newKeyboardHeight != _keyboardHeight) {
        _cacheKeyboardHeight(newKeyboardHeight);
        _updateComposerHeightByKeyboard();
      }
    });

    // 监听后续的键盘变化：observer 与 State 生命周期绑定，仅注册一次
    _keyboardObserver = ChatKeyboardObserver(_updateComposerHeightByKeyboard);
    WidgetsBinding.instance.addObserver(_keyboardObserver);
    keyboardObserverAddCount++;
  }

  /// 处理键盘快捷键
  void _handleKeyboardShortcuts(KeyEvent event) {
    if (event is KeyDownEvent) {
      final logicalKey = event.logicalKey;

      // Command/Ctrl + Enter 发送消息
      if (HardwareKeyboard.instance.isControlPressed &&
          logicalKey == LogicalKeyboardKey.enter) {
        _handleSendPressed();
      }

      // Escape 键收起键盘和面板
      if (logicalKey == LogicalKeyboardKey.escape) {
        hideAllPanel();
      }

      // Command/Ctrl + K 切换输入模式
      if (HardwareKeyboard.instance.isControlPressed &&
          logicalKey == LogicalKeyboardKey.keyK) {
        updateState(
          _inputType.value == InputType.text ? InputType.voice : InputType.text,
        );
      }
    }
  }

  /// 根据系统键盘/自定义面板动态设置输入区高度
  /// 优化版本：快速响应，减少延迟
  void _updateComposerHeightByKeyboard() {
    if (!mounted) return;

    // 触发重绘，以便 build 方法中重新计算 panelHeight
    setState(() {});
    _notifyInputLayerExpanded(_isInputLayerExpanded());
  }

  bool _isInputLayerExpanded() {
    if (_inputType.value == InputType.emoji ||
        _inputType.value == InputType.extra) {
      return true;
    }
    if (_inputType.value == InputType.voice) {
      return false;
    }
    final viewInsets = MediaQuery.maybeOf(context)?.viewInsets.bottom ?? 0;
    // FocusNode 在系统收起键盘后可能仍保持 focus；返回行为应以真实
    // keyboard metrics 为准，否则 ChatPage 会继续拦截路由返回。
    return viewInsets > 0;
  }

  void _notifyInputLayerExpanded(bool expanded) {
    if (_lastInputLayerExpanded == expanded) return;
    _lastInputLayerExpanded = expanded;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _lastInputLayerExpanded != expanded) return;
      widget.onInputLayerExpandedChanged?.call(expanded);
    });
  }

  /// 初始化@提及监听器
  void _initMentionListener() {
    _textController.addListener(_handleMentionDetection);
  }

  /// 处理@提及检测
  void _handleMentionDetection() {
    // 只在群聊中启用 @提及功能
    if (widget.type != 'C2G') {
      _showMentionList.value = false;
      return;
    }

    final text = _textController.text;
    final selection = _textController.selection;

    // 使用工具方法检测 @提及 触发
    final (show, keyword) = MentionTextEditorHelper.detectMentionTrigger(
      text,
      selection,
    );

    if (show) {
      _showMentionList.value = true;
      _mentionKeyword.value = keyword;
      // 更新 Provider 中的关键词
      try {
        final container = ProviderScope.containerOf(context);
        container.read(mentionNotifierProvider.notifier).updateKeyword(keyword);
      } catch (_) {
        // Provider 可能未初始化，忽略
      }
    } else {
      _showMentionList.value = false;
      _mentionKeyword.value = '';
    }

    // 根据光标位置更新 @提及数据（处理删除操作）
    _mentionData = _mentionData.removeByCursorPosition(selection.extentOffset);
    _notifyMentionsChanged();
  }

  /// 处理选择 @提及候选项
  void _handleMentionSelected(MentionCandidate candidate) {
    final text = _textController.text;
    final selection = _textController.selection;

    // 使用工具方法插入 @提及
    final newValue = MentionTextEditorHelper.insertMention(
      text: text,
      selection: selection,
      candidate: candidate,
    );

    // 记录 @提及数据
    final atIndex = text.lastIndexOf('@', selection.extentOffset - 1);
    if (atIndex != -1) {
      final displayName = candidate.displayName;
      final endPos = atIndex + displayName.length + 2;
      final userId = candidate.isAllMention ? 'all' : candidate.userId;

      _mentionData = _mentionData.addMention(userId, atIndex, endPos);
      _notifyMentionsChanged();
    }

    _textController.value = newValue;
    _showMentionList.value = false;
    _mentionKeyword.value = '';
  }

  /// 通知 @提及变更
  void _notifyMentionsChanged() {
    widget.onMentionsChanged?.call(_mentionData.mentionIds);
  }

  /// 构建快捷回复面板
  Widget _buildQuickRepliesPanel() {
    return ValueListenableBuilder<bool>(
      valueListenable: _showQuickReplies,
      builder: (context, showQuickReplies, _) {
        if (!showQuickReplies) return const SizedBox.shrink();

        return ValueListenableBuilder<List<String>>(
          valueListenable: _quickReplies,
          builder: (context, replies, _) {
            final topBorder = BorderSide(
              color: _themeColor('outline').withValues(alpha: 0.1),
              width: 0.5,
            );
            return Container(
              key: const Key('chat_quick_replies'),
              height: max(
                AppSizes.touchTarget + AppSpacing.regular + topBorder.width,
                MediaQuery.textScalerOf(context)
                        .scale(_themeFontSize(FontSizeType.footnote)) +
                    AppSpacing.xxLarge,
              ),
              decoration: BoxDecoration(
                color: _themeColor('surface'),
                border: Border(top: topBorder),
              ),
              // BUG#101: 「管理」原来是这条横向 ListView 的末尾一项，8 条默认
              // 快捷回复在 360pt 逻辑宽下把它顶出屏幕；而横滑手势会让输入框
              // 失焦、键盘收起、整条栏消失 —— 用户永远够不到它。
              // 改成 Row + Expanded(滚动区) + 固定尾部按钮：位置仍在右端
              // （不动既有心智），但彻底不依赖滚动。
              child: Row(
                children: [
                  Expanded(
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      padding: AppSpacing.symmetricSmall,
                      itemCount: replies.length,
                      itemBuilder: (context, index) {
                        return Container(
                          margin: EdgeInsets.symmetric(
                            horizontal: AppSpacing.tiny,
                          ),
                          child: CupertinoButton(
                            onPressed: () => _insertQuickReply(replies[index]),
                            padding: EdgeInsets.symmetric(
                              horizontal: AppSpacing.medium,
                              vertical: AppSpacing.tiny,
                            ),
                            color:
                                Theme.of(context).brightness == Brightness.dark
                                ? AppColors.darkSurfaceGroupedTertiary
                                : AppColors.lightSurfaceGrouped,
                            child: Text(
                              replies[index],
                              style: context.textStyle(
                                FontSizeType.footnote,
                                color: _themeColor('textPrimary'),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  // 固定尾部：不随内容滚动的「管理」入口
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: AppSpacing.tiny),
                    decoration: BoxDecoration(
                      border: Border(
                        left: BorderSide(
                          color: _themeColor('outline').withValues(alpha: 0.1),
                          width: 0.5,
                        ),
                      ),
                    ),
                    child: CupertinoButton(
                      key: const Key('quick_reply_manage_button'),
                      minimumSize: const Size.square(AppSizes.touchTarget),
                      padding: EdgeInsets.zero,
                      onPressed: _openQuickReplyManage,
                      child: Icon(
                        semanticLabel: '管理快捷回复',
                        CupertinoIcons.slider_horizontal_3,
                        color: _themeColor('textSecondary'),
                        size: AppSizes.iconSizeMedium,
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  /// S2-b: 打开快捷回复管理页；返回后刷新 _quickReplies（反映用户增删改）
  Future<void> _openQuickReplyManage() async {
    final currentDefaults = _defaultQuickReplies;
    await Navigator.of(context).push(
      CupertinoPageRoute<void>(
        builder: (_) => QuickReplyManagePage(defaults: currentDefaults),
      ),
    );
    if (!mounted) return;
    await _loadQuickReplies();
  }

  /// 插入快捷回复
  void _insertQuickReply(String reply) {
    _textController.text = reply;
    _sendButtonVisible.value = true;
    _showQuickReplies.value = false;
  }

  /// 构建@提及列表
  Widget _buildMentionList() {
    // 只在群聊中显示 @提及列表
    if (widget.type != 'C2G') {
      return const SizedBox.shrink();
    }

    return ValueListenableBuilder<bool>(
      valueListenable: _showMentionList,
      builder: (context, showMentionList, _) {
        if (!showMentionList) return const SizedBox.shrink();

        return ValueListenableBuilder<String>(
          valueListenable: _mentionKeyword,
          builder: (context, keyword, _) {
            // 使用 Builder 获取 ProviderContainer
            return Builder(
              builder: (context) {
                // 从 ProviderContainer 获取状态
                final container = ProviderScope.containerOf(context);
                final mentionState = container.read(mentionNotifierProvider);

                return MentionListWidget(
                  candidates: mentionState.candidates,
                  keyword: keyword,
                  showAllMention: mentionState.showAllMention,
                  isAdmin: mentionState.isAdmin,
                  onSelected: _handleMentionSelected,
                  maxHeight: 180,
                );
              },
            );
          },
        );
      },
    );
  }

  void _refreshTextState() {
    final text = _textController.text.trim();
    _sendButtonVisible.value =
        widget.sendButtonVisibilityMode == SendButtonVisibilityMode.always ||
        text.isNotEmpty;
    _characterCount.value = text.characters.length;
    _syncQuickRepliesVisibility();
  }

  /// 处理文本控制器变化（带节流，存储草稿，发送文本变更回调）
  void _handleTextControllerChange() {
    if (_lastDraftText != _textController.text) {
      _lastDraftText = _textController.text;
      _textRevision++;
    }
    if (_debounceTimer?.isActive ?? false) {
      _debounceTimer?.cancel();
    }
    _debounceTimer = Timer(const Duration(milliseconds: 300), () {
      if (!mounted) return;
      unawaited(_processTextChange());
    });
  }

  /// 立即执行挂起的防抖，并返回草稿异步持久化的 Future。
  /// 进入多选的调用方必须 await 完成后再卸载 ChatInput。
  Future<void> flushDraft() {
    _debounceTimer?.cancel();
    if (!mounted) return Future<void>.value();
    return _processTextChange();
  }

  Future<void> _processTextChange() {
    _refreshTextState();

    // 调用方显式 maxLength 时超长不保存；仍按原时序同步通知 UI / onTextChanged。
    // 车道侧 _persistDraft 提供持久化失败提示与发送流程复用。
    final Future<void> write;
    final text = _textController.text.trim();
    final limit = widget.maxLength;
    if (limit == null || text.length <= limit) {
      write = _persistDraft();
    } else {
      write = Future<void>.value();
    }

    if (_drafts.isCurrent) widget.onTextChanged?.call(_textController.text);
    return write;
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    _textController.removeListener(_handleTextControllerChange);
    unawaited(_persistDraft());
    WidgetsBinding.instance.removeObserver(_keyboardObserver);
    _inputFocusNode.dispose();
    _keyboardListenerFocusNode.dispose();
    _textController.dispose();
    _bottomHeightController.dispose();
    _emojiShowing.dispose();
    _inputType.dispose();
    _sendButtonVisible.dispose();
    _characterCount.dispose();
    _isFocused.dispose();
    _showMentionList.dispose();
    _mentionKeyword.dispose();
    _showQuickReplies.dispose();
    _quickReplies.dispose();

    // 清理 @提及状态
    if (widget.type == 'C2G' && _drafts.isCurrent) {
      try {
        _mentionNotifier?.clear();
      } catch (_) {
        // Provider 可能未初始化，忽略
      }
    }
    _mentionSubscription?.close();
    _mentionSubscription = null;

    super.dispose();
  }

  /// 设置文本内容（支持emoji安全插入/裁剪，保持光标位置）
  void _setText(String insertText) {
    final maxLength = widget.maxLength;
    final oldValue = _textController.value;

    int start = oldValue.selection.start;
    int end = oldValue.selection.end;

    // 边界校验，防止崩溃
    if (start < 0 ||
        end < 0 ||
        start > oldValue.text.length ||
        end > oldValue.text.length) {
      start = end = oldValue.text.length;
    }

    String newText = oldValue.text.replaceRange(start, end, insertText);

    // Explicit caller limits count graphemes; never split UTF-16 surrogate pairs.
    if (maxLength != null && newText.characters.length > maxLength) {
      final retained = oldValue.text
          .replaceRange(start, end, '')
          .characters
          .length;
      final available = maxLength - retained;
      if (available <= 0) return;
      insertText = insertText.characters.take(available).toString();
      newText = oldValue.text.replaceRange(start, end, insertText);
    }
    final offset = start + insertText.length;
    _textController.value = TextEditingValue(
      text: newText,
      selection: TextSelection.collapsed(offset: offset),
    );
  }

  /// 公开的设置文本方法，供外部调用
  void setText(String text) {
    _textController.value = TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }

  /// 处理发送按钮点击（异步发送，草稿清理，安全判断 mounted）
  Future<bool> _persistDraft() async {
    _debounceTimer?.cancel();
    try {
      await _drafts.save(
        _textController.text,
        cursor: _textController.selection.baseOffset,
      );
      return true;
    } catch (error) {
      debugPrint('[chat-input] draft save: ${error.runtimeType}');
      if (mounted && _drafts.isCurrent) {
        unawaited(AppLoading.showError(t.common.saveFailed));
      }
      return false;
    }
  }

  Future<void> _handleSendPressed() async {
    if (!_drafts.isCurrent || _sendInFlight) return;
    final text = _textController.text.trim();
    if (text.isEmpty) return;
    if (PlaintextTextLimit.exceeded(text)) {
      AppLoading.showBackendError(t.common.textTooLarge);
      await _persistDraft();
      return;
    }
    final revision = _textRevision;
    final type = widget.type;
    final peer = widget.peerId;
    bool current() =>
        mounted &&
        _drafts.isCurrent &&
        widget.type == type &&
        widget.peerId == peer;
    _sendInFlight = true;
    var accepted = false;
    try {
      final submission = (text: text, draftSaved: _persistDraft());
      final receipt = await widget.onSendPressed(submission);
      if (!current() || !receipt.accepted) return;
      accepted = true;
      final unchanged = _textRevision == revision;
      if (unchanged) {
        _textController.clear();
        _mentionData = const MentionData();
        _notifyMentionsChanged();
      }
      _refreshTextState();
      // Persist the empty or next draft before releasing its original send identity.
      if (!await _persistDraft() || !current()) return;
      final pending = receipt.completedPendingJson;
      if (pending != null) await _drafts.clearPendingSend(pending);
      if (mounted && current() && unchanged && _textRevision == revision + 1) {
        FocusScope.of(context).unfocus();
      }
    } catch (error) {
      debugPrint('[chat-input] send completion: ${error.runtimeType}');
      if (current()) {
        unawaited(
          AppLoading.showError(
            accepted ? t.common.saveFailed : t.common.sendFailed,
          ),
        );
      }
    } finally {
      _sendInFlight = false;
    }
  }

  /// 统一对外收起键盘、emoji 和 extra，保留输入行本身的高度。
  void hideAllPanel() {
    FocusScope.of(context).unfocus();
    _inputType.value = InputType.text;
    _isTransitioningToTextFromPanel = false;
    _emojiShowing.value = false;
    _notifyInputLayerExpanded(false);
  }

  /// 对外提供unfocus方法，用于收起输入框和面板
  void unfocus() => hideAllPanel();

  /// 获取当前消息的 @提及 ID 列表
  List<String> getMentionIds() {
    return _mentionData.mentionIds;
  }

  /// 获取当前消息的 @提及数据
  MentionData getMentionData() {
    return _mentionData;
  }

  /// 手动触发 @提及列表（供外部调用）
  void showMentionPicker() {
    if (widget.type == 'C2G') {
      // 在光标位置插入 @ 符号
      final text = _textController.text;
      final selection = _textController.selection;
      // 未聚焦过输入框时 selection 为 -1（无效），此时在文本末尾追加，
      // 避免 replaceRange(-1, ...) 抛 RangeError。
      final start = selection.start < 0 ? text.length : selection.start;
      final end = selection.end < 0 ? text.length : selection.end;
      final newText = text.replaceRange(start, end, '@');
      _textController.value = TextEditingValue(
        text: newText,
        selection: TextSelection.collapsed(offset: start + 1),
      );
      // 触发 @提及 检测
      _handleMentionDetection();
    }
  }

  /// 切换输入类型（文本/语音/表情/扩展面板），优化版本：实现键盘高度锁定 (Height Locking) 消除闪烁
  Future<void> updateState(InputType type) async {
    if (type == _inputType.value) return;

    final oldType = _inputType.value;
    _inputType.value = type;
    _emojiShowing.value = type == InputType.emoji;

    if (type == InputType.text) {
      // 切换到文本输入，先收起面板，再唤起键盘
      if (oldType == InputType.emoji || oldType == InputType.extra) {
        _isTransitioningToTextFromPanel = true;
      }

      _updateComposerHeightByKeyboard(); // 先更新高度
      // 立即请求焦点，不使用 await 延迟，减少空白闪烁
      if (mounted) {
        FocusScope.of(context).requestFocus(_inputFocusNode);
      }
    } else if (type == InputType.voice) {
      // 切换到语音模式，收起所有面板
      FocusScope.of(context).unfocus();
      // 等待键盘收起的微小延迟
      await Future<dynamic>.delayed(const Duration(milliseconds: 50));
      _updateComposerHeightByKeyboard();
    } else {
      // 切换到emoji/extra：不等待键盘收起，直接展示面板（利用已缓存的 _keyboardHeight 作为 panelHeight）
      // 这就是业界标杆的“高度锁定”机制，消除切换闪烁
      FocusScope.of(context).unfocus();

      if (mounted) {
        // 直接重建，因为面板的高度会使用刚才锁定的键盘高度
        setState(() {});
      }
    }
  }

  /// 构建底部容器（emoji/扩展面板，带动画）—— 丝滑高度逻辑
  Widget _buildBottomContainer({
    required Widget child,
    required double height,
  }) {
    // 如果高度为0，且不显示，则隐藏（避免点击穿透等问题）
    if (height <= 0) {
      return const SizedBox.shrink();
    }

    return SizedBox(
      height: height,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque, // 面板区域消费手势，避免向上冒泡触发返回/侧滑
        onTap: () {}, // 故意留空：仅用于消费 tap 手势，不执行任何动作
        child: child,
      ),
    );
  }

  /// 构建底部项目（emoji/扩展面板内容）
  Widget _buildBottomItems() {
    return ValueListenableBuilder<InputType>(
      valueListenable: _inputType,
      builder: (context, inputType, _) {
        if (inputType == InputType.extra) {
          // 扩展功能面板
          return widget.extraWidget ?? Center(child: Text(t.chat.extraItems));
        } else if (inputType == InputType.emoji) {
          final columns = MediaQuery.sizeOf(context).width ~/ (fontSize + 10);
          return ValueListenableBuilder<bool>(
            valueListenable: _emojiShowing,
            builder: (context, emojiShowing, _) {
              return Offstage(
                offstage: !emojiShowing,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque, // 面板命中不穿透，避免触发外层返回/侧滑
                  child: EmojiPicker(
                    onEmojiSelected: (Category? category, Emoji emoji) {
                      _setText(emoji.emoji);
                    },
                    onBackspacePressed: () {
                      if (_textController.text.isNotEmpty) {
                        _textController
                          ..text = _textController.text.characters
                              .skipLast(1)
                              .toString()
                          ..selection = TextSelection.fromPosition(
                            TextPosition(offset: _textController.text.length),
                          );
                      }
                    },
                    config: Config(
                      // 5.0 默认 emojiSet 改为英文集；显式传全集保持多语言表情搜索。
                      emojiSet: getEmojiSetFromAllLocales,
                      checkPlatformCompatibility: true,
                      emojiViewConfig: EmojiViewConfig(
                        columns: columns,
                        emojiSizeMax: fontSize,
                        verticalSpacing: 0,
                        horizontalSpacing: 4,
                        recentsLimit: columns * 3 - 2,
                        buttonMode: ButtonMode.MATERIAL,
                        backgroundColor: _themeColor('surface'),
                      ),
                      skinToneConfig: SkinToneConfig(
                        indicatorColor: _themeColor('surface'),
                      ),
                      categoryViewConfig: CategoryViewConfig(
                        tabBarHeight: 48,
                        backgroundColor: _themeColor('surface'),
                        iconColor: _themeColor('textSecondary'),
                        iconColorSelected: _themeColor('primary'),
                        indicatorColor: _themeColor('primary'),
                        categoryIcons: const CategoryIcons(
                          recentIcon: CupertinoIcons.clock,
                          smileyIcon: CupertinoIcons.smiley,
                          animalIcon: CupertinoIcons.paw,
                          foodIcon: CupertinoIcons.leaf_arrow_circlepath,
                          activityIcon: CupertinoIcons.sportscourt,
                          travelIcon: CupertinoIcons.car,
                          objectIcon: CupertinoIcons.lightbulb,
                          symbolIcon: CupertinoIcons.asterisk_circle,
                          flagIcon: CupertinoIcons.flag,
                        ),
                      ),
                      bottomActionBarConfig: BottomActionBarConfig(
                        enabled: true,
                        backgroundColor: _themeColor('surface'),
                        buttonColor: _themeColor('primary'),
                        buttonIconColor: AppColors.onPrimary,
                      ),
                      searchViewConfig: SearchViewConfig(
                        backgroundColor: _themeColor('surface'),
                        buttonIconColor: _themeColor('primary'),
                      ),
                    ),
                  ),
                ),
              );
            },
          );
        }
        return const SizedBox();
      },
    );
  }

  /// 构建输入框（支持多行、emoji、安全选择等，支持键盘快捷键）
  Widget _buildInputField() {
    return ValueListenableBuilder<bool>(
      valueListenable: _isFocused,
      builder: (context, isFocused, _) {
        return KeyboardListener(
          focusNode: _keyboardListenerFocusNode,
          onKeyEvent: _handleKeyboardShortcuts,
          child: GestureDetector(
            onTap: () {
              updateState(InputType.text);
              widget.onTextFieldTap?.call();
            },
            child: CupertinoTextField(
              enableSuggestions: true,
              autocorrect: widget.autocorrect ?? true,
              key: const Key('chat_message_input'),
              controller: _textController,
              focusNode: _inputFocusNode,
              maxLines: widget.maxLines,
              minLines: widget.minLines,
              maxLength: widget.maxLength,
              enableInteractiveSelection: true,
              keyboardAppearance:
                  widget.keyboardAppearance ?? Theme.of(context).brightness,
              cursorColor: AppColors.getIosBlue(Theme.of(context).brightness),
              keyboardType: widget.keyboardType,
              textCapitalization: widget.textCapitalization,
              textInputAction: widget.textInputAction,
              placeholder: widget.hintText ?? t.chat.messageInputHint,
              placeholderStyle: TextStyle(
                color: _themeColor('textSecondary'),
                fontSize: _themeFontSize(FontSizeType.medium),
              ),
              decoration: null,
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.small),
              style: TextStyle(
                color: _themeColor('textPrimary'),
                fontSize: _themeFontSize(FontSizeType.medium),
              ),
              onChanged: (val) {
                _handleTextControllerChange();
              },
              onTapOutside: (_) {
                // 不做额外处理，由 GestureDetector 的 onTap 处理
              },
              onSubmitted: (_) => _handleSendPressed(),
            ),
          ),
        );
      },
    );
  }

  /// 构建语音输入组件（使用增强版语音录制器或自定义组件）
  Widget _buildVoiceInput() {
    if (widget.voiceWidget != null) {
      return widget.voiceWidget!;
    }
    return SizedBox.shrink();
  }

  /// 构建输入按钮（文本/语音切换，AnimatedSwitcher 平滑过渡）
  Widget _buildInputButton() {
    return ValueListenableBuilder<InputType>(
      valueListenable: _inputType,
      builder: (context, inputType, _) {
        return AnimatedSwitcher(
          duration: const Duration(milliseconds: 200),
          transitionBuilder: (child, anim) {
            return FadeTransition(
              opacity: anim,
              child: SizeTransition(
                sizeFactor: anim,
                alignment: Alignment.topCenter,
                child: child,
              ),
            );
          },
          child: inputType == InputType.voice
              ? KeyedSubtree(
                  key: const ValueKey('voice'),
                  child: _buildVoiceInput(),
                )
              : KeyedSubtree(
                  key: const ValueKey('text'),
                  child: _buildInputField(),
                ),
        );
      },
    );
  }

  /// 构建左侧按钮（语音/键盘切换）
  Widget _buildLeftButton() {
    return ValueListenableBuilder<InputType>(
      valueListenable: _inputType,
      builder: (context, inputType, _) {
        // 这是个切换按钮，标签必须跟随当前态描述"按下去会发生什么"，
        // 否则读屏用户听到的是静态名词，不知道现在按下是切语音还是切键盘。
        final isVoice = inputType == InputType.voice;
        return Semantics(
          label: isVoice
              ? t.chat.switchToKeyboardInput
              : t.chat.switchToVoiceInput,
          child: CupertinoButton(
            padding: EdgeInsets.zero,
            onPressed: () {
              if (isVoice) {
                updateState(InputType.text);
              } else {
                updateState(InputType.voice);
              }
            },
            minimumSize: const Size.square(AppSizes.touchTarget),
            child: Icon(
              isVoice ? CupertinoIcons.keyboard : CupertinoIcons.mic,
              size: AppSizes.iconSizeMedium,
              color: isVoice
                  ? AppColors.getIosBlue(Theme.of(context).brightness)
                  : _themeColor('textSecondary'),
            ),
          ),
        );
      },
    );
  }

  /// 构建 @提及按钮（仅群聊 C2G 显示）：点击复用 showMentionPicker()
  /// 在光标处插入 @ 并唤起成员选择列表，避免大群里手动敲 @ 不易发现。
  Widget _buildMentionButton() {
    // 仅群聊显示，与 @提及仅群聊生效的语义一致
    if (widget.type != 'C2G') return const SizedBox.shrink();
    return Tooltip(
      message: t.mention.pickButtonTooltip,
      child: CupertinoButton(
        key: const Key('chat_mention_button'),
        padding: EdgeInsets.zero,
        onPressed: showMentionPicker,
        minimumSize: const Size.square(AppSizes.touchTarget),
        child: Icon(
          CupertinoIcons.at,
          size: AppSizes.iconSizeMedium,
          color: _themeColor('textSecondary'),
        ),
      ),
    );
  }

  /// 构建表情按钮
  Widget _buildEmojiButton() {
    return ValueListenableBuilder<InputType>(
      valueListenable: _inputType,
      builder: (context, inputType, _) {
        // 同 _buildLeftButton：切换按钮的标签跟随当前态
        final isEmoji = inputType == InputType.emoji;
        return Semantics(
          label: isEmoji ? t.chat.switchToKeyboardInput : t.common.expression,
          child: CupertinoButton(
            padding: EdgeInsets.zero,
            onPressed: () {
              updateState(isEmoji ? InputType.text : InputType.emoji);
            },
            minimumSize: const Size.square(AppSizes.touchTarget),
            child: Icon(
              isEmoji ? CupertinoIcons.keyboard : CupertinoIcons.smiley,
              size: AppSizes.iconSizeMedium,
              color: isEmoji
                  ? AppColors.getIosBlue(Theme.of(context).brightness)
                  : _themeColor('textSecondary'),
            ),
          ),
        );
      },
    );
  }

  /// 构建附加功能按钮
  Widget _buildExtraButton() {
    return ValueListenableBuilder<bool>(
      valueListenable: _sendButtonVisible,
      builder: (context, sendButtonVisible, _) {
        return AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          transitionBuilder: (child, animation) {
            return ScaleTransition(scale: animation, child: child);
          },
          child: sendButtonVisible
              ? const SizedBox.shrink(key: ValueKey('empty_extra'))
              : Semantics(
                  label: t.chat.extraItems,
                  child: CupertinoButton(
                    padding: EdgeInsets.zero,
                    key: const ValueKey('extra_button'),
                    onPressed: () {
                      updateState(
                        _inputType.value != InputType.extra
                            ? InputType.extra
                            : InputType.text,
                      );
                    },
                    minimumSize: const Size.square(AppSizes.touchTarget),
                    child: Icon(
                      CupertinoIcons.plus_circle,
                      size: AppSizes.iconSizeMedium,
                      color: _themeColor('textSecondary'),
                    ),
                  ),
                ),
        );
      },
    );
  }

  /// 构建发送按钮（带动画效果，iOS 17 风格）
  Widget _buildSendButton() {
    return ValueListenableBuilder<bool>(
      valueListenable: _sendButtonVisible,
      builder: (context, sendButtonVisible, _) {
        return AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          transitionBuilder: (child, animation) {
            return ScaleTransition(scale: animation, child: child);
          },
          child: sendButtonVisible
              ? Semantics(
                  label: t.chat.send,
                  child: CupertinoButton(
                    key: const ValueKey('send_button'),
                    padding: EdgeInsets.zero,
                    minimumSize: const Size.square(AppSizes.touchTarget),
                    onPressed: _handleSendPressed,
                    child: Container(
                      key: const ValueKey('send_button_inner'),
                      width: AppSpacing.xxLarge,
                      height: AppSpacing.xxLarge,
                      decoration: const BoxDecoration(
                        color: AppColors.primaryDark,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        CupertinoIcons.arrow_up,
                        size: AppSizes.iconSizeSmall,
                        color: AppColors.onPrimary,
                      ),
                    ),
                  ),
                )
              : const SizedBox.shrink(key: ValueKey('empty_button')),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final view = View.of(context);
    final bottomInset = view.viewInsets.bottom / view.devicePixelRatio;
    final bottomPadding = MediaQuery.paddingOf(context).bottom;

    _cacheKeyboardHeight(bottomInset);

    final targetPanelHeight = _keyboardHeight > 0
        ? _keyboardHeight
        : _softKeyHeight;
    double panelHeight = 0;

    if (_inputType.value == InputType.emoji ||
        _inputType.value == InputType.extra) {
      // extra 面板内容高约 304dp(2行×108+指示器)，矮键盘机型上若面板高
      // 锁死为键盘高会裁掉第二行的文字标签，故给下限。
      panelHeight = _inputType.value == InputType.extra
          ? max(targetPanelHeight, 316)
          : targetPanelHeight;
    } else if (_inputType.value == InputType.text) {
      if (_isTransitioningToTextFromPanel) {
        panelHeight = max(targetPanelHeight, bottomInset);
        if (bottomInset >= targetPanelHeight * 0.9) {
          _isTransitioningToTextFromPanel = false;
        }
      } else {
        panelHeight = bottomInset;
      }
    } else {
      panelHeight = 0;
    }

    _notifyInputLayerExpanded(_isInputLayerExpanded());

    // 禁言状态：显示禁言提示条替代输入区
    if (widget.isMuted) {
      return Container(
        color: widget.backgroundColor ?? _themeColor('surface'),
        padding: EdgeInsets.only(bottom: bottomPadding),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                color: _themeColor('error').withValues(alpha: 0.08),
                border: Border(
                  top: BorderSide(
                    color: _themeColor('error').withValues(alpha: 0.2),
                    width: 0.5,
                  ),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    CupertinoIcons.volume_off,
                    size: 18,
                    color: _themeColor('error').withValues(alpha: 0.7),
                  ),
                  AppSpacing.horizontalSmall,
                  Flexible(
                    child: Text(
                      widget.muteMessage ?? t.common.mutedCannotSend,
                      style: TextStyle(
                        color: _themeColor('error').withValues(alpha: 0.8),
                        fontSize: _themeFontSize(FontSizeType.small),
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final composerBgColor = isDark
        ? AppColors.darkSurface
        : AppColors.lightSurfaceGrouped;

    return Container(
      key: const Key('chat_composer_surface'),
      color: widget.backgroundColor ?? composerBgColor,
      child: Column(
        children: [
          // @提及候选列表。
          //
          // 必须放在这里当输入区的同级兄弟，不能塞进输入框内部的 Stack 再用
          // Positioned(bottom: 50) 浮上来：Clip.none 只让溢出内容**画得出来**，
          // 命中测试不会越过父 RenderBox 边界，结果就是「列表看得见、点了没反应」。
          // 已用最小复现验证过（Stack + Clip.none + Positioned 溢出区 tap 不生效）。
          _buildMentionList(),

          // 引用消息提示条
          if (widget.quoteTipsWidget != null) widget.quoteTipsWidget!,

          // 主输入区域
          Container(
            padding: const EdgeInsets.all(AppSpacing.small),
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(
                  color: AppColors.getIosSeparator(Theme.of(context).brightness)
                      .withValues(alpha: 0.3),
                  width: 0.33,
                ),
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                // 左侧语音/键盘切换按钮
                _buildLeftButton(),

                // 中间输入区域（文本输入框或语音按钮）
                Expanded(
                  child: ValueListenableBuilder<bool>(
                    valueListenable: _isFocused,
                    builder: (context, isFocused, _) {
                      return Container(
                        key: const Key('chat_composer_field_surface'),
                        constraints: const BoxConstraints(minHeight: 44),
                        margin: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.tiny,
                        ),
                        decoration: BoxDecoration(
                          color: isDark
                              ? AppColors.darkSurfaceGroupedTertiary
                              : AppColors.lightSurface,
                          borderRadius: AppRadius.borderRadiusLarge,
                          border: Border.all(
                            color: isFocused
                                ? AppColors.getIosBlue(
                                    Theme.of(context).brightness,
                                  ).withValues(alpha: 0.6)
                                : AppColors.getIosSeparator(
                                    Theme.of(context).brightness,
                                  ).withValues(alpha: 0.2),
                            width: isFocused ? 1.0 : 0.5,
                          ),
                        ),
                        // @提及列表已上移为输入区的同级兄弟（见本文件 Column
                        // 顶部注释）：原先挂在这个 Stack 里靠 Positioned 浮出
                        // 边界，命中测试收不到，点了没反应。这里不再需要 Stack。
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.medium,
                          ),
                          child: _buildInputButton(),
                        ),
                      );
                    },
                  ),
                ),

                // @提及按钮（仅群聊显示）
                _buildMentionButton(),

                // 表情按钮
                _buildEmojiButton(),

                // 发送按钮或附加功能按钮
                ValueListenableBuilder<bool>(
                  valueListenable: _sendButtonVisible,
                  builder: (context, sendButtonVisible, _) {
                    return sendButtonVisible
                        ? _buildSendButton()
                        : _buildExtraButton();
                  },
                ),
              ],
            ),
          ),

          // 快捷回复面板
          // 必须排在底部面板**之前**：键盘弹起时 _buildBottomContainer 的高度
          // 等于键盘高度，排在它后面会被整体推出屏幕外，永远看不见。
          _buildQuickRepliesPanel(),

          // 底部面板
          _buildBottomContainer(
            child: _buildBottomItems(),
            height: panelHeight,
          ),

          // 安全区填充
          if (panelHeight == 0) SizedBox(height: bottomPadding),
        ],
      ),
    );
  }
}
