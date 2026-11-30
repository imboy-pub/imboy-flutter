import 'dart:async';

import 'package:imboy/component/ui/app_back_scope.dart';
import 'package:imboy/service/auth_session_scope.dart';
import 'package:imboy/service/account_draft_store.dart';
import 'package:imboy/service/pending_text_send.dart';
import 'package:imboy/config/env.dart';
import 'package:imboy/page/chat/chat/services/chat_archive_service.dart';

import 'chat_back_handler.dart';

import 'package:imboy/component/chat/chat_web_links.dart';

import 'package:imboy/component/ui/bot_badge.dart';
import 'package:imboy/store/repository/contact_repo_sqlite.dart';
import 'package:imboy/theme/default/app_spacing.dart';

import 'package:flutter/gestures.dart';

import 'message_location_visibility.dart';

import 'package:go_router/go_router.dart';
import 'package:imboy/component/dialog/ai_plaintext_confirm_dialog.dart';
import 'package:imboy/component/dialog/e2ee_recovery_guide_dialog.dart';

import 'barrel/ui_packages.dart';
import 'barrel/imboy_packages.dart';
import 'barrel/page_packages.dart';
import 'barrel/store_packages.dart';
import 'barrel/chat_widgets.dart';

import 'attachment_handler.dart';

import 'message_action_handler.dart';

import 'mixin/chat_event_subscription_manager.dart';

import 'mixin/message_event_handler.dart';

import 'mixin/selection_handler.dart';

import '../widget/message_semantics.dart';
import '../widget/message_quick_action_menu.dart';
import '../widget/typing_indicator.dart';
import '../widget/chat_history_status.dart';

import 'package:flutter_chat_ui/flutter_chat_ui.dart' as flutter_chat_ui;
// A4（FCH-20261130-V3）：hosted flutter_chat_ui 2.12.0 的 ChatMessage 从
// package:provider 读 OnMessageDoubleTapCallback（Chat 构造器无此参数，
// Vendor fork 曾加过）。用 provider 包在 Chat 子树内注入，见
// _buildMessageBuilders.chatAnimatedListBuilder。
import 'package:provider/provider.dart' as flutter_provider;
import 'package:imboy/component/chat/chat_ui_image_message.dart';
import 'package:imboy/component/chat/chat_ui_text_decoration.dart';
// A4 接线收口：正式 AudioMessage/VideoMessage 路径直调 IMBoy Builder
// （A2 message_audio_builder 门面按 dart.library.io 条件导出 mobile 实现；
//  A3 imboyVideoMessageBuilder 工厂）。bridge 适配层已随直调退役。
// 注意：AudioMessageBuilder 与 flutter_chat_core 的同名 builder typedef 冲突，
// 必须 前缀导入（message.dart 同款问题的另一解法）。
import 'package:imboy/component/chat/message_audio_builder.dart'
    as imboy_audio
    show AudioMessageBuilder;
import 'package:imboy/component/chat/message_video_builder.dart'
    show imboyVideoMessageBuilder;
import 'package:imboy/theme/providers/theme_provider.dart';
import 'package:imboy/service/message_type_constants.dart';
import 'package:imboy/store/model/model_parse_utils.dart';
import 'package:imboy/service/message_type_normalizer.dart';
// T4.2b: 域 MessageStatus（与 flutter_chat_core.MessageStatus 同名,用前缀避免冲突）
import 'package:imboy/modules/messaging/domain/message_status.dart'
    as domain_msg;

// 多选消息（chat_multi_select_v1 / W2-E；Central Wiring §12 接线）
import 'package:imboy/app_core/feature_flags/app_feature_registry.dart';
import 'package:imboy/app_core/feature_flags/feature_keys.dart';
import 'package:imboy/modules/messaging/domain/selection/message_selection.dart';
import 'package:imboy/modules/messaging/domain/selection/message_selectability.dart';

// 多选接线（W5-G1 G1-9 抽离：策略/handler/对账/action bar 面板）。
// messageSelectionTraitsOf（G1-7 移至 services/message_selection_traits.dart）
// 经下方 chat_message_item.dart 的 re-export 解析。
import 'chat_multi_select_wiring.dart';
import '../widget/message_multi_select_action_bar.dart';

// CustomMessageBuilder 需要显式导入（与 flutter_chat_core 冲突）
import 'package:imboy/component/chat/message.dart'
    show CustomMessageBuilder, confirmOpenFile;
import 'package:imboy/component/chat/message_agent_task_builder.dart';
import 'package:imboy/component/chat/agent_task_progress_banner.dart';
import 'package:imboy/component/chat/mention_provider.dart'
    show mentionNotifierProvider;
import 'package:imboy/component/chat/mention_text_reducer.dart'
    show MentionTextReducer;

import 'package:imboy/service/storage.dart';

// 显式导入 E2EE 事件（barrel 用 show 白名单未含 E2EEPeerKeyChangedEvent）
import 'package:imboy/service/events/message_events.dart';
import 'package:imboy/service/compliance_key_service.dart';
import 'package:imboy/service/encryption_mode.dart';

import 'e2ee_peer_key_warning_rule.dart';

import 'package:imboy/component/ui/avatar.dart' as imboy;

import 'chat_message_item.dart';

// 性能优化开关：设置为 true 使用优化的 ChatMessageList，false 使用原 ChatAnimatedList
const bool _useOptimizedMessageList = false;

/// 帧耗时采集开关（`flutter run --dart-define=IMBOY_PERF=1`）。
///
/// 关闭时零开销：不订阅 SchedulerBinding 的 timingsCallback。
/// 打开后按「一次聊天会话」采集，退出会话时在控制台打印
/// p50/p95 帧耗时与掉帧率 —— 优化前后的对比要拿这两个数说话。
const bool _perfSampling = bool.fromEnvironment('IMBOY_PERF');

/// 超过这个长度就不再判断"是否纯 emoji"（放大渲染对长文本没意义，
/// 而 isOnlyEmoji 的正则会扫全文，每条可见消息每帧都跑）。
const int _kOnlyEmojiScanMaxChars = 64;

class ChatPage extends ConsumerStatefulWidget {
  final String type; // 聊天类型 [C2C | C2G | C2S]
  final String peerId; // 对方ID (用户ID/群组ID/服务ID)
  final String peerAvatar; // 对方头像
  final String peerTitle; // 对方标题/名称
  final String peerSign; // 对方签名
  final String msgId; // 消息ID (用于定位特定消息)
  // 可选配置参数
  final Map<String, dynamic>? options;
  /*
    options可能包含的字段:
    {
      'memberCount':1, // 成员数量，C2G 群聊消息用的
      'popTime':1, // 通过设置 popTime 控制回退几次
      'computeTitle':'', // 计算标题
      'showConversation': true // 面对面建群的时候为false
    }
  */
  const ChatPage({
    super.key,
    this.type = 'C2C',
    required this.peerId,
    required this.peerTitle,
    required this.peerAvatar,
    required this.peerSign,
    this.msgId = '',
    this.options,
  });
  @override
  ConsumerState<ChatPage> createState() => ChatPageState();
}

class ChatPageState extends ConsumerState<ChatPage>
    with MessageEventHandler, SelectionHandler {
  final _locationSession = authSessionReader.current;
  final _locationEndpoint = Env().apiBaseUrl;
  int _quoteRequest = 0;

  bool get _locationIsCurrent =>
      mounted &&
      authSessionReader.isCurrent(_locationSession) &&
      Env().apiBaseUrl == _locationEndpoint;
  // 使用 Riverpod Provider 替代 GetX
  // state 已移除 - 在 build 方法中通过 ref.watch(chatProvider) 获取

  // ===== MessageEventHandler Mixin 所需的实现 =====

  @override
  String get currentUserId => UserRepoLocal.to.currentUid;

  @override
  dynamic get messageActionHandler => _messageActionHandler;

  // 消息重试回调
  @override
  Future<void> onMessageRetry(String messageId) => _onMessageRetry(messageId);

  // 更新引用消息的回调
  @override
  Future<void> updateQuoteMessage(Message? msg) async {
    setState(() => quoteMessage = msg);
  }

  // ===== SelectionHandler Mixin 所需的实现 =====

  @override
  String get conversationUk3 => _conversationUk3;

  @override
  Map<String, dynamic> get peer => {
    'id': widget.peerId,
    'avatar': widget.peerAvatar,
    'title': widget.peerTitle,
    'sign': widget.peerSign,
  };

  @override
  GlobalKey get chatInputKey => _chatInputKey;

  @override
  bool get burnEnabled => _burnEnabled;

  @override
  int get burnAfterMs => _burnAfterMs;

  @override
  Future<bool> Function(Message message)? get onMessageCreated => _addMessage;

  @override
  dynamic get attachmentHandler => _attachmentHandler;

  static const MethodChannel _secureChannel = MethodChannel('imboy/secure');
  static final Stream<int> _burnTicker = Stream<int>.periodic(
    const Duration(seconds: 1),
    (i) => i,
  ).asBroadcastStream();
  bool _showAppBar = true; // 控制顶部导航栏显示/隐藏

  /// C2C 对端账号类型（0=真人 1=AI 2=官方），透明 AI 徽章数据源
  int _peerAccountType = 0;
  String newGroupName = ""; // 新群组名称
  int get maxAssetsCount => 9; // 最大可选资源数量
  List<AssetEntity> assets = <AssetEntity>[]; // 选择的资源列表
  Message? quoteMessage; // 引用的消息
  final GlobalKey<ChatInputState> _chatInputKey = GlobalKey<ChatInputState>();
  final performanceMonitor = ChatPerformanceMonitor();

  // @提及相关状态
  List<String> _currentMentionIds = [];

  /// F5-A slice-4b: 当前用户在本群的角色
  /// - 0：未加载 / 非群聊 / 查无记录（decision 内核按"非 admin"安全默认处理）
  /// - 1..5：对齐后端 include/group_role.hrl
  /// 异步加载见 `_preloadCurrentUserGroupRole`；失败静默回退 0，不阻塞聊天
  int _currentUserGroupRole = 0;

  // 消息发送防抖
  DateTime? _lastSendTime;
  // 输入状态发送防抖
  DateTime? _lastTypingSendTime;
  Timer? _typingTimer;

  static const Duration _sendDebounceDuration = Duration(milliseconds: 500);
  late final ValueNotifier<double> composerHeightNotifier;
  Timer? _cleanupTimer;
  // 可视阈值已读：延迟计时与去重集合
  final Map<String, Timer> _readDelayTimers = {};
  final Set<String> _readCommitted = {};
  // 防止重复滚动到底部（避免在每次 build 时都创建回调）
  bool _hasScrolledToBottom = false;
  // 消息ID集合，用于防止 eventBus 重复渲染消息
  final Set<String> msgIds = {};
  final User currentUser = User(
    id: UserRepoLocal.to.currentUid,
    name: UserRepoLocal.to.current.nickname,
    imageSource: UserRepoLocal.to.current.avatar,
  );
  late ConversationModel conversation; // 当前会话
  bool _conversationInitialized = false;
  late User _peerUser; // 对方用户信息
  String? _editingMessageId; // 当前正在编辑的消息ID
  int _editingGeneration = 0;
  bool _burnEnabled = false;
  int _burnAfterMs = 30000;
  StreamSubscription<dynamic>? _connectivitySubscription; // 网络状态监听

  // 附件处理器（延迟初始化，依赖 conversationUk3）
  late final ChatAttachmentHandler _attachmentHandler;

  // 消息操作处理器
  late final MessageActionHandler _messageActionHandler;

  // 用于定位目标消息的 GlobalKey
  final GlobalKey _targetMessageKey = GlobalKey();
  String? _locationTargetId;

  // 消息列表滚动 controller：由本页 State 创建并销毁。
  // 不放入 autoDispose 的 MessageScrollManager：provider 回收与列表
  // Scrollable unmount 时序不受控，惯性滚动中退出页面会触发
  // "A ScrollController was used after being disposed" 断言。
  final ScrollController _messageScrollController = ScrollController();

  // 保存 ChatNotifier 引用，用于在 dispose 中安全访问
  late final ChatNotifier _chatNotifier;

  // ===== 便利访问器（替代 UIEventHandlerMixinState 接口） =====

  // 获取消息滚动管理器
  MessageScrollManager get messageScrollNotifier =>
      ref.read(messageScrollManagerProvider.notifier);

  // 安全获取 conversationUk3
  // 避免 LateInitializationError：优先使用路由参数/已初始化会话，否则通过标准生成器生成
  String get _conversationUk3 {
    final fromOptions = widget.options?['conversationUk3'];
    if (fromOptions is String && fromOptions.isNotEmpty) {
      return fromOptions;
    }

    if (_isConversationInitialized) {
      return conversation.uk3;
    }

    return ConversationUk3Generator.generateSmart(
      type: _chatType,
      currentUserId: UserRepoLocal.to.currentUid,
      peerId: widget.peerId,
    );
  }

  /// 统一归一化聊天类型，避免历史脏值（如 'null'）继续向下游扩散
  String get _chatType => MessageFlowType.normalize(widget.type);

  // 检查 conversation 是否已初始化
  bool get _isConversationInitialized => _conversationInitialized;

  // 页面初始化
  @override
  void initState() {
    super.initState();

    // 保存 ChatNotifier 引用，用于在 dispose 中安全访问
    _chatNotifier = ref.read(chatProvider.notifier);

    // LT02-SEC-01（AI-ID=B）：注册 AI 明文首次确认弹窗处理器（幂等）。
    // 消息/附件路径在共享身份门要求确认时经全局 navigator 弹出本会话
    // 确认框；retry 等非 UI 语境不注册、不弹窗、不放行。
    registerAiPlaintextPromptHandler();

    // 透明 AI 徽章数据源：C2C 查对端 account_type（仅 UI 徽章渲染；
    // 不再参与发送豁免判定——豁免只由 AiPlaintextGate 用户确认授权）。
    // 本地 contact 无行（如从 AI 广场首聊 agent）时向服务端同步一次——
    // user/show 仅对 AI 助手回吐 account_type=1（真人不下发），经
    // syncByUid 落库后徽章离线可判。
    if (widget.type == 'C2C') {
      ContactRepo().findByUid(widget.peerId).then((ct) {
        if (mounted && ct != null && ct.accountType != _peerAccountType) {
          setState(() => _peerAccountType = ct.accountType);
        }
      });
    }

    // 立即初始化控制器（必须在 build 方法第一次调用前完成）
    _initializeControllers();

    // 初始化 Riverpod Provider 的 logic 和 state
    // 这些会在 build 方法中通过 ref.read 初始化
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // 其他初始化操作
    });

    try {
      msgIds.clear();
      // 关键：在 first build 之前同步创建 chatService，让 Chat widget 通过
      // ref.read 拿到真正的 controller，而不是 fallback 的临时实例。
      // initChatService 仅赋值 notifier 内部字段，最终的 syncMessagesToState
      // 在消息为空时不改变 state，所以不会触发 Riverpod build-phase 异常。
      ref.read(chatProvider.notifier).initChatService(_chatType);
      // 会话加载、消息拉取、event listener、活动会话事件等带 context/UI 依赖的副作用
      // 仍延迟到首帧之后执行，避免 ScaffoldMessenger.of(context) 和 Provider
      // 写入在 widget tree build 期间被拒绝。
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        _initChat();
        _initData();
        _chatNotifier.initConnectivityListener();
        _notifyChatActive(true);
      });

      // 启动内存清理定时器
      _cleanupTimer = Timer.periodic(const Duration(seconds: 30), (timer) {
        performanceMonitor.cleanupInvisibleMessages();
      });
    } catch (e) {
      iPrint('[chat_page] getMemoryStats error: $e');
    }
  }

  // 延迟初始化控制器（需要 ref 访问）
  void _initializeControllers() {
    // 把本页持有的 controller 注入滚动管理器（幂等）；provider 若中途被
    // 回收重建，_buildChatWidget 会再次补挂，见其开头
    ref
        .read(messageScrollManagerProvider.notifier)
        .attachScrollController(_messageScrollController);

    // 在 build 方法中通过 ref.watch 获取 state
    final chatState = ref.read(chatProvider);
    composerHeightNotifier = ValueNotifier<double>(chatState.composerHeight);

    // 监听高度变化并同步到 Provider 状态
    composerHeightNotifier.addListener(() {
      if (mounted) {
        // 避免循环更新：只有当 notifier 的值与 state 中的值不同时才更新
        if (ref.read(chatProvider).composerHeight !=
            composerHeightNotifier.value) {
          ref
              .read(chatProvider.notifier)
              .updateComposerHeight(composerHeightNotifier.value);
        }
      }
    });

    // 注意：ref.listen 必须在 build 方法中调用，不能在 initState 中调用
    // 状态监听已移至 build 方法中的 ref.watch

    // 帧耗时采集（仅 IMBOY_PERF=1 时）：从进入会话开始采，退出时打印摘要。
    if (_perfSampling) {
      performanceMonitor.startFPSMonitor();
    }
  }

  // 检查消息是否可以编辑（使用工具类）
  bool canEditMessage(Message message) {
    return ChatPageUtils.canEditMessage(message, UserRepoLocal.to.currentUid);
  }

  /// 初始化聊天相关数据
  Future<void> _initChat() async {
    try {
      // 获取 ChatLogic 实例
      // logic 已移除 - 使用 Riverpod Provider

      ref.read(chatProvider.notifier).initChatService(_chatType);
      // 创建或获取会话
      await _setupConversation();
      await _reloadConversationSettings();
      // 先订阅消息事件，再启动首屏加载和后台历史回填。
      // 历史回填与离线队列可能并行完成；若监听晚于加载，消息虽已落 SQLite，
      // 但 DataWrapperEvent 会丢失，随后离线队列因同 ID 已存在而跳过，UI 永不刷新。
      _setupEventListeners();
      await ref
          .read(chatProvider.notifier)
          .cleanupExpiredBurnMessagesForConversation(conversation);
      if (!_locationIsCurrent) return;

      if (widget.msgId.isNotEmpty) {
        final request = ++_quoteRequest;
        bool current() => _locationIsCurrent && request == _quoteRequest;
        final result = await ref
            .read(chatProvider.notifier)
            .loadMessagesAround(conversation, widget.msgId, isCurrent: current);
        if (!current() || result == MessageLocationResult.cancelled) return;
        if (result != MessageLocationResult.located) {
          _showMessageLocationFailure(result);
          await ref
              .read(chatProvider.notifier)
              .loadMoreMessages(conversation, isInitial: true);
          return;
        }
        // 延迟滚动，确保 ListView 已构建且消息已渲染
        WidgetsBinding.instance.addPostFrameCallback((_) async {
          if (current()) {
            await _scrollAndReportFailure(
              widget.msgId,
              retry: true,
              isCurrent: current,
            );
          }
        });
      } else {
        await ref
            .read(chatProvider.notifier)
            .loadMoreMessages(conversation, isInitial: true);
      }
    } catch (e) {
      // 显示错误提示
      // State.context 在 dispose 后本身会抛异常；这里必须先检查 State.mounted，
      // 不能通过 context.mounted 读取已卸载 State 的 context。
      if (mounted) {
        AppLoading.showToast('${t.common.chatInitFailed}: $e');
      }
    }
  }

  // 初始化数据
  Future<void> _initData() async {
    // 检查 widget 是否仍然 mounted
    if (!mounted) return;

    _peerUser = User(
      id: widget.peerId,
      name: widget.peerTitle,
      imageSource: widget.peerAvatar,
    );
    // 监听网络状态
    _connectivitySubscription = Connectivity().onConnectivityChanged.listen((
      List<ConnectivityResult> r,
    ) {
      // 安全地更新 Provider 状态（仅在 widget 仍然 mounted 时）
      if (mounted) {
        if (r.contains(ConnectivityResult.none)) {
          // 更新 Riverpod Provider 中的 connected 状态
          ref.read(chatProvider.notifier).updateConnected(false);
        } else {
          ref.read(chatProvider.notifier).updateConnected(true);
        }
      }
    });
    // 初始化群组信息
    await _initGroupInfo();
    // 注意：_setupEventListeners 已在 _initChat 中调用，此处不再重复调用
    // 预加载E2EE设备密钥（优化加密性能）
    await _preloadE2EEDeviceKeys();
    // 预加载群成员名单，供 C1 @提及降级显示使用（fire-and-forget，不阻塞 UI）
    if (_chatType == MessageFlowType.c2g && mounted) {
      unawaited(
        ref
            .read(mentionNotifierProvider.notifier)
            .loadGroupMembers(widget.peerId),
      );
      // F5-A slice-4b: 预加载当前用户群角色，供 @所有人权限判定使用
      unawaited(_preloadCurrentUserGroupRole());
    }
  }

  /// F5-A slice-4b: 异步加载当前用户在本群的角色
  ///
  /// 失败静默回退 0 —— decision 内核 `canMentionAll(0) == false` 安全默认
  /// 拒绝 @所有人，保证不会因加载失败而错误放行。
  Future<void> _preloadCurrentUserGroupRole() async {
    try {
      final me = await GroupMemberRepo().findByUserId(
        widget.peerId,
        UserRepoLocal.to.currentUid,
      );
      if (!mounted || me == null) return;
      _currentUserGroupRole = me.role;
    } catch (e) {
      iPrint('[chat_page] GroupMemberRepo error: $e');
    }
  }

  /// 预加载E2EE设备密钥
  ///
  /// 在聊天页面初始化时预先获取对方设备的公钥，避免发送消息时等待
  Future<void> _preloadE2EEDeviceKeys() async {
    // 只在E2EE启用时预加载（本地开关或后端策略要求）
    if (!E2EESettings.isEnabled() &&
        !EncryptionModeService.current.requiresEncryption) {
      return;
    }

    try {
      if (_chatType == MessageFlowType.c2g) {
        // 群组：预加载群组成员设备密钥
        await E2EEService.getGroupDevicePublicKeys(widget.peerId);
      } else {
        // 单聊：预加载对方设备密钥
        await E2EEService.getUserDevicePublicKeys(widget.peerId);
      }
    } catch (e) {
      // 预加载失败不影响聊天，发送时会重试
    }
  }

  /// 设置会话
  Future<void> _setupConversation() async {
    bool showConversation =
        widget.options?['showConversation'] as bool? ?? true;

    final conversationResult = await ref
        .read(conversationProvider.notifier)
        .createConversation(
          type: _chatType,
          peerId: widget.peerId,
          avatar: widget.peerAvatar,
          title: widget.peerTitle,
          subtitle: "",
          lastTime: showConversation ? DateTimeHelper.millisecond() : 0,
        );

    conversation = conversationResult;
    _conversationInitialized = true;
    // 离线消息落库后会按活动会话广播解密后的 Message；必须在首屏/历史
    // 回填开始前注册，否则消息可能只存在于 SQLite 而不进入当前 ChatService。
    MessageRepo.setCurrentActiveConversationUk3(conversation.uk3);

    if (showConversation) {
      AppEventBus.fireData(conversation);
    }
    // 重置 nextAutoId
    ref.read(chatProvider.notifier).updateNextAutoId(0);
  }

  Future<void> _reloadConversationSettings() async {
    try {
      final c = await ConversationRepo().findByPeerId(_chatType, widget.peerId);
      if (c != null) {
        conversation = c;
      }
      final payload = conversation.payload;
      _burnEnabled = payload?['burn_enabled'] == true;
      final burnMs = parseBurnAfterMs(payload?['burn_after_ms']);
      if (burnMs != null) _burnAfterMs = burnMs;
      await _applySecureFlag();

      // 初始化附件处理器（在 _burnEnabled 和 _burnAfterMs 设置后）
      _attachmentHandler = ChatAttachmentHandler(
        ownerGeneration: UserRepoLocal.to.sessionGeneration,
        peerId: widget.peerId,
        conversationUk3: _conversationUk3,
        type: _chatType,
        burnEnabled: _burnEnabled,
        burnAfterMs: _burnAfterMs,
        onMessageCreated: _addMessage,
        onMessagePersisted: _presentPersistedAttachment,
        isMutedCheck: () => _isMuted,
      );

      if (!context.mounted) return;
      await _attachmentHandler.recoverPendingMessages(context: context);

      // 初始化消息操作处理器
      _messageActionHandler = MessageActionHandler(
        type: _chatType,
        peerId: widget.peerId,
        conversation: conversation,
        ref: ref,
        chatInputKey: _chatInputKey,
        onEditingMessageIdChanged: (id) {
          _editingMessageId = id;
          _editingGeneration++;
        },
        isMutedCheck: () => _isMuted,
      );
    } catch (e) {
      iPrint('[chat_page] block error: $e');
    }
  }

  /// 防截屏（FLAG_SECURE）只有 Android 侧有原生实现（MainActivity.kt），
  /// 其它平台直接跳过：否则 MissingPluginException 会从未 await 的 Future
  /// 逃逸成 PlatformDispatcher 未捕获异常（try/catch 拦不住）。
  Future<void> _applySecureFlag({bool? enabled}) async {
    if (defaultTargetPlatform != TargetPlatform.android) return;
    try {
      await _secureChannel.invokeMethod(
        (enabled ?? _burnEnabled) ? 'enable' : 'disable',
      );
    } on PlatformException catch (e) {
      iPrint('[chat_page] secure flag error: $e');
    } on MissingPluginException catch (e) {
      iPrint('[chat_page] secure flag unsupported: $e');
    }
  }

  // 检查消息是否为阅后即焚（使用工具类）
  bool _isBurnMessage(Message message) {
    return ChatPageUtils.isBurnMessage(message);
  }

  // 为消息添加阅后即焚元数据（使用工具类）
  Map<String, dynamic> _withBurnMetadata(Map<String, dynamic> base) {
    return ChatPageUtils.withBurnMetadata(
      base: base,
      burnEnabled: _burnEnabled,
      burnAfterMs: _burnAfterMs,
    );
  }

  // 初始化群组信息
  Future<void> _initGroupInfo() async {
    if (_chatType == MessageFlowType.c2g) {
      final memberCount = (widget.options?['memberCount'] ?? 0) as int;
      ref.read(chatProvider.notifier).updateMemberCount(memberCount);
      newGroupName = await ref
          .read(chatProvider.notifier)
          .groupTitle(widget.peerId, widget.peerTitle, memberCount);
    }
  }

  // 事件订阅管理器
  ChatEventSubscriptionManager? _eventSubscriptionManager;

  // AppErrorEvent 监听器订阅（需要单独处理以显示 SnackBar）
  StreamSubscription<AppErrorEvent>? _ssAppErrorLocal;
  StreamSubscription<E2EEKeyMismatchEvent>? _ssE2EEKeyMismatch;
  StreamSubscription<E2EEPeerKeyChangedEvent>? _ssE2EEPeerKeyChanged;
  StreamSubscription<ComplianceKeyChangedEvent>? _ssComplianceKeyChanged;
  // 禁言事件监听
  StreamSubscription<UserMutedEvent>? _ssUserMuted;
  StreamSubscription<UserUnmutedEvent>? _ssUserUnmuted;
  // F5-A slice-4b-2: 群角色变更事件订阅（管理员变更当前用户角色时刷新 @所有人 权限）
  StreamSubscription<GroupMemberRoleEvent>? _ssGroupMemberRole;
  // slice-9c: 群成员禁言/解禁事件订阅（当前用户在群内被禁言/解禁时锁定/恢复输入框）
  StreamSubscription<GroupMemberMuteEvent>? _ssGroupMemberMute;
  StreamSubscription<GroupMemberUnmuteEvent>? _ssGroupMemberUnmute;
  Timer? _muteExpiryTimer;
  bool _isMuted = false;
  String? _muteMessage;

  // B1: E2EE 密钥不匹配弹窗去重守卫——dialog 展示期间丢弃后续事件，
  // 弹窗关闭后由 whenComplete 复位（之后的新事件可再次弹出）。
  bool _e2eeMismatchDialogShowing = false;

  void _setupEventListeners() {
    try {
      // 初始化事件订阅管理器
      _eventSubscriptionManager = ChatEventSubscriptionManager(
        widgetRef: ref,
        peerId: widget.peerId,
        peerTitle: widget.peerTitle,
        chatType: _chatType,
        conversationUk3: _conversationUk3,
        msgIds: msgIds,
        editingMessageIdSetter: (id) {
          _editingMessageId = id;
          _editingGeneration++;
        },
        chatInputKey: _chatInputKey,
        isBurnMessageChecker: _isBurnMessage,
        conversationGetter: () => conversation,
        newGroupNameSetter: (name) {
          newGroupName = name;
          if (mounted) setState(() {});
        },
      );

      // 设置事件监听器（传入 mounted 状态检查函数）
      _eventSubscriptionManager!.setupEventListeners(
        onMountedStateChanged: () => mounted ? null : null,
      );

      // 单独处理 AppErrorEvent 的 SnackBar 显示（需要 context）
      _ssAppErrorLocal = AppEventBus.on<AppErrorEvent>().listen((error) {
        if (!mounted) return;
        if (isRelevantChatError(
          errorType: error.errorType,
          message: error.message,
        )) {
          AppLoading.showToast(error.message);
        }
      }, onError: (Object error) {});

      // 监听E2EE密钥不匹配事件，引导用户重新登录
      _ssE2EEKeyMismatch = AppEventBus.on<E2EEKeyMismatchEvent>().listen((
        event,
      ) {
        if (!mounted) return;
        _showE2EEKeyMismatchDialog();
      }, onError: (Object error) {});

      // TOFU 安全告警：对端 E2EE 密钥变更（重装/换设备）。仅当前 C2C 会话且
      // uid 匹配时提示，让用户警觉中间人风险（群聊 peerId 为群 id，天然不匹配）。
      _ssE2EEPeerKeyChanged = AppEventBus.on<E2EEPeerKeyChangedEvent>().listen((
        event,
      ) {
        if (!mounted) return;
        if (!shouldWarnPeerKeyChanged(
          isGroupChat: _chatType == MessageFlowType.c2g,
          eventUid: event.uid,
          currentPeerId: widget.peerId.toString(),
        )) {
          return;
        }
        AppLoading.showToast(t.common.e2eePeerKeyChanged);
      }, onError: (Object error) {});

      // 合规审计密钥与本地 TOFU 固定不一致（审计 P1-1）：fail-closed 拒发已由
      // PolicyGate 完成，这里弹确认框让用户决定是管理员轮换还是疑似偷换。
      _ssComplianceKeyChanged = AppEventBus.on<ComplianceKeyChangedEvent>()
          .listen((event) {
            if (!mounted) return;
            _showComplianceKeyChangedDialog(event);
          }, onError: (Object error) {});

      // 监听禁言事件
      _ssUserMuted = AppEventBus.on<UserMutedEvent>().listen((event) {
        if (!mounted) return;
        if (!muteEventMatchesConversation(
          eventConversationId: event.conversationId,
          currentConversationId: _conversationUk3,
        )) {
          return;
        }
        _applyMuteState(event);
      }, onError: (Object error) {});

      _ssUserUnmuted = AppEventBus.on<UserUnmutedEvent>().listen((event) {
        if (!mounted) return;
        if (!muteEventMatchesConversation(
          eventConversationId: event.conversationId,
          currentConversationId: _conversationUk3,
        )) {
          return;
        }
        _clearMuteState();
      }, onError: (Object error) {});

      // F5-A slice-4b-2: 订阅群成员角色变更，实时刷新 @所有人 权限
      // 只响应"本群 + 当前用户"的变更，其他群成员改角色与本页无关
      if (_chatType == MessageFlowType.c2g) {
        _ssGroupMemberRole = AppEventBus.on<GroupMemberRoleEvent>().listen((
          event,
        ) {
          if (!mounted) return;
          if (event.gid.toString() != widget.peerId) return;
          if (event.userId.toString() != UserRepoLocal.to.currentUid) return;
          _currentUserGroupRole = event.role;
        }, onError: (Object error) {});

        // slice-9c: 当前用户在群内被禁言/解禁时实时锁定/恢复输入框
        final currentUid = UserRepoLocal.to.currentUid;
        _ssGroupMemberMute = AppEventBus.on<GroupMemberMuteEvent>().listen((
          event,
        ) {
          if (!mounted) return;
          if (event.gid.toString() != widget.peerId) return;
          if (event.userId != currentUid) return;
          _applyGroupMemberMuteState(event);
        }, onError: (Object error) {});

        _ssGroupMemberUnmute = AppEventBus.on<GroupMemberUnmuteEvent>().listen((
          event,
        ) {
          if (!mounted) return;
          if (event.gid.toString() != widget.peerId) return;
          if (event.userId != currentUid) return;
          _clearMuteState();
        }, onError: (Object error) {});
      }
    } catch (e) {
      iPrint('[chat_page] _clearMuteState error: $e');
    }
  }

  /// 群成员被禁言时（通过 GroupMemberMuteEvent）更新输入框禁用状态。
  ///
  /// 仅在当前用户是被禁言方时调用（call-site 已过滤）。
  void _applyGroupMemberMuteState(GroupMemberMuteEvent event) {
    _muteExpiryTimer?.cancel();
    setState(() {
      _isMuted = true;
      // remainingSeconds 由后端计算；转分钟（向上取整）
      final minutes = (event.remainingSeconds / 60).ceil();
      if (minutes > 0) {
        _muteMessage = t.chat.youAreMutedWithTime(minutes: '$minutes');
        final remaining =
            event.muteUntilMs - DateTime.now().millisecondsSinceEpoch;
        if (remaining > 0) {
          _muteExpiryTimer = Timer(Duration(milliseconds: remaining), () {
            if (mounted) _clearMuteState();
          });
        }
      } else {
        _muteMessage = t.chat.youAreMuted;
      }
    });
  }

  /// 应用禁言状态
  void _applyMuteState(UserMutedEvent event) {
    _muteExpiryTimer?.cancel();

    if (!event.isMuted) {
      _clearMuteState();
      return;
    }

    setState(() {
      _isMuted = true;
      final minutes = event.remainingMinutes;
      if (minutes > 0) {
        _muteMessage = t.chat.youAreMutedWithTime(minutes: '$minutes');
        // 设置定时器在禁言到期时自动解除
        final remaining =
            event.muteUntilMs - DateTime.now().millisecondsSinceEpoch;
        _muteExpiryTimer = Timer(Duration(milliseconds: remaining), () {
          if (mounted) _clearMuteState();
        });
      } else {
        _muteMessage = t.chat.youAreMuted;
      }
    });
  }

  /// 清除禁言状态
  void _clearMuteState() {
    _muteExpiryTimer?.cancel();
    _muteExpiryTimer = null;
    if (_isMuted && mounted) {
      setState(() {
        _isMuted = false;
        _muteMessage = null;
      });
    }
  }

  @override
  void dispose() {
    // 注意：不在 dispose 中调用 _notifyChatActive(false)
    // 原因：此时 ref 已不安全，且 widget 销毁后会自然失效
    // 下一个活跃的聊天页面会调用 _notifyChatActive(true) 设置自己

    // 取消事件订阅管理器的所有订阅
    _eventSubscriptionManager?.dispose();

    // 仅清理自己注册的活动会话，避免未来快速切换页面时误清掉新页面的 UK3。
    if (_conversationInitialized &&
        MessageRepo.currentActiveConversationUk3 == conversation.uk3) {
      MessageRepo.setCurrentActiveConversationUk3(null);
    }

    // 取消 AppErrorEvent 本地监听器
    _ssAppErrorLocal?.cancel();

    // 取消 E2EE密钥不匹配事件监听器
    _ssE2EEKeyMismatch?.cancel();
    _ssE2EEPeerKeyChanged?.cancel();
    _ssComplianceKeyChanged?.cancel();

    // 取消禁言事件监听
    _ssUserMuted?.cancel();
    _ssUserUnmuted?.cancel();
    _ssGroupMemberRole?.cancel();
    _ssGroupMemberMute?.cancel();
    _ssGroupMemberUnmute?.cancel();
    _muteExpiryTimer?.cancel();

    // 取消网络状态监听
    _connectivitySubscription?.cancel();

    // 注意：不要在页面 dispose 时清空消息列表
    // ChatNotifier 是全局单例 Provider，退出页面不应销毁
    // 这样重新进入会话时，消息列表仍然存在

    // 清理 composerHeightNotifier
    composerHeightNotifier.dispose();

    // 销毁本页持有的消息列表滚动 controller（此刻子树已 unmount，
    // ScrollPosition 已 detach，是安全的销毁时机）
    _messageScrollController.dispose();

    // 清理消息ID集合
    msgIds.clear();

    // 停止内存清理定时器
    _cleanupTimer?.cancel();
    // 取消所有"可视阈值已读"的定时
    for (final t in _readDelayTimers.values) {
      t.cancel();
    }
    _readDelayTimers.clear();
    _readCommitted.clear();

    // 打印本次会话的帧耗时摘要并停止采集（未开 IMBOY_PERF 时什么都不做）
    if (_perfSampling && performanceMonitor.isSampling) {
      performanceMonitor.printPerformanceSummary();
      performanceMonitor.stopFPSMonitor();
    }

    // 清理性能监控内存
    performanceMonitor.cleanupInvisibleMessages();

    // Riverpod Provider 会自动处理资源释放
    unawaited(_applySecureFlag(enabled: false));

    super.dispose();
  }

  /// 发送活动会话事件（用于未读数管理）
  void _notifyChatActive(bool isActive) {
    // 检查 widget 是否仍然 mounted（在 dispose 中调用时可能已 unmounted）
    if (!mounted) {
      return;
    }

    try {
      final conversationUk3 = _conversationUk3;
      if (conversationUk3.isEmpty) {
        return;
      }

      // 使用 Riverpod Provider 管理活跃会话状态
      if (isActive) {
        ref
            .read(activeConversationProvider.notifier)
            .setActiveConversation(conversationUk3);

        // 移除进入聊天页面瞬间全量清空未读数的逻辑
        // 改为依赖 VisibilityDetector 的渐进式水位推进。
        // 未读数应当在用户切实“滚动并看到”新消息时，被 _readDelayTimers 逐步消化。
        // _clearUnreadOnEnter();
      } else {
        ref.read(activeConversationProvider.notifier).clearActiveConversation();
      }
    } catch (e) {
      iPrint('[chat_page] read error: $e');
    }
  }

  // 移除了 _clearUnreadOnEnter()，依靠消息本身的可见性检查来渐进式消除未读数

  // 滚动到目标消息
  Future<void> _onQuoteTap(String quotedMessageId) async {
    if (quotedMessageId.isEmpty || !_locationIsCurrent) return;
    final request = ++_quoteRequest;
    bool current() => _locationIsCurrent && request == _quoteRequest;
    final result = await ref
        .read(chatProvider.notifier)
        .loadMessagesAround(conversation, quotedMessageId, isCurrent: current);
    if (!current()) return;
    if (result != MessageLocationResult.located) {
      _showMessageLocationFailure(result);
      return;
    }
    await _scrollAndReportFailure(
      quotedMessageId,
      retry: false,
      isCurrent: current,
    );
  }

  Future<void> _scrollAndReportFailure(
    String msgId, {
    required bool retry,
    required bool Function() isCurrent,
  }) async {
    final located = await _scrollToMessageId(
      msgId,
      retry: retry,
      isCurrent: isCurrent,
    );
    if (!located && isCurrent()) {
      AppLoading.showToast(t.common.quoteMessageNotAvailable);
    }
  }

  void _showMessageLocationFailure(MessageLocationResult result) {
    if (!_locationIsCurrent || result == MessageLocationResult.cancelled) {
      return;
    }
    if (result == MessageLocationResult.missingKey) {
      showE2EERecoveryGuide(context, scene: E2EERecoveryScene.decryptFailed);
      return;
    }
    AppLoading.showToast(switch (result) {
      MessageLocationResult.unavailable => t.common.quoteMessageUnavailable,
      MessageLocationResult.authorizationUnavailable =>
        t.common.quoteMessageAuthorizationUnavailable,
      MessageLocationResult.expired => t.common.quoteMessageExpired,
      MessageLocationResult.forbidden => t.common.quoteMessageForbidden,
      MessageLocationResult.undecryptable => t.common.quoteMessageUndecryptable,
      MessageLocationResult.failed => t.common.quoteMessageLoadFailed,
      _ => t.common.quoteMessageNotAvailable,
    });
  }

  /// 滚动并高亮指定消息。[retry] 为 true 时做渐进式重试（深链进页场景下
  /// 列表可能尚未完成首帧布局）；用户主动点击时列表已就绪，一次即可。
  /// 返回目标消息是否实际出现在列表视口内。
  Future<bool> _scrollToMessageId(
    String msgId, {
    required bool retry,
    bool Function()? isCurrent,
  }) async {
    bool current() => _locationIsCurrent && (isCurrent?.call() ?? true);
    if (msgId.isEmpty || !current()) return false;

    try {
      // 确保消息列表已加载
      final messages =
          ref.read(chatProvider.notifier).chatService?.messages ?? [];
      if (messages.isEmpty) {
        return false;
      }

      // 查找目标消息在列表中的索引
      final targetIndex = messages.indexWhere((m) => m.id == msgId);
      if (targetIndex == -1) {
        return false;
      }
      if (_locationTargetId != msgId) {
        setState(() => _locationTargetId = msgId);
        await WidgetsBinding.instance.endOfFrame;
        if (!current()) return false;
      }
      final attempts = retry ? 15 : 5;

      // 增加重试次数和间隔，确保在复杂布局或低端机上也能成功定位
      for (var attempt = 0; attempt < attempts; attempt++) {
        // 检查 widget 是否仍然 mounted
        if (!current()) {
          return false;
        }

        // 渐进式等待
        await Future<dynamic>.delayed(
          Duration(milliseconds: attempt < 3 ? 100 : 300),
        );

        if (!current()) return false;

        // 尝试触发滚动
        if (_useOptimizedMessageList) {
          await _fallbackScrollToMessage(msgId);
        } else {
          await ref
              .read(chatProvider.notifier)
              .chatService
              ?.scrollToMessage(
                msgId,
                // W12：回归组件默认时长（250ms linearToEaseOut），减少动效
                // 负担；保留偏移避开 AppBar。
                offset: 120.0,
              );
        }
        if (!current()) return false;

        if (isLocationTargetVisible(_targetMessageKey)) {
          ref
              .read(messageScrollManagerProvider.notifier)
              .highlightMessage(msgId);
          return true;
        }
      }
      return false;
    } catch (e) {
      if (!current()) return false;
      await _fallbackScrollToMessage(msgId);
      if (current() && isLocationTargetVisible(_targetMessageKey)) {
        ref.read(messageScrollManagerProvider.notifier).highlightMessage(msgId);
        return true;
      }
      return false;
    }
  }

  // 降级滚动方法
  Future<void> _fallbackScrollToMessage(String msgId) async {
    try {
      // 检查 widget 是否仍然 mounted
      if (!mounted) return;

      final messages =
          ref.read(chatProvider.notifier).chatService?.messages ?? [];
      final targetIndex = messages.indexWhere((m) => m.id == msgId);

      if (targetIndex == -1) return;

      // 估算滚动位置 (reverse: true, index 0 is bottom)
      // 假设平均消息高度为100像素（带头像和间距的消息通常更高）
      double estimatedOffset = targetIndex * 100.0;

      final scrollController = _messageScrollController;
      if (scrollController.hasClients) {
        final maxScroll = scrollController.position.maxScrollExtent;
        final targetPosition = estimatedOffset.clamp(0.0, maxScroll);

        await scrollController.animateTo(
          targetPosition,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeOutCubic,
        );
      }
    } catch (e) {
      iPrint('[chat_page] Duration error: $e');
    }
  }

  // 标记消息为已读
  // 添加消息
  Future<bool> _presentPersistedAttachment(Message message) async {
    if (!_locationIsCurrent ||
        message.authorId != currentUserId ||
        message.metadata?['conversation_uk3'] != _conversationUk3) {
      return false;
    }
    final service = ref.read(chatProvider.notifier).chatService;
    if (service == null) return false;
    final index = service.messages.indexWhere((item) => item.id == message.id);
    if (index < 0) {
      await service.insertMessage(
        message,
        index: service.messages.length,
        animated: true,
      );
    } else {
      final old = service.messages[index];
      const ranks = {
        MessageStatus.sending: 0,
        MessageStatus.sent: 1,
        MessageStatus.delivered: 2,
        MessageStatus.seen: 3,
      };
      final preserveAck =
          (ranks[old.status] ?? -1) > (ranks[message.status] ?? -1);
      await service.updateMessage(
        old,
        preserveAck ? message.copyWith(status: old.status) : message,
      );
    }
    if (!_locationIsCurrent) return false;
    unawaited(_scrollToBottomAfterSend());
    return true;
  }

  Future<bool> _addMessage(Message message) async {
    try {
      final sent = await ref
          .read(chatProvider.notifier)
          .addMessage(
            UserRepoLocal.to.currentUid,
            widget.peerId,
            widget.peerAvatar,
            widget.peerTitle,
            _chatType,
            message,
          );
      await ref
          .read(chatProvider.notifier)
          .chatService
          ?.insertMessage(
            message,
            index:
                ref.read(chatProvider.notifier).chatService?.messages.length ??
                0,
            animated: true, // 新消息使用动画
          );
      if (sent) {
        // 发送后显式回底：列表插件在「用户已滚动」分支只做 fling 动量滚动，
        // 长列表下到不了底（J18.e 真机复现：新消息的引用条滞留视口外）。
        // 立即回底一次；因插件 fling 与本动画会相互争抢（其衰减约 1s），
        // 再在 fling 衰减后补一次回底，确保最终停在底部。
        unawaited(_scrollToBottomAfterSend());
      }
      return sent;
    } catch (e) {
      return false;
    }
  }

  /// 发送成功后确定性回底（含插件 fling 衰减后的二次回底）。
  Future<void> _scrollToBottomAfterSend() async {
    try {
      await ref.read(chatProvider.notifier).chatService?.scrollToBottom();
      await Future<void>.delayed(const Duration(milliseconds: 900));
      if (!mounted) return;
      await ref.read(chatProvider.notifier).chatService?.scrollToBottom();
    } catch (e) {
      // 滚动失败静默忽略（不影响发送结果）
    }
  }

  /// 消息重试回调
  /// Message retry callback.
  Future<void> _onMessageRetry(String messageId) async {
    try {
      // 显示加载状态
      AppLoading.show(status: t.common.retryingSend);

      final success = await ref
          .read(chatProvider.notifier)
          .retryMessage(messageId, _chatType);

      AppLoading.dismiss();

      if (success) {
        AppLoading.showSuccess(t.common.retrySuccess);
      } else {
        AppLoading.showError(t.common.retryFailedPleaseCheckNetwork);
      }
    } catch (e) {
      AppLoading.dismiss();
      AppLoading.showError('${t.common.retryAbnormal}: $e');
    }
  }

  // ===== 附件处理回调方法 =====

  /// 处理语音录制完成
  void _handleVoiceSelection(dynamic obj) {
    handleVoiceSelection(obj);
  }

  /// 处理图片选择（从相册）
  void _handleImageSelection() {
    if (!kIsWeb &&
        (defaultTargetPlatform == TargetPlatform.android ||
            defaultTargetPlatform == TargetPlatform.macOS)) {
      // Android：photo_manager 在部分定制 ROM（如华为 Android 9）上 platform
      // channel 全面挂起，导致 wechat_assets_picker 无法弹出。改用 file_picker
      // 走系统原生 Intent（ACTION_GET_CONTENT）绕过。
      // macOS：App Sandbox 下 wechat_assets_picker 依赖照片库 TCC 授权
      // （易被拒，photo_manager 桌面端兼容长尾），同样绕行系统文件选择器
      // （配合 Runner entitlements 的 user-selected read-only）。
      debugPrint('[chat_page] calling handleImageFileSelection');
      _attachmentHandler.handleImageFileSelection(context);
    } else {
      // iOS / macOS / Web：使用 wechat_assets_picker
      _attachmentHandler.handleImageSelection(
        context,
        () => AssetPicker.pickAssets(
          context,
          pickerConfig: const AssetPickerConfig(
            maxAssets: 9,
            requestType: RequestType.image,
          ),
        ),
      );
    }
  }

  /// 处理文件选择
  void _handleFileSelection() {
    handleFileSelection();
  }

  /// 处理相机选择
  void _handlePickerSelection(BuildContext ctx) {
    handlePickerSelection(ctx);
  }

  /// 处理位置选择（由ExtraItems内部处理，这里提供空实现）
  void _handleLocationSelection(
    String id,
    Uint8List? imageBytes,
    String address,
    String title,
    String latitude,
    String longitude,
  ) {
    handleLocationSelection(
      id,
      imageBytes,
      address,
      title,
      latitude,
      longitude,
    );
  }

  /// 处理名片选择
  Future<void> _handleVisitCardSelection() async {
    // 构建当前用户信息（用于名片显示）
    final peer = {
      'uid': _attachmentHandler.peerId,
      'nickname': widget.peerTitle,
      'avatar': widget.peerAvatar,
    };

    // 打开选择好友页面
    final pageContext = context;
    final result = await pageContext.push<ContactModel>(
      '/contact/select_friend',
      extra: {'peer': peer, 'peerIsReceiver': true},
    );

    // 如果用户选择了好友，发送名片消息
    if (result != null && mounted && pageContext.mounted) {
      await _attachmentHandler.sendVisitCardMessage(
        pageContext,
        result.peerId.toString(),
        result.title,
        result.avatar,
      );
    }
  }

  /// 处理收藏选择
  Future<void> _handleCollectSelection() async {
    // 构建当前聊天对象信息（用于收藏页面显示）
    final peer = {
      'id': _attachmentHandler.peerId,
      'title': widget.peerTitle,
      'avatar': widget.peerAvatar,
      'sign': widget.peerSign,
    };

    // 打开收藏页面（选择模式）——统一走 go_router，勿用裸 Navigator.push
    // （裸 push 在被污染的 Navigator 上会触发 !_debugLocked 断言）
    final pageContext = context;
    final result = await pageContext.push<UserCollectModel>(
      '/favorites',
      extra: {'isSelect': true, 'peer': peer},
    );

    // 如果用户选择了收藏消息，发送它
    if (result != null && mounted && pageContext.mounted) {
      try {
        await _attachmentHandler.sendCollectMessage(pageContext, result);
      } catch (e) {
        iPrint('[chat_page] 发送收藏消息失败: $e');
        if (mounted) {
          AppLoading.showError(t.common.operationFailedAgainLater);
        }
      }
    }
  }

  // 消息双击事件
  void _onMessageDoubleTap(
    BuildContext context,
    Message message, {
    required int index,
  }) {
    // 触发震动反馈
    HapticFeedback.lightImpact();

    if (message is TextMessage) {
      showTextMessage(message.text);
    } else if (message is FileMessage) {
      confirmOpenFile(context, message.source, fileName: message.name);
    } else if (message is ImageMessage) {
      // 打开图片查看器（使用 Riverpod）
      ref
          .read(imageGalleryProvider.notifier)
          .onImagePressed(message.id, message.source);
      iPrint('onImagePressed tapped: ${message.id} ${message.source}');
      setState(() {
        _showAppBar = false;
      });
    } else if (message is CustomMessage) {
      final String msgType = parseModelString(
        message.metadata?['effective_msg_type'] ??
            message.metadata?['msg_type'],
      );
      if (msgType == MessageType.talkRecordCard) {
        final id = parseModelString(message.metadata?['record_id']);
        if (RegExp(r'^[0-9]+$').hasMatch(id)) context.push('/talk-records/$id');
        return;
      } else if (msgType == MessageType.channelCard) {
        final channelId = parseModelString(message.metadata?['channel_id']);
        if (channelId.isNotEmpty) {
          context.push('/channel/$channelId');
          return;
        }
      } else if (msgType == MessageType.visitCard) {
        final uid = parseModelString(message.metadata?['uid']);
        if (uid.isNotEmpty) {
          context.push('/people_info/$uid?scene=visitCard');
          return;
        }
      }
      String txt = parseModelString(message.metadata?['quote_text']);
      if (txt.isNotEmpty) showTextMessage(txt);
    }
  }

  // 新增：消息点击事件
  void _onMessageTap(
    BuildContext context,
    Message message, {
    required int index,
    required TapUpDetails details,
  }) {
    // 多选模式：点消息 = 切换勾选，不再触发文件打开/卡片跳转/恢复引导。
    // flag 关闭时 selection 恒为 inactive，本分支永不命中（零行为变化）。
    if (_conversationUk3.isNotEmpty &&
        ref.read(messageSelectionProvider(_conversationUk3)).active) {
      toggleMessageSelectionWithFeedback(ref, _conversationUk3, message);
      return;
    }

    // 取消引用状态
    if (quoteMessage?.id == message.id) {
      updateQuoteMessage(null);
    }

    // E2EE 解密失败的「[加密消息]」气泡：点击引导用户前往密钥恢复中心，
    // 接通设备转移 / 社交恢复 / 本地备份导入，避免撞墙后无引导的死胡同。
    if (message.metadata?['_e2ee_failed'] == true) {
      // crypto_store_unavailable 是可重试瞬态故障（加密存储暂不可访问，
      // 重启可恢复），气泡文案指引的也是重启重试；按「换设备/导入备份」
      // 引导走恢复流程对该故障无效。轻提示对齐占位文案，其余照旧引导。
      if (message.metadata?['_e2ee_reason'] == 'crypto_store_unavailable') {
        AppLoading.showToast(t.chat.e2eeDecryptStoreUnavailable);
        return;
      }
      // 「注定解不开」类：消息构造时就不含本设备的信封（典型为换设备后
      // 同步回的历史），恢复密钥无济于事——引导去恢复只会制造一条
      // 走不通的出路。给边界说明即可。
      if (E2EEService.isUnrecoverableDecryptFailure(
        message.metadata?['_e2ee_reason'],
      )) {
        AppLoading.showToast(t.chat.e2eeMsgBeforeDeviceTapHint);
        return;
      }
      showE2EERecoveryGuide(context, scene: E2EERecoveryScene.decryptFailed);
      return;
    }

    // BUG#141：单击文件消息直接打开文件。
    // 双击路径（_onMessageDoubleTap）已有 confirmOpenFile，但用户直觉是单击
    // 打开（对齐图片消息单击预览）；FlyerChatFileMessage 本身是纯展示组件
    // 无点击处理，此前单击只有外层 Message tapped 日志、无任何动作。
    if (message is FileMessage) {
      confirmOpenFile(context, message.source, fileName: message.name);
      return;
    }

    if (message is CustomMessage) {
      final String msgType = parseModelString(
        message.metadata?['effective_msg_type'] ??
            message.metadata?['msg_type'],
      );
      if (msgType == MessageType.groupSchedule) {
        final groupId = parseModelString(message.metadata?['group_id']);
        final scheduleId = parseModelString(
          message.metadata?['schedule_id'] ?? message.metadata?['id'],
        );
        if (groupId.isNotEmpty && scheduleId.isNotEmpty) {
          context.push(
            '/group/$groupId/schedule/${Uri.encodeComponent(scheduleId)}',
          );
          return;
        }
      } else if (msgType == MessageType.talkRecordCard) {
        final id = parseModelString(message.metadata?['record_id']);
        if (RegExp(r'^[0-9]+$').hasMatch(id)) context.push('/talk-records/$id');
        return;
      } else if (msgType == MessageType.channelCard) {
        final channelId = parseModelString(message.metadata?['channel_id']);
        if (channelId.isNotEmpty) {
          context.push('/channel/$channelId');
          return;
        }
      } else if (msgType == MessageType.visitCard) {
        final uid = parseModelString(message.metadata?['uid']);
        if (uid.isNotEmpty) {
          context.push('/people_info/$uid?scene=visitCard');
          return;
        }
      }
    }

    // 可以在这里添加其他点击逻辑
    iPrint('Message tapped: ${message.id}, type: ${message.runtimeType}');
  }

  // 新增：消息辅助点击事件（右键或长按）
  void _onMessageSecondaryTap(
    BuildContext context,
    Message message, {
    required int index,
    TapUpDetails? details,
  }) {
    // 触发震动反馈
    HapticFeedback.mediumImpact();

    // 显示快捷菜单或执行特定操作
    final isSentByMe = message.authorId == UserRepoLocal.to.currentUid;

    // 如果是自己的消息且是发送失败状态，提供重试选项
    if (isSentByMe &&
        canOfferMessageRetry(message, UserRepoLocal.to.currentUid)) {
      _showRetryMenu(context, message);
    } else {
      // 显示简化的操作菜单
      _showQuickActionMenu(context, message);
    }
  }

  // 显示重试菜单（使用 MessageQuickActionMenu 组件）
  void _showRetryMenu(BuildContext context, Message message) {
    MessageQuickActionMenu.showRetryMenu(
      context: context,
      message: message,
      onRetry: () => _onMessageRetry(message.id),
      onDelete: () => deleteMessageForMe(context, message, pop: false),
    );
  }

  // 显示快捷操作菜单（使用 MessageQuickActionMenu 组件）
  void _showQuickActionMenu(BuildContext context, Message message) {
    MessageQuickActionMenu.showQuickActionMenu(
      context: context,
      message: message,
      onReply: () => updateQuoteMessage(message),
      onSaveFile: (name, uri) =>
          ref.read(chatProvider.notifier).saveFile(name, uri),
      onCopy: () {
        if (message is TextMessage) {
          _messageActionHandler.copyMessageText(message);
        }
      },
      onForward: () => _messageActionHandler.forwardMessage(context, message),
      onCollect: () => _messageActionHandler.collectMessage(message),
      onRevoke: () => _messageActionHandler.revokeMessage(message),
      onDelete: () => _messageActionHandler.deleteMessageForMe(
        context,
        message,
        pop: false,
      ),
    );
  }

  // 处理输入状态变化
  void _handleInputChanged(String text) {
    // 仅单聊支持输入状态
    if (_chatType != 'C2C') return;

    // slice-C-2: 决策内核已抽到 typing_indicator_rules.dart 并有 12 个单测钉死,
    // 这里只保留 Timer/WebSocket 的 IO 组装。
    final decision = decideTypingIndicator(
      text: text,
      lastSentAt: _lastTypingSendTime,
      now: DateTime.now(),
    );

    switch (decision) {
      case TypingStopImmediately():
        _sendTypingStatus(TypingStatus.stop);
        return;
      case TypingStartAndResetIdle(:final newLastSentAt):
        _sendTypingStatus(TypingStatus.start);
        _lastTypingSendTime = newLastSentAt;
      case TypingResetIdleOnly():
        // 节流窗口内,不重发 start,但仍需刷新 idle 定时器
        break;
    }

    // 5 秒无输入则自动 stop
    _typingTimer?.cancel();
    _typingTimer = Timer(const Duration(seconds: 5), () {
      _sendTypingStatus(TypingStatus.stop);
    });
  }

  // 发送输入状态
  void _sendTypingStatus(TypingStatus status) {
    MessagingFacade.instance.sendInputStatus(
      conversationUk3: _conversationUk3,
      toId: widget.peerId,
      chatType: _chatType,
      status: status,
    );
  }

  // 发送文本消息
  Future<bool> _handleSendPressed(String text) async =>
      (await _submitText(text, allowPendingHandoff: false)).accepted;

  Future<ComposerSendReceipt> _submitText(
    String text, {
    required bool allowPendingHandoff,
    Future<bool>? draftSaved,
  }) async {
    iPrint('handleSendPressed 开始: editing=$_editingMessageId');

    // slice-C-3a: 决策内核已抽到 send_mode_rules.dart 并有 14 个单测钉死优先级
    // (muted > debounce > edit > quote > new)。这里只保留 i18n toast / IO 副作用。
    final decision = decideSendMode(
      isMuted: _isMuted,
      now: DateTime.now(),
      lastSendTime: _lastSendTime,
      debounce: _sendDebounceDuration,
      editingMessageId: _editingMessageId,
      hasQuoteMessage: quoteMessage != null,
    );

    switch (decision) {
      case SendDenyMuted():
        AppLoading.showInfo(t.common.mutedCannotSend);
        return const ComposerSendReceipt(false);
      case SendDenyDebounced():
        iPrint('消息发送防抖触发：距离上次发送不足 ${_sendDebounceDuration.inMilliseconds}ms');
        return const ComposerSendReceipt(false);
      case SendAsEdit(:final messageId):
        iPrint('执行编辑消息: messageId=$messageId');
        final editingGeneration = _editingGeneration;
        final submittedText = _chatInputKey.currentState?.textController.text;
        final result = await MessagingFacade.instance.sendEditMessage(
          messageId,
          _chatType,
          text,
        );
        iPrint('编辑消息结果: $result');
        if (!mounted ||
            editingGeneration != _editingGeneration ||
            submittedText == null ||
            _chatInputKey.currentState?.textController.text != submittedText) {
          return const ComposerSendReceipt(false);
        }
        if (result) _editingMessageId = null;
        return ComposerSendReceipt(result);
      case SendAsNewText():
        iPrint(t.chat.sendNewMessage);
        final result = await _sendTextMessage(
          text,
          allowPendingHandoff: allowPendingHandoff,
          draftSaved: draftSaved,
        );
        if (result.accepted) {
          _lastSendTime = DateTime.now();
        }
        return result;
      case SendAsQuote():
        final result = await _sendQuoteMessage(text);
        if (result) {
          _lastSendTime = DateTime.now();
        }
        return ComposerSendReceipt(result);
    }
  }

  // 发送普通文本消息
  Future<ComposerSendReceipt> _sendTextMessage(
    String text, {
    required bool allowPendingHandoff,
    Future<bool>? draftSaved,
  }) async {
    // 构建 metadata，包含 mentions 字段（仅群聊）
    final metadata = _withBurnMetadata({'peer_id': widget.peerId});

    // F5-A slice-4a/4b/4c: mentions 决策闸门
    // - slice-4c: 从 _currentMentionIds 中提取 'all' 字面量信号
    //   （chat_input.dart:425 对 @所有人注入 'all'，对齐后端 mention_ds.erl）
    // - DeniedAll：非 admin 尝试 @所有人 → toast 提示 + 阻塞发送
    if (_chatType == MessageFlowType.c2g) {
      final split = splitMentionIds(_currentMentionIds);
      final resolve = resolveMentionsForSend(
        isGroupChat: true,
        role: _currentUserGroupRole,
        uids: split.uids,
        isAllSelected: split.isAllSelected,
      );
      switch (resolve) {
        case MentionResolveOk(:final mentions):
          metadata['mentions'] = mentions;
        case MentionResolveEmpty():
          break;
        case MentionResolveDeniedAll():
          AppLoading.showToast(t.mention.mentionAllDenied);
          _currentMentionIds = [];
          return const ComposerSendReceipt(false);
      }
      _currentMentionIds = [];
    }

    final textMessage = TextMessage(
      authorId: currentUser.id,
      createdAt: DateTime.fromMillisecondsSinceEpoch(
        DateTimeHelper.millisecond(),
        isUtc: true,
      ),
      id: Xid().toString(),
      text: text,
      metadata: metadata,
    );
    final type = _chatType;
    final peer = widget.peerId;
    final drafts = AccountDraftStore.capture(type, peer);
    bool current() =>
        mounted &&
        drafts.isCurrent &&
        drafts.owner.uid == textMessage.authorId &&
        _chatType == type &&
        widget.peerId == peer;
    if (!current()) return const ComposerSendReceipt(false);
    if (allowPendingHandoff &&
        (draftSaved == null || !await draftSaved || !current())) {
      return const ComposerSendReceipt(false);
    }
    return submitComposerText(
      drafts: drafts,
      proposed: textMessage,
      type: type,
      peerId: peer,
      allowPendingHandoff: allowPendingHandoff,
      repository: MessageRepo(tableName: MessageRepo.getTableName(type)),
      sendNew: _addMessage,
      retry: ref.read(chatProvider.notifier).retryMessage,
      isCurrent: current,
    );
  }

  // 发送引用消息
  Future<bool> _sendQuoteMessage(String text) async {
    final quoteMsgAuthorName = resolveQuoteAuthorName(
      quoteAuthorId: quoteMessage!.authorId,
      currentUid: UserRepoLocal.to.currentUid,
      myNickname: UserRepoLocal.to.current.nickname,
      peerTitle: widget.peerTitle,
    );
    final message = CustomMessage(
      authorId: currentUser.id,
      createdAt: DateTime.fromMillisecondsSinceEpoch(
        DateTimeHelper.millisecond(),
        isUtc: true,
      ),
      id: Xid().toString(),
      metadata: _withBurnMetadata({
        'msg_type': 'quote',
        'peer_id': widget.peerId,
        'quote_msg': quoteMessage?.toJson(),
        'quote_msg_author_name': quoteMsgAuthorName,
        'quote_text': text,
      }),
    );
    bool res = await _addMessage(message);
    if (res) updateQuoteMessage(null);
    return res;
  }

  // 消息状态点击事件
  void _onMessageStatusTap(BuildContext ctx, Message msg) {
    // 检查是否为发送失败的消息，如果是则触发重试
    if (canOfferMessageRetry(msg, UserRepoLocal.to.currentUid)) {
      _onMessageRetry(msg.id);
      return;
    }

    // 原有逻辑：处理已发送和发送中的消息
    // 注意：这部分逻辑已废弃，因为与重试逻辑重复
    if (msg.status != MessageStatus.sent &&
        msg.status != MessageStatus.sending) {
      return;
    }
  }

  // ===== 多选模式（chat_multi_select_v1 / W2-E）=====
  // 动作接线已抽离；此处仅保留长按菜单入口判定与退出逻辑。

  /// 多选灰度开关（rollout flag）：默认 false（fail-closed）；
  /// 测试经 AppFeatureRegistry.replaceSnapshotForTest 开启。
  bool get _multiSelectFlagEnabled =>
      AppFeatureRegistry.isRolloutFlagEnabled(FeatureKeys.chatMultiSelectV1);

  /// 退出多选（返回键优先走这里，而非离开会话页）。
  void _exitMultiSelect() {
    if (_conversationUk3.isEmpty) return;
    ref.read(messageSelectionProvider(_conversationUk3).notifier).exit();
  }

  // 消息长按事件
  void _onMessageLongPress(
    BuildContext c1,
    Message message, {
    required int index,
    required LongPressStartDetails details,
  }) {
    iPrint('_onMessageLongPress');
    final caps = resolveLongPressCapabilities(
      messageAuthorId: message.authorId,
      currentUid: UserRepoLocal.to.currentUid,
      // 边界映射: flutter_chat_core.MessageStatus → 域 MessageStatus(T4.2b)
      messageStatus: switch (message.status) {
        MessageStatus.error => domain_msg.MessageStatus.error,
        MessageStatus.sending => domain_msg.MessageStatus.sending,
        MessageStatus.delivered => domain_msg.MessageStatus.delivered,
        MessageStatus.seen => domain_msg.MessageStatus.seen,
        MessageStatus.sent || null => domain_msg.MessageStatus.sent,
      },
    );
    final canEdit = canEditMessage(message);
    // E2EE 解密失败占位行（text 仅为「[加密消息]」占位）：长按菜单只保留
    // 删除/举报，防止占位串被复制/转发为真实文本（与 _onMessageTap 对称）。
    final isE2EEFailedPlaceholder = message.metadata?['_e2ee_failed'] == true;

    // 多选入口：flag 开启且消息通过可选性校验才显示；关闭时不渲染。
    // E2EE 失败占位由可选性校验拒绝。
    VoidCallback? onMultiSelect;
    if (_multiSelectFlagEnabled &&
        _conversationUk3.isNotEmpty &&
        evaluateMessageSelectability(messageSelectionTraitsOf(message))
            .selectable) {
      onMultiSelect = () async {
        try {
          await _chatInputKey.currentState?.flushDraft();
        } catch (error) {
          iPrint('[chat_page] draft flush failed before multi-select: $error');
          return; // 存储失败时不卸载输入框，避免丢草稿
        }
        if (!mounted) return;
        enterMultiSelectWithFeedback(ref, _conversationUk3, message);
      };
    }

    showMessageActionMenu(
      context: c1,
      message: message,
      isSentByMe: caps.isSentByMe,
      canEdit: canEdit,
      e2eeFailed: isE2EEFailedPlaceholder,
      // R-01 消息举报上下文：c2c scope=对话对端 uid；c2g scope=群 ID
      reportChatType: _chatType,
      reportScopeId: widget.peerId,
      onReply: () => updateQuoteMessage(message),
      onCopy: () {
        if (message is TextMessage) {
          copyMessageText(message);
        } else if (message is CustomMessage &&
            message.metadata?['msg_type'] == MessageType.quote) {
          // 引用消息的复制功能
          final quoteText = parseModelString(message.metadata?['quote_text']);
          if (quoteText.isNotEmpty) {
            Clipboard.setData(ClipboardData(text: quoteText));
            AppLoading.showToast(t.main.copied);
          }
        }
      },
      onEdit: () => editMessage(message),
      onDelete: () => deleteMessageForMe(context, message, pop: false),
      onDeleteForEveryone: caps.canDeleteForEveryone
          ? () => deleteMessageForEveryone(context, message)
          : null,
      onForward: () => forwardMessage(message),
      onReaction: (emoji) => addReaction(message, emoji),
      onRevoke: caps.canRevoke ? () => revokeMessage(message) : null,
      onSave: canSaveMessage(message)
          ? () => saveMessageContent(message)
          : null,
      onCollect: canCollectMessage(message)
          ? () => collectMessage(message)
          : null,
      onRetry: caps.canRetry ? () => _onMessageRetry(message.id) : null,
      onMultiSelect: onMultiSelect,
    );
  }

  @override
  Widget build(BuildContext context) {
    // 精准订阅：本页只在「构建期真正决定布局」的两个标量变化时重建。
    //
    // 历史实现是 `ref.watch(chatProvider)`（订阅整个 ChatState）。而 ChatState
    // 里的 composerHeight 由 ChatInput 的高度监听写入（见 initState listener）、
    // isLoading / isLoadingNewer / hasMoreMessage 由每次收发与分页写入 ——
    // 于是「输入框长高一行」「翻页状态位翻转」都会重建整个 ChatPage 子树
    // （含可见消息列表与输入区），这是聊天页最主要的无谓重建来源。
    //
    // 改成 select 后：
    //   - composerHeight 只关心「是否收起」（决定 canPop），跨阈值才重建一次；
    //   - connected 只关心通断，掉线提示切换时才重建；
    //   - 其余字段（isLoading / hasMoreMessage / history*）在回调执行期用
    //     ref.read 读最新值，或收敛到空态子树自己的 Consumer 里。
    final bool composerCollapsed = ref.watch(
      chatProvider.select((s) => s.composerHeight <= 52),
    );
    final bool connected = ref.watch(chatProvider.select((s) => s.connected));

    // 多选模式状态（chat_multi_select_v1）：flag 关闭时 provider 恒为初始
    // inactive 态（没有任何入口能激活），下面所有多选 UI 分支都不触发 ——
    // 关闭开关零 UI 变化。autoDispose family 由本页 watch 保活（只 read
    // 不 listen 会在间隙被销毁丢状态）。
    final MessageSelectionState multiSelectState = _conversationUk3.isEmpty
        ? MessageSelectionState()
        : ref.watch(messageSelectionProvider(_conversationUk3));
    final bool multiSelectActive = multiSelectState.active;
    // 消息列表镜像变化 → 选中集合对账：已在 ChatMultiSelectPanel 内
    // ref.listen（W5-G1 G1-9 抽离），并叠加 post-frame 对账兜底
    // remove/revoke 不回写镜像的路径（G1-6）。

    final themeNotifier = ref.read(themeProvider.notifier);
    final galleryVisible = ref.watch(
      imageGalleryProvider.select((s) => s.isImageViewVisible),
    );

    // 高度同步是单向的：notifier → provider（initState 的 listener 负责）。
    // 这里不再反向回写 notifier —— 那是在 build 里改 ValueNotifier，且其唯一
    // 数据来源就是该 notifier 自身，属于自循环。

    final theme = Theme.of(context);
    final topRightWidget = [
      IconButton(
        onPressed: _navigateToChatSettings,
        icon: Icon(
          CupertinoIcons.ellipsis,
          color: themeNotifier.getThemeColor('textPrimary'),
        ),
        tooltip: t.common.chatSettings,
      ),
    ];
    return AppBackScope<void>(
      canPop: !galleryVisible && composerCollapsed && !multiSelectActive,
      edgeGestureEnabled: !galleryVisible,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        // 多选激活时返回键优先退出多选，而不是离开会话页。
        if (multiSelectActive) {
          _exitMultiSelect();
          return;
        }
        if (galleryVisible || composerCollapsed) return;
        await popChatAfterHidingPanels(
          context,
          () => _chatInputKey.currentState?.hideAllPanel(),
        );
      },
      child: LayoutBuilder(
        builder: (context, constraints) => Scaffold(
          resizeToAvoidBottomInset: false, // 禁用系统自动避让，改为手动控制高度以避免抖动
          appBar: multiSelectActive && _showAppBar
              ? MessageMultiSelectHeader.adaptive(
                  context,
                  count: multiSelectState.count,
                  containerWidth: constraints.maxWidth,
                  onCancel: _exitMultiSelect,
                  onClearSelection: () => ref
                      .read(messageSelectionProvider(_conversationUk3).notifier)
                      .clear(),
                )
              : _showAppBar
              ? GlassAppBar(
                  titleWidget: Row(
                    children: [
                      if (widget.peerAvatar.isNotEmpty) ...[
                        Hero(
                          tag: 'avatar_${widget.peerId}',
                          child: widget.type == 'C2G'
                              ? imboy.SmartGroupAvatar(
                                  groupId: widget.peerId,
                                  avatar: widget.peerAvatar,
                                  size: 36,
                                )
                              : imboy.Avatar(
                                  imgUri: widget.peerAvatar,
                                  width: 36,
                                  height: 36,
                                ),
                        ),
                        const SizedBox(width: 10),
                      ],
                      Expanded(
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Flexible(
                              child: Text(
                                // C2G 走 newGroupName（groupTitle 已做三级回退）；
                                // C2C 不经 groupTitle，peerTitle 缺失时这里原本会
                                // 渲染成空标题 —— 会话列表改传 resolvedTitle 后，
                                // 「拿不到名字」表达为空串，兜底必须落在这一档。
                                newGroupName.isNotEmpty
                                    ? newGroupName
                                    : (widget.peerTitle.trim().isNotEmpty
                                          ? widget.peerTitle
                                          : t.main.unnamed),
                                style: TextStyle(
                                  color: themeNotifier.getThemeColor(
                                    'textPrimary',
                                  ),
                                  fontSize: themeNotifier.getFontSize(
                                    FontSizeType.title,
                                  ),
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            // 昵称先 ellipsis，徽章不压缩（透明 AI 披露）
                            if (_peerAccountType > 0) ...[
                              AppSpacing.horizontalTiny,
                              BotBadge(accountType: _peerAccountType),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                  rightDMActions: topRightWidget,
                  automaticallyImplyLeading: true,
                )
              : null,
          body: Column(
            children: [
              connected ? const SizedBox.shrink() : NetworkFailureTips(),
              // Phase 4 T4.2：agent 任务实时进度条（ephemeral；空则收起）
              const AgentTaskProgressBanner(),
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    _chatInputKey.currentState?.hideAllPanel();
                  },
                  behavior: HitTestBehavior.translucent,
                  // 这层只是"点空白处收起面板"，不是控件。不排除的话整个消息区
                  // 会被读成一个铺满屏幕的可点元素，把下面每条消息都盖住。
                  excludeFromSemantics: true,
                  child: Stack(
                    children: [
                      _buildChatWidget(context, theme),
                      // 使用 Riverpod 的 ConsumerWidget 监听图片画廊状态
                      Consumer(
                        builder: (context, ref, _) {
                          final galleryState = ref.watch(imageGalleryProvider);
                          if (!galleryState.isImageViewVisible) {
                            return const SizedBox.shrink();
                          }
                          return IMBoyImageGallery(
                            images: galleryState.gallery,
                            pageController: ref
                                .read(imageGalleryProvider.notifier)
                                .galleryPageController!,
                            onClosePressed: () {
                              // 关闭图片画廊
                              ref
                                  .read(imageGalleryProvider.notifier)
                                  .onCloseGalleryPressed();
                              setState(() => _showAppBar = true);
                            },
                            options: const IMBoyImageGalleryOptions(
                              maxScale: PhotoViewComputedScale.covered,
                              minScale: PhotoViewComputedScale.contained,
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
              // 多选模式：输入区让位给操作栏（同时隐藏 TypingIndicator 与
              // ChatInput，避免键盘/引用面板与多选并发出现在屏上）。
              // 接线（排序/三动作策略/对账）全部在 ChatMultiSelectPanel 内
              //（W5-G1 G1-9 抽离；逐条转发 ≤50 条入口拦截见 G1-1）。
              if (multiSelectActive)
                ChatMultiSelectPanel(
                  conversationUk3: _conversationUk3,
                  actions: ChatMultiSelectActions(
                    conversationUk3: _conversationUk3,
                    sourceChatType: _chatType,
                    conversationTitle: widget.peerTitle,
                    peerId: widget.peerId,
                    // 延迟解析：_messageActionHandler 为 late final，首帧后
                    // 才初始化，构造期读取会抛 LateInitializationError。
                    messageActionHandlerResolver: () => _messageActionHandler,
                  ),
                )
              else ...[
                // 输入状态指示器
                TypingIndicatorWidget(
                  conversationUk3: _conversationUk3,
                  peerId: widget.peerId,
                  peerTitle: widget.peerTitle,
                ),
                ChatInputHeightListener(
                  composerHeight: composerHeightNotifier,
                  child: ChatInput(
                    key: _chatInputKey,
                    composerHeight: composerHeightNotifier,
                    type: _chatType,
                    peerId: widget.peerId,
                    onSendPressed: (submission) => _submitText(
                      submission.text,
                      allowPendingHandoff: true,
                      draftSaved: submission.draftSaved,
                    ),
                    onTextChanged: _handleInputChanged,
                    isMuted: _isMuted,
                    muteMessage: _muteMessage,
                    onMentionsChanged: _chatType == MessageFlowType.c2g
                        ? (mentionIds) {
                            _currentMentionIds = mentionIds;
                          }
                        : null,
                    voiceWidget: VoiceWidget(
                      startRecord: () {},
                      stopRecord: _handleVoiceSelection,
                      onConvertToText: (text) {
                        _handleSendPressed(text);
                      },
                      height: 46,
                      margin: EdgeInsets.zero,
                    ),
                    extraWidget: ExtraItems(
                      type: _chatType,
                      handleImageSelection: _handleImageSelection,
                      handleFileSelection: _handleFileSelection,
                      handlePickerSelection: _handlePickerSelection,
                      handleLocationSelection: _handleLocationSelection,
                      handleVisitCardSelection: _handleVisitCardSelection,
                      handleCollectSelection: _handleCollectSelection,
                      handleRedPacketSelection: handleRedPacketSelection,
                      handleTransferSelection: handleTransferSelection,
                      options: {
                        "to": widget.peerId,
                        "title": widget.peerTitle,
                        "avatar": widget.peerAvatar,
                        "sign": widget.peerSign,
                      },
                    ),
                    quoteTipsWidget: QuoteTipsWidget(
                      title: resolveQuoteAuthorName(
                        quoteAuthorId: quoteMessage?.authorId,
                        currentUid: UserRepoLocal.to.currentUid,
                        myNickname: UserRepoLocal.to.current.nickname,
                        peerTitle: widget.peerTitle,
                      ),
                      message: quoteMessage,
                      close: () => updateQuoteMessage(null),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  /// 构建聊天主界面
  Widget _buildChatWidget(BuildContext context, ThemeData theme) {
    // 滚动管理器是 autoDispose provider，若中途被回收重建，这里补挂本页
    // controller（attach 为幂等操作）
    ref
        .read(messageScrollManagerProvider.notifier)
        .attachScrollController(_messageScrollController);

    // 使用 flutter_chat_ui 的 Chat widget
    // 注意：flutter_chat_ui 内部通过 `Provider.value(value: widget.chatController)` 把
    // controller 注入子 widget，chat_animated_list 在 initState 时 `context.read` 一次性
    // 拿到 controller 并订阅 operationsStream。Provider.value 在引用变化时不会让
    // 已建立的订阅刷新。所以：
    //   1. chatService 必须在 ChatPage initState 中同步初始化（已在 initState 处理）；
    //   2. 这里直接使用真实 chatService，不再 fallback 到新建 SqliteChatController，
    //      否则 chat_animated_list 会订阅 fallback 实例的 stream，真实 chatService
    //      插入的消息永远不会进入 UI。
    final activeController = ref.read(chatProvider.notifier).chatService;
    assert(
      activeController != null,
      'ChatService must be initialized synchronously in initState',
    );
    return flutter_chat_ui.Chat(
      currentUserId: currentUser.id,
      backgroundColor: Colors.transparent,
      chatController: activeController!,
      onMessageSend: _handleSendPressed,
      onMessageLongPress: _onMessageLongPress,
      onMessageTap: _onMessageTap,
      // onMessageDoubleTap：hosted flutter_chat_ui 2.12.0 的 Chat 构造器没有
      // 该参数（Vendor fork 曾加过）；改为在 chatAnimatedListBuilder 内经
      // package:provider 注入 OnMessageDoubleTapCallback（hosted ChatMessage
      // 端已从 Provider 读取），行为保持 _onMessageDoubleTap 不变。
      onMessageSecondaryTap: _onMessageSecondaryTap,
      // onMessageStatusTap: _onMessageStatusTap,
      decoration: ref
          .read(chatBackgroundManagerProvider.notifier)
          .getCurrentBackgroundDecoration(),
      // authorId 是真实数字 uid（自己=currentUser.id，对方=widget.peerId），
      // 不是 'me'/'recipient' 字面量；按真实 id 比对才能解析出头像 URL。
      resolveUser: (id) => Future.value(
        id == currentUser.id
            ? currentUser
            : (id == widget.peerId ? _peerUser : null),
      ),
      // timeFormat: DateFormat("y-MM-dd HH:mm"),
      timeFormat: RelativeDateFormat(),
      // 暗色 + 字号缩放感知：静态 chatTheme 硬编码 isDark:false 且无缩放，
      // 会让暗色聊天渲染亮色气泡、用户字号设置在聊天页失效。
      // isDark 取已解析的 theme.brightness（含"跟随系统"），option 走 Riverpod 响应式刷新。
      theme: ChatThemeConfig.getChatThemeFromOption(
        ref.watch(themeProvider).fontSizeOption,
        isDark: theme.brightness == Brightness.dark,
        context: context,
      ),
      builders: _buildMessageBuilders(context),
    );
  }

  /// 构建所有消息类型的 Builders 配置。
  ///
  /// 从 [_buildChatWidget] 提取，减少单方法行数。
  Builders _buildMessageBuilders(BuildContext context) {
    return Builders(
      chatAnimatedListBuilder: (context, itemBuilder) {
        if (!_hasScrolledToBottom && widget.msgId.isEmpty) {
          _hasScrolledToBottom = true;
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!mounted) return;
            try {
              ref.read(chatProvider.notifier).chatService?.scrollToBottom();
            } catch (e) {
              // 滚动失败静默忽略
            }
          });
        }

        // A4（FCH-20261130-V3）双击回调注入：hosted flutter_chat_ui 2.12.0
        // 的 Chat 构造器没有 onMessageDoubleTap 参数，但其 ChatMessage.build
        // 用 `context.read<OnMessageDoubleTapCallback?>()` 从 provider 读取。
        // 这里在 Chat 子树内部（ChatAnimatedList 之上）注入本页 handler：
        //   * Vendor 形态：Vendor Chat 自己注入的 null Provider 在更上层，
        //     就近原则命中本注入；
        //   * hosted 形态：本注入是唯一来源。
        // 不改第三方源码；与 Vendor/hosted 依赖形态解耦。
        return flutter_provider.Provider<OnMessageDoubleTapCallback?>.value(
          value: _onMessageDoubleTap,
          child: NotificationListener<ScrollNotification>(
            onNotification: (sn) {
              if (sn is UserScrollNotification) {
                _chatInputKey.currentState?.hideAllPanel();
              }
              return false;
            },
            child: _useOptimizedMessageList
                ? ChatMessageList(
                    messages:
                        ref.read(chatProvider.notifier).chatService?.messages ??
                        [],
                    currentUserId: currentUser.id,
                    scrollController: _messageScrollController,
                    targetMsgId: _locationTargetId ?? widget.msgId,
                    targetMessageKey: _targetMessageKey,
                    onMessageLongPress: (msg) => _onMessageLongPress(
                      context,
                      msg,
                      index: 0,
                      details: LongPressStartDetails(
                        globalPosition: Offset.zero,
                        localPosition: Offset.zero,
                      ),
                    ),
                    onMessageDoubleTap: (msg) =>
                        _onMessageDoubleTap(context, msg, index: 0),
                    onMessageTap: (msg) => _onMessageTap(
                      context,
                      msg,
                      index: 0,
                      details: TapUpDetails(
                        kind: PointerDeviceKind.unknown,
                        globalPosition: Offset.zero,
                        localPosition: Offset.zero,
                      ),
                    ),
                  )
                : ChatAnimatedList(
                    scrollController: _messageScrollController,
                    reversed: true,
                    itemBuilder: itemBuilder,
                    onEndReached: () async {
                      // 分页守卫在读「执行期」的最新值，而不是 build 期快照：
                      // 回调可能在上一次 build 之后很久才触发。
                      final s = ref.read(chatProvider);
                      if (_conversationUk3.isNotEmpty &&
                          !s.isLoading &&
                          s.hasMoreMessage) {
                        await ref
                            .read(chatProvider.notifier)
                            .loadMoreMessages(conversation);
                      }
                    },
                    onStartReached: () async {
                      final s = ref.read(chatProvider);
                      if (_conversationUk3.isNotEmpty &&
                          !s.isLoadingNewer &&
                          s.hasMoreMessage) {
                        await ref
                            .read(chatProvider.notifier)
                            .loadNewerMessages(conversation);
                      }
                    },
                    messageGroupingTimeoutInSeconds: 60,
                  ),
          ),
        );
      },
      composerBuilder: (context) => const SizedBox.shrink(),
      scrollToBottomBuilder: (ctx, animation, onPressed) => ScrollToBottom(
        animation: animation,
        onPressed: onPressed,
        right: 16,
        bottom: 20,
        useComposerHeightForBottomOffset: false,
        mini: true,
      ),
      // 空态是唯一需要「跟着 isLoading / history* 变化刷新」的子树。
      // 用 Consumer 把它自己圈起来后，这些字段的翻转只会重建这一小块，
      // 不再带着整个 ChatPage（含可见消息列表）一起重建。
      emptyChatListBuilder: (ctx) => Consumer(
        builder: (ctx, ref, _) {
          final s = ref.watch(chatProvider);
          if (s.isLoading && s.hasMoreMessage) {
            return const Center(child: CupertinoActivityIndicator());
          }
          final bool isEmpty =
              ref.read(chatProvider.notifier).chatService?.messages.isEmpty ??
              true;
          // BUG#119：归档历史回填失败优先于「暂无数据」展示，给用户可点的
          // 重试入口（重新执行 syncHistoryBackfill），避免失败被静默吞掉、
          // 用户看到误导性的「暂无数据」。
          if (s.historySyncFailed && isEmpty) {
            return ChatHistorySyncFailedView(
              onRetry: () {
                ref
                    .read(chatProvider.notifier)
                    .syncHistoryBackfill(conversation);
              },
            );
          }
          if (!s.hasMoreMessage && isEmpty) {
            // BUG#119：回填成功但服务端归档为空、会话却有 lastMsgId（消息存在
            // 但历史不可取）时，不能展示误导性的「暂无数据」。
            if (s.historyUnavailable) {
              return ChatHistoryUnavailableView(
                onRetry: () {
                  ref
                      .read(chatProvider.notifier)
                      .syncHistoryBackfill(conversation);
                },
              );
            }
            return EmptyChatList(text: t.common.noData);
          }
          return const SizedBox.shrink();
        },
      ),
      customMessageBuilder:
          (
            context,
            message,
            index, {
            required bool isSentByMe,
            MessageGroupStatus? groupStatus,
          }) {
            final allMessages = ref
                .read(chatProvider.notifier)
                .chatService
                ?.messages;
            // 撤回消息（status 30/31）不按原类型念，否则读屏会把一条
            // "已撤回" 念成 "对方发来的图片"。
            //
            // 用 parseModelNullableInt 而非 `as int?`：status 从 SQLite / JSON
            // 回来时不保证是 int（message_model.dart 对同一字段也是这么防的）。
            // 这里位于 build 闭包内、外层没有 try/catch，强转失败会整屏红。
            final status = parseModelNullableInt(message.metadata?['status']);
            final isRevoked = IMBoyMessageStatus.isRevokedStatus(status);
            // msg_type 原值优先（真值）；effective_msg_type 是写时缓存，
            // 旧版本曾把 transfer/redPacket 归一化成 unsupported 持久化，
            // 优先读它会读错读屏类别，见 MessageTypeNormalizer.renderType。
            final msgType = MessageTypeNormalizer.renderType(
              effectiveMsgType: message.metadata?['effective_msg_type']
                  ?.toString(),
              rawMsgType: message.metadata?['msg_type']?.toString(),
            );
            final kind = isRevoked
                ? t.common.messageRevoked
                : messageKindLabel(msgType);
            return semanticMessage(
              isSentByMe: isSentByMe,
              kind: kind,
              // 撤回后的气泡只是一行提示，点不了
              isButton: !isRevoked && messageKindIsTappable(msgType),
              child: CustomMessageBuilder(
                type: _chatType,
                message: message,
                messages: allMessages,
                onQuoteTap: _onQuoteTap,
              ),
            );
          },
      imageMessageBuilder:
          (
            context,
            message,
            index, {
            required bool isSentByMe,
            MessageGroupStatus? groupStatus,
          }) {
            return semanticMessage(
              isSentByMe: isSentByMe,
              kind: t.chat.image,
              child: GestureDetector(
                onTap: () => _previewImageMessage(message, index),
                // A4（FCH-20261130-V3）：ChatUiImageMessage wrapper 内含
                // 稳定 ValueKey（id+source+width+height）补偿 hosted
                // flyer_chat_image_message 2.3.1 缺失的 ba7b2eb 竞态修复，
                // 并集中注入授权 provider 与破图 errorBuilder（原 Flyer
                // 直配字段逐字段平移，见 wrapper 头注释）。
                child: ChatUiImageMessage(
                  message: message,
                  index: index,
                  showStatus: false,
                  showTime: true,
                ),
              ),
            );
          },
      systemMessageBuilder:
          (
            context,
            message,
            index, {
            required bool isSentByMe,
            MessageGroupStatus? groupStatus,
          }) {
            return FlyerChatSystemMessage(message: message, index: index);
          },
      textMessageBuilder:
          (
            context,
            message,
            index, {
            required bool isSentByMe,
            MessageGroupStatus? groupStatus,
          }) {
            // Phase 4 T4.2：agent_task 群消息渲染为可观测/审批卡片（payload.agent_task 元数据）
            if (message.metadata?['agent_task'] != null) {
              return MessageAgentTaskBuilder(message: message);
            }
            // C1 Z 路径：用群当前活跃成员名集合对消息文本做降级投影。
            // 被 @ 用户已退群 → `~~@已退群成员~~`（GptMarkdown 渲染删除线）。
            final activeNames = ref
                .watch(mentionNotifierProvider)
                .userIdToName
                .values
                .toSet();
            final projected = ChatWebLinks.project(
              MentionTextReducer.applyTo(message, activeNames),
            );
            // 纯 emoji 消息去掉气泡、放大到 48px（FlyerChatTextMessage 读
            // metadata.isOnlyEmoji 决定）。这是"发个大表情"的唯一实现路径——
            // 不再有第二个伪贴图消息类型，见 sticker_picker 删除记录。
            //
            // 长度短路：isOnlyEmoji 的正则很大，且会对全文跑 replaceAll。
            // 这里每条可见文本消息每帧都会走一次，长文没必要扫——
            // 放大渲染本来也只对寥寥几个 emoji 有意义（48px × 超过 8 个
            // 已经撑满一行）。上限：极端多 emoji 的消息不放大，可接受。
            final maybeOnlyEmoji =
                projected.text.length <= _kOnlyEmojiScanMaxChars &&
                isOnlyEmoji(projected.text);
            // A4（FCH-20261130-V3）：Vendor fork（b71de59）的接收方浅色
            // 0.5pt 发丝边框迁到 IMBoy 外层装饰（chat_ui_text_decoration.dart
            // 是唯一真源）；圆角对齐 ChatTheme.shape，尺寸、时间戳、链接
            // 预览均由 FlyerChatTextMessage 原样渲染，不受包裹影响。
            final textBubble = wrapWithReceivedHairline(
              context,
              FlyerChatTextMessage(
                message: maybeOnlyEmoji
                    ? projected.copyWith(
                        metadata: {...?projected.metadata, 'isOnlyEmoji': true},
                      )
                    : projected,
                index: index,
                showStatus: false,
                showTime: true,
                onLinkTap: ChatWebLinks.onTap(context),
              ),
              isSentByMe: isSentByMe,
              isOnlyEmoji: maybeOnlyEmoji,
              shape: context.read<ChatTheme>().shape,
            );
            return textBubble;
          },
      textStreamMessageBuilder:
          (
            context,
            message,
            index, {
            required bool isSentByMe,
            MessageGroupStatus? groupStatus,
          }) {
            final streamStateMap = ref.watch(chatStreamStateNotifierProvider);
            final streamState =
                streamStateMap[message.id] ?? const StreamStateLoading();
            return FlyerChatTextStreamMessage(
              message: message,
              index: index,
              streamState: ChatWebLinks.projectStream(streamState),
              showStatus: false,
              showTime: true,
              onLinkTap: ChatWebLinks.onTap(context),
              loadingText: '...',
            );
          },
      fileMessageBuilder:
          (
            context,
            message,
            index, {
            required bool isSentByMe,
            MessageGroupStatus? groupStatus,
          }) {
            return semanticMessage(
              isSentByMe: isSentByMe,
              kind: t.chat.file,
              child: FlyerChatFileMessage(
                message: message,
                index: index,
                showStatus: false,
                showTime: true,
              ),
            );
          },
      videoMessageBuilder:
          (
            context,
            message,
            index, {
            required bool isSentByMe,
            MessageGroupStatus? groupStatus,
          }) {
            // A4 接线收口（FCH-20261130-V3）：正式 VideoMessage 路径直调
            // A3 的 imboyVideoMessageBuilder（MessageVideoBuilder.chatCore：
            // 缩略图授权缓存 + 按需下载 + 默认 GoRouter /video_viewer 开启器；
            // 旧 CustomMessage 路径仍走 VideoMessageTypePlugin 不变）。
            // 依据 A3 RESULT catalog / dd2020595 工厂签名。
            return semanticMessage(
              isSentByMe: isSentByMe,
              kind: t.chat.video,
              child: imboyVideoMessageBuilder(
                context,
                message,
                index,
                isSentByMe: isSentByMe,
                groupStatus: groupStatus,
              ),
            );
          },
      audioMessageBuilder:
          (
            context,
            message,
            index, {
            required bool isSentByMe,
            MessageGroupStatus? groupStatus,
          }) {
            // A4 接线收口（FCH-20261130-V3）：正式 AudioMessage 路径直调
            // A2 的 AudioMessageBuilder（audioMessage 双路径参数；
            // 播放状态经 voicePlaybackServiceProvider，onPlayPauseCore 携带
            // 真实消息 ID；旧 CustomMessage 路径仍走 VoiceMessageTypePlugin
            // 不变）。依据 A2 RESULT a4_wiring_point（e70b46442）。
            final playbackState = ref.watch(voicePlaybackServiceProvider);
            bool isThis(String id) => playbackState.currentMessageId == id;
            return semanticMessage(
              isSentByMe: isSentByMe,
              kind: t.chat.voice,
              child: imboy_audio.AudioMessageBuilder(
                type: _chatType,
                user: currentUser,
                audioMessage: message,
                isPlaying: isThis(message.id) && playbackState.isPlaying,
                isPaused: isThis(message.id) && playbackState.isPaused,
                currentPositionMs: isThis(message.id)
                    ? playbackState.currentPosition
                    : 0,
                currentDurationMs: isThis(message.id)
                    ? playbackState.currentDuration
                    : 0,
                onPlayPauseCore: (audioPath, msg, totalDuration) {
                  ref
                      .read(voicePlaybackServiceProvider.notifier)
                      .play(
                        path: audioPath,
                        messageId: msg.id,
                        durationMs: totalDuration.inMilliseconds,
                      );
                },
              ),
            );
          },
      chatMessageBuilder:
          (
            context,
            message,
            index,
            animation,
            child, {
            bool? isRemoved,
            required bool isSentByMe,
            MessageGroupStatus? groupStatus,
          }) {
            return ChatMessageItem(
              message: message,
              index: index,
              animation: animation,
              currentUser: currentUser,
              // 多选 UI 归属会话（chat_multi_select_v1）：空串 = 不渲染勾选框。
              conversationUk3: _conversationUk3,
              targetMsgId: _locationTargetId ?? widget.msgId,
              targetMessageKey: _targetMessageKey,
              burnTicker: _burnTicker,
              performanceMonitor: performanceMonitor,
              readDelayTimers: _readDelayTimers,
              readCommitted: _readCommitted,
              onMessageStatusTap: _onMessageStatusTap,
              onVisibleRead: _onVisibleRead,
              isRemoved: isRemoved,
              groupStatus: groupStatus,
              peerId: widget.peerId,
              peerAvatar: widget.peerAvatar,
              child: child,
            );
          },
    );
  }

  // 导航到聊天设置
  void _navigateToChatSettings() {
    final options = {
      "peer_id": widget.peerId,
      "peerAvatar": widget.peerAvatar,
      "peerTitle": widget.peerTitle,
      "peerSign": widget.peerSign,
      "conversationUk3": _conversationUk3,
      "encryption_mode": EncryptionModeService.current.toApiString(),
    };
    final chatState = ref.read(chatProvider);

    // 使用 go_router 路由跳转
    if (_chatType == MessageFlowType.c2g) {
      // 群组聊天 - 跳转到群组详情页
      // 注意：注册路由是 `/group/detail/:groupId`（顺序不能颠倒为 /group/{id}/detail）
      context
          // pop 结果是 bool/Map，泛型不能写成页面类，否则 go_router completer
          // 用 bool 完成时抛 'bool is not a subtype of GroupDetailPage?'
          .push<Object?>(
            '/group/detail/${widget.peerId}',
            extra: {
              'groupId': widget.peerId,
              'memberCount': chatState.memberCount,
              'title': widget.peerTitle,
              'options': options,
            },
          )
          .then((value) => _handleChatSettingsResult(value));
    } else {
      // 单人聊天 - 跳转到聊天设置页
      context
          // pop 结果是 bool/Map，泛型不能写成页面类，否则 go_router completer
          // 用 bool 完成时抛 'bool is not a subtype of ChatSettingPage?'
          .push<Object?>(
            '/chat_setting/${widget.peerId}',
            extra: {
              'peerId': widget.peerId,
              'type': _chatType,
              'options': options,
            },
          )
          .then((value) => _handleChatSettingsResult(value));
    }
  }

  /// 可视阈值已读：标记消息为已读并处理阅后即焚水位。
  ///
  /// 由 [ChatMessageItem.onVisibleRead] 回调触发，仅在消息持续可见超过
  /// 设定延迟后执行。
  Future<void> _onVisibleRead(Message message) async {
    if (!mounted) return;
    try {
      final ok = await ref.read(chatProvider.notifier).markAsRead(
        _chatType,
        widget.peerId,
        [message.id],
        syncToServer: true,
      );
      if (ok) {
        _readCommitted.add(message.id);
        if (_isBurnMessage(message) &&
            (message.metadata?['burn_read_at'] ?? 0) == 0) {
          ref
              .read(chatProvider.notifier)
              .markBurnReadAt(
                conversation,
                message.id,
                readAtMs: DateTimeHelper.millisecond(),
              );
        }
      }
    } catch (e) {
      // 读取失败静默忽略
    }
  }

  // 处理聊天设置返回结果
  Future<void> _handleChatSettingsResult(dynamic value) async {
    if (value == false) {
      ref.read(chatProvider.notifier).updateNextAutoId(0);
      await ref
          .read(chatProvider.notifier)
          .loadMoreMessages(conversation, isInitial: true);
    }
    if (value == true) {
      await _reloadConversationSettings();
    }
    if (value is Map<String, dynamic>) {
      int num = value['memberCount'] as int? ?? 0;
      if (num > 0) {
        ref.read(chatProvider.notifier).updateMemberCount(num);
        newGroupName = await ref
            .read(chatProvider.notifier)
            .groupTitle(widget.peerId, widget.peerTitle, num);
        if (mounted) setState(() {});
      }
    }
  }

  /// 显示E2EE密钥不匹配对话框
  ///
  /// 当检测到E2EE密钥不匹配时，引导用户选择解决方案。
  ///
  /// B1: 每条解密失败消息各 fire 一次事件，离线批量收到 N 条会堆叠 N 个
  /// 模态框——dialog 已展示期间直接丢弃新事件，关闭后复位允许再弹。
  void _showE2EEKeyMismatchDialog() {
    if (_e2eeMismatchDialogShowing) return;
    _e2eeMismatchDialogShowing = true;
    showDialog<void>(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: Row(
          children: [
            Icon(CupertinoIcons.lock, color: AppColors.iosOrange),
            AppSpacing.horizontalMedium,
            Text(t.common.e2eeDecryptFailed),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(t.common.e2eeDecryptFailedReasons),
            AppSpacing.verticalSmall,
            Text(t.common.e2eeDecryptReasonOtherDevice),
            Text(t.common.e2eeDecryptReasonKeyExpired),
            Text(t.common.e2eeDecryptReasonDataCorrupt),
            AppSpacing.verticalRegular,
            Text(t.common.e2eeDecryptRecreateHint),
            AppSpacing.verticalRegular,
            Text(t.common.e2eeDecryptChooseSolution),
          ],
        ),
        actions: [
          CupertinoButton(
            onPressed: () {
              Navigator.of(context).pop();
              _refreshE2EEKeys();
            },
            child: Text(t.common.e2eeDecryptActionRecreateKey),
          ),
          CupertinoButton(
            onPressed: () {
              Navigator.of(context).pop();
              _relogin();
            },
            child: Text(t.common.e2eeDecryptActionRelogin),
          ),
          CupertinoButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(t.common.e2eeDecryptActionRemindLater),
          ),
        ],
      ),
    ).whenComplete(() {
      // 弹窗被任一动作按钮关闭后复位，后续新事件允许再次弹出。
      _e2eeMismatchDialogShowing = false;
    });
  }

  /// 合规审计密钥变更确认对话框（审计 P1-1）。
  ///
  /// 服务端下发的合规公钥与本地 TOFU 固定不一致时，发送已被 fail-closed 拒发；
  /// 这里让用户区分"管理员有意轮换"（确认 → re-pin，可继续发送）与
  /// "疑似服务端偷换"（拒绝 → 保持旧 pin，加密发送继续被拦）。
  void _showComplianceKeyChangedDialog(ComplianceKeyChangedEvent event) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => CupertinoAlertDialog(
        title: Row(
          children: [
            Icon(CupertinoIcons.shield, color: AppColors.iosOrange),
            AppSpacing.horizontalMedium,
            Text(t.common.complianceKeyChangedTitle),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(t.common.complianceKeyChangedBody),
            AppSpacing.verticalRegular,
            Text(
              'key_id: ${event.pinnedKeyId ?? '-'} → ${event.observedKeyId}',
              style: TextStyle(
                fontSize: FontSizeType.small.size,
                color: AppColors.alipaySimTextGrey,
              ),
            ),
            Text(
              'fingerprint: ${_shortFingerprint(event.pinnedFingerprint) ?? '-'}'
              ' → ${_shortFingerprint(event.observedFingerprint)}',
              style: TextStyle(
                fontSize: FontSizeType.small.size,
                color: AppColors.alipaySimTextGrey,
              ),
            ),
          ],
        ),
        actions: [
          CupertinoButton(
            onPressed: () async {
              Navigator.of(dialogContext).pop();
              // 拒绝：保持旧 pin，后续发送继续 fail-closed。
              await ComplianceKeyService.instance.confirmRotation(
                accept: false,
              );
            },
            child: Text(t.common.complianceKeyChangedActionKeep),
          ),
          CupertinoButton(
            onPressed: () async {
              Navigator.of(dialogContext).pop();
              final ok = await ComplianceKeyService.instance.confirmRotation(
                accept: true,
              );
              AppLoading.showToast(
                ok
                    ? t.main.complianceKeyRotationConfirmed
                    : t.main.complianceKeyRotationNoPending,
              );
            },
            child: Text(t.common.complianceKeyChangedActionConfirm),
          ),
        ],
      ),
    );
  }

  /// 指纹前 8 位展示（足够区分，避免整串过长）。
  String? _shortFingerprint(String? fp) {
    if (fp == null || fp.isEmpty) return null;
    return fp.length > 8 ? fp.substring(0, 8) : fp;
  }

  /// 重新创建 E2EE 密钥
  ///
  /// BUG-05 修复：旧实现仅清缓存 + 拉取本人**已有**公钥，并未真正重建密钥对，
  /// 却无条件弹出成功提示（欺骗性 UX）。现改为真正重新生成密钥对并上报新公钥。
  /// 旧私钥按 kid 归档（storage_secure C2 机制），历史密文不会因此丢失。
  Future<void> _refreshE2EEKeys() async {
    try {
      AppLoading.show(status: t.chat.e2eeRecreatingKey);

      // 1. 真正重新生成密钥对并上报新公钥到服务端
      final ok = await E2EEKeyService.regenerateAndReportDeviceKey();
      if (!ok) {
        AppLoading.showError(
          t.common.e2eeKeyRecreationFailed(error: 'report_failed'),
        );
        iPrint('E2EE: 密钥重建或上报失败');
        return;
      }

      // 2. 清本机内存公钥缓存，强制下次重新拉取对端最新公钥
      E2EEService.clearCache();
      await StorageService.to.remove('e2ee_key_refresh_time');

      AppLoading.showSuccess(t.chat.e2eeKeyRecreated);
      iPrint('E2EE: 密钥已重新创建并上报');
    } on Exception catch (e) {
      AppLoading.showError(
        t.common.e2eeKeyRecreationFailed(error: e.toString()),
      );
      iPrint('E2EE: 密钥创建失败: $e');
    }
  }

  /// 重新登录
  void _relogin() {
    AppLoading.showToast(t.account.pleaseRelogin);
    // 跳转到首页（由路由守卫处理未登录重定向）
    context.go('/');
  }

  /// 预览图片消息，支持左右滑动查看会话中的其他图片
  void _previewImageMessage(ImageMessage message, int currentIndex) {
    // 获取当前会话中的所有图片 URL
    final List<String> allImageUrls = _getAllImageUrlsInConversation();

    if (allImageUrls.isEmpty) {
      // 没有找到图片，不处理
      return;
    }

    if (allImageUrls.length == 1) {
      // 如果只有一张图片，使用单图预览
      zoomInPhotoView(context, message.source);
    } else {
      // 使用多图预览功能，并跳转到当前图片
      final initialPage = resolveInitialImagePage(allImageUrls, message.source);
      zoomInPhotoViewGalleryWithInitialPage(context, allImageUrls, initialPage);
    }
  }

  /// 获取当前会话中的所有图片 URL
  List<String> _getAllImageUrlsInConversation() {
    try {
      final messages =
          ref.read(chatProvider.notifier).chatService?.messages ?? [];
      return extractImageUrlsFromMessages(messages);
    } catch (e) {
      iPrint('获取会话图片列表失败: $e');
      return [];
    }
  }
}
