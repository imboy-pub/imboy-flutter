import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_chat_core/flutter_chat_core.dart';
import 'package:audio_waveforms/audio_waveforms.dart';
import 'package:imboy/i18n/strings.g.dart';

import 'package:imboy/store/model/message_model.dart';
import 'package:imboy/theme/default/app_colors.dart';
import 'package:imboy/theme/default/app_radius.dart';
import 'package:imboy/component/extension/imboy_cache_manager.dart';
import 'package:imboy/component/helper/func.dart';
import 'package:imboy/component/chat/audio_message_adapter.dart';
import 'package:imboy/component/chat/message_spacing.dart';
import 'package:imboy/store/repository/message_repo_sqlite.dart';
import 'package:imboy/modules/messaging/infrastructure/message_model_mapper.dart';
import 'package:imboy/theme/default/font_types.dart';
import 'package:imboy/component/ui/app_loading.dart';

/// 语音消息 Builder（IMBoy 自有实现，非 FlutterChat 第三方组件）。
///
/// 双路径适配（A03）：同一段 UI 同时服务
///   (a) Chat Core 正式 [AudioMessage] —— 传 [audioMessage] +
///       [onPlayPauseCore]，供 chat_page 的 audioMessageBuilder 接管
///       `FlyerChatAudioMessage` 原渲染位（A4 接线点）；
///   (b) 旧 [CustomMessage] —— 传 [message]（收藏消息 / 引用上下文 /
///       VoiceMessageTypePlugin 均走此路），行为与历史版本一致。
///
/// 必须保留的能力（计划 §5）：
/// Garage/object_key 授权下载（IMBoyCacheManager，validateImageData:false，
/// 30 秒超时，空文件检查）、失败占位+点击重试、波形提取+插件不可用降级、
/// 播放/暂停/恢复/进度/总时长、voicePlaybackServiceProvider 状态同步由
/// 父层（chat_page）完成、已播/未读提示、AnimationController /
/// PlayerController / 异步任务释放、Web 由条件导入的 stub 明确提示不支持。
class AudioMessageBuilder extends StatefulWidget {
  final String type;
  final User user;

  /// 旧 CustomMessage 路径（收藏消息 / 引用上下文 / VoiceMessageTypePlugin）。
  final CustomMessage? message;

  /// Chat Core 正式 AudioMessage 路径。非 null 时优先生效，
  /// [message] 与 [info] 被忽略。
  final AudioMessage? audioMessage;

  /// message 与 audioMessage 均为空时的兜底构建数据（历史行为保留）。
  final Map<String, dynamic>? info;

  final void Function()? onPlay;
  // 播放状态参数（由父组件传递；父层负责 voicePlaybackServiceProvider 对齐）
  final bool isPlaying;
  final bool isPaused;
  final int currentPositionMs;
  final int currentDurationMs;

  /// 旧路径播放回调：签名不变，收藏消息与 VoiceMessageTypePlugin 兼容。
  final void Function(
    String audioPath,
    CustomMessage msg,
    Duration totalDuration,
  )?
  onPlayPause;

  /// 正式 AudioMessage 路径播放回调：对齐 `FlyerChatAudioMessage.onPlayPause`
  /// 的签名（audioPath, msg, totalDuration），A4 接线时可直接沿用
  /// voicePlaybackServiceProvider.play(path:, messageId: msg.id,
  /// durationMs:) 的现有闭包体。msg.id 恒为真实消息 ID。
  final void Function(
    String audioPath,
    AudioMessage msg,
    Duration totalDuration,
  )?
  onPlayPauseCore;

  /// 音频加载注入点（仅测试使用）：默认走 IMBoyCacheManager Garage/
  /// object_key 授权下载。生产代码不要传。
  @visibleForTesting
  final Future<File> Function(String uri)? loadAudioOverride;

  const AudioMessageBuilder({
    super.key,
    required this.type,
    required this.user,
    this.message,
    this.audioMessage,
    this.info,
    this.onPlay,
    this.isPlaying = false,
    this.isPaused = false,
    this.currentPositionMs = 0,
    this.currentDurationMs = 0,
    this.onPlayPause,
    this.onPlayPauseCore,
    this.loadAudioOverride,
  });

  @override
  // ignore: library_private_types_in_public_api
  _AudioMessageBuilderState createState() => _AudioMessageBuilderState();
}

class _AudioMessageBuilderState extends State<AudioMessageBuilder>
    with SingleTickerProviderStateMixin {
  String? _audioPath;
  late AnimationController _animationController;
  late Animation<double> _pulseAnimation;
  // 仅用于渲染更好看的波形，不用于播放控制
  PlayerController? _waveformController;
  String? _preparedWaveformPath;

  // 标记插件是否可用，避免重复尝试导致错误日志
  bool _waveformPluginSupported = true;
  bool _waveformInitializationAttempted = false;

  // info 兜底路径异步解析出的消息（支持 AudioMessage 与 CustomMessage）
  Message? _resolvedFromInfo;

  Duration _totalDuration = Duration.zero;
  bool _isLoading = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _initAudioPath();

    // 初始化动画控制器
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );

    _pulseAnimation = Tween<double>(begin: 1.0, end: 1.2).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    // 开始播放时的脉冲动画
    _pulseAnimation.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _animationController.reverse();
      } else if (status == AnimationStatus.dismissed) {
        _animationController.forward();
      }
    });
  }

  // 仅用于准备波形数据（不用于播放控制）
  Future<void> _prepareWaveformIfNeeded(String audioPath) async {
    // 如果已经确认插件不支持，不再尝试
    if (!_waveformPluginSupported) {
      return;
    }

    // 如果已经初始化过且路径相同，跳过
    if (_preparedWaveformPath == audioPath) {
      return;
    }

    try {
      _waveformController ??= PlayerController();
      await _waveformController!.stopPlayer();
      await _waveformController!.preparePlayer(
        path: audioPath,
        shouldExtractWaveform: true,
      );
      _preparedWaveformPath = audioPath;
      _waveformInitializationAttempted = true;
    } catch (e) {
      // 只在第一次尝试时记录错误，避免重复日志
      if (!_waveformInitializationAttempted) {
        iPrint('⚠️ 音频波形插件不可用，将显示简化的音频界面: ${e.runtimeType}');
      }
      // 标记插件不支持，后续不再尝试
      _waveformPluginSupported = false;
      _waveformController = null;
      // 降级可视化需要一次重建才可见（此前只在下次父层重建时生效）
      if (mounted) {
        setState(() {});
      }
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    // 安全释放 waveformController，避免平台不支持导致的异常
    try {
      _waveformController?.dispose();
    } catch (e) {
      iPrint('释放 PlayerController 失败: ${e.runtimeType}');
    }
    _waveformController = null;
    super.dispose();
  }

  /// 统一双路径解析：Core AudioMessage 优先，其次旧 CustomMessage，
  /// 最后 info 兜底（异步解析结果缓存在 [_resolvedFromInfo]）。
  AudioMessageViewModel? _resolveViewModel() {
    final core = widget.audioMessage;
    if (core != null) {
      return AudioMessageViewModel.fromCore(core);
    }
    final custom =
        widget.message ??
        (_resolvedFromInfo is CustomMessage
            ? _resolvedFromInfo as CustomMessage
            : null);
    if (custom != null) {
      return AudioMessageViewModel.fromCustom(custom);
    }
    return _resolvedFromInfo == null
        ? null
        : AudioMessageViewModel.tryFromMessage(_resolvedFromInfo!);
  }

  Future<void> _initAudioPath() async {
    try {
      // 正式 AudioMessage 路径：直接解析，避免异步依赖
      if (widget.audioMessage != null) {
        await _loadAudio(AudioMessageViewModel.fromCore(widget.audioMessage!));
        return;
      }
      // 直接使用 widget.message，避免异步依赖
      final msg = widget.message;
      if (msg == null) {
        // 如果 widget.message 为空，尝试从 info 构建（voice 消息可能映射为
        // AudioMessage 或 CustomMessage，两条都接受）
        if (widget.info != null) {
          final builtMsg = await MessageModel.fromJson(widget.info!)
              .toTypeMessage();
          if (!mounted) return;
          setState(() {
            _resolvedFromInfo = builtMsg;
          });
          final vm = AudioMessageViewModel.tryFromMessage(builtMsg);
          if (vm == null) {
            throw Exception('info 数据无法解析为语音消息');
          }
          await _loadAudio(vm);
          return;
        }
        throw Exception('消息为空且无 info 数据');
      }
      await _loadAudio(AudioMessageViewModel.fromCustom(msg));
    } catch (e) {
      iPrint('❌ _initAudioPath 失败: ${e.runtimeType}');
      if (mounted) {
        setState(() {
          _isLoading = false;
          _errorMessage = '加载失败';
        });
      }
    }
  }

  Future<void> _loadAudio(AudioMessageViewModel vm) async {
    try {
      final uri = vm.sourceUri;
      if (uri.isEmpty) {
        throw Exception('音频URI为空');
      }

      iPrint('🎵 开始加载音频文件');

      final File tmpF;
      final override = widget.loadAudioOverride;
      if (override != null) {
        // 测试注入点（@visibleForTesting）：绕过网络，直接给本地文件
        tmpF = await override(uri).timeout(
          const Duration(seconds: 30),
          onTimeout: () {
            iPrint('⏰ 音频文件加载超时');
            throw Exception('音频文件加载超时（30秒）');
          },
        );
      } else {
        // Garage/object_key 授权下载；音频文件不走图片魔数校验
        //（默认 validateImageData=true 会把音频当图片校验失败 → 删除重下）
        tmpF = await IMBoyCacheManager()
            .getSingleFile(uri, validateImageData: false)
            .timeout(
              const Duration(seconds: 30),
              onTimeout: () {
                iPrint('⏰ 音频文件加载超时');
                throw Exception('音频文件加载超时（30秒）');
              },
            );
      }

      if (await tmpF.exists()) {
        final fileSize = await tmpF.length();
        if (fileSize == 0) {
          throw Exception('音频文件大小为0');
        }
      } else {
        throw Exception('音频文件不存在: ${tmpF.path}');
      }

      if (mounted) {
        setState(() {
          _isLoading = false;
          _errorMessage = null;
          _audioPath = tmpF.path;
        });
      }
    } catch (e) {
      iPrint('❌ _loadAudioFile 失败: ${e.runtimeType}');
      if (mounted) {
        setState(() {
          _isLoading = false;
          _errorMessage = '加载失败';
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // 双路径统一解析
    final vm = _resolveViewModel();
    if (vm == null) {
      return _buildErrorWidget('消息数据为空');
    }
    final bool userIsAuthor = widget.user.id == vm.authorId;

    // 显示加载状态或错误
    if (_isLoading) {
      return _buildLoadingWidget();
    }

    if (_errorMessage != null) {
      return _buildErrorWidget(_errorMessage!);
    }

    final audioPath = _audioPath;
    if (audioPath == null) return _buildLoadingWidget();
    final metadataDuration = Duration(milliseconds: vm.durationMs);
    final duration = metadataDuration.inMilliseconds > 0
        ? metadataDuration
        : _totalDuration.inMilliseconds > 0
        ? _totalDuration
        : _getAudioDuration(audioPath);

    return _buildEnhancedAudioMessage(audioPath, duration, vm, userIsAuthor);
  }

  Widget _buildLoadingWidget() {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      constraints: const BoxConstraints(minWidth: 200, minHeight: 60),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLow,
        borderRadius: AppRadius.borderRadiusLarge,
      ),
      child: Center(
        child: Padding(
          padding: MessageSpacing.bubblePaddingAll,
          child: CupertinoActivityIndicator(color: colorScheme.primary),
        ),
      ),
    );
  }

  Widget _buildErrorWidget(String errorMsg) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      constraints: const BoxConstraints(minWidth: 200, minHeight: 60),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLow,
        borderRadius: AppRadius.borderRadiusLarge,
      ),
      child: GestureDetector(
        onTap: () {
          // 重试加载音频
          setState(() {
            _isLoading = true;
            _errorMessage = null;
            _audioPath = null;
          });
          _retryLoad();
        },
        child: Padding(
          padding: MessageSpacing.bubblePaddingAll,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                CupertinoIcons.exclamationmark_circle,
                size: 20,
                color: AppColors.getIosRed(Theme.of(context).brightness),
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  '点击重试',
                  style: context.textStyle(
                    FontSizeType.small,
                    color: colorScheme.onSurfaceVariant,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// 点击重试：按当前消息来源重新发起加载。
  Future<void> _retryLoad() async {
    final vm = _resolveViewModel();
    if (vm == null) {
      // info 兜底路径（首次解析即失败）：走完整初始化
      await _initAudioPath();
      return;
    }
    await _loadAudio(vm);
  }

  Widget _buildEnhancedAudioMessage(
    String audioPath,
    Duration duration,
    AudioMessageViewModel vm,
    bool userIsAuthor,
  ) {
    // 准备波形（仅一次）
    _prepareWaveformIfNeeded(audioPath);

    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    Color bgColor, iconColor, textColor, waveformColor;

    if (userIsAuthor) {
      bgColor = isDark
          ? AppColors.darkSentMessageBackground
          : AppColors.lightSentMessageBackground;
      iconColor = AppColors.sentMessageText;
      textColor = AppColors.sentMessageText;
      waveformColor = AppColors.overlayWhite70;
    } else {
      // 接收语音气泡背景：统一走 AppColors token，对齐 DESIGN.md 第 9/10 章
      // 暗色 → darkReceivedMessageBackground(#2A2A2A)
      // 亮色 → lightSurfaceContainer(#EDEDED)
      if (isDark) {
        bgColor = AppColors.darkReceivedMessageBackground;
      } else {
        bgColor = AppColors.lightSurfaceContainer;
      }
      iconColor = colorScheme.primary;
      textColor = isDark
          ? AppColors.darkReceivedMessageText
          : AppColors.lightReceivedMessageText;
      waveformColor = colorScheme.primary.withValues(alpha: 0.7);
    }

    return Container(
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(MessageSpacing.bubbleBorderRadius),
        // DESIGN.md §9.1：聊天气泡（含语音气泡）不带阴影
      ),
      child: GestureDetector(
        onTap: () => _handlePlayPause(audioPath, vm, duration),
        child: Padding(
          padding: MessageSpacing.bubblePaddingSymmetric,
          child: Builder(
            builder: (context) {
              final bool isPlayingUI = widget.isPlaying;
              final bool isPausedUI = widget.isPaused;
              final int currentMs = widget.currentPositionMs;
              final int totalMs = widget.currentDurationMs > 0
                  ? widget.currentDurationMs
                  : (duration.inMilliseconds > 0
                        ? duration.inMilliseconds
                        : _totalDuration.inMilliseconds);

              // 控制脉冲动画
              if (isPlayingUI) {
                if (!_animationController.isAnimating) {
                  _animationController.forward();
                }
              } else {
                if (_animationController.isAnimating) {
                  _animationController.stop();
                  _animationController.reset();
                }
              }

              return ConstrainedBox(
                constraints: const BoxConstraints(minWidth: 200, maxWidth: 350),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // 播放按钮
                    _buildPlayButton(iconColor, isPlayingUI, isPausedUI),
                    SizedBox(width: MessageSpacing.playButtonSpacing),
                    // 波形显示区域
                    Expanded(
                      child: _buildWaveformView(
                        audioPath,
                        userIsAuthor,
                        waveformColor,
                      ),
                    ),
                    SizedBox(width: MessageSpacing.waveformSpacing),
                    // 时长显示
                    _buildDurationDisplay(
                      textColor,
                      Duration(milliseconds: currentMs),
                      Duration(milliseconds: totalMs),
                      isPlayingUI || isPausedUI,
                    ),
                    // 未读提示
                    if (!vm.played && !userIsAuthor)
                      _buildUnreadIndicator(context),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildPlayButton(Color iconColor, bool isPlayingUI, bool isPausedUI) {
    return AnimatedBuilder(
      animation: _pulseAnimation,
      builder: (context, child) {
        return Transform.scale(
          scale: isPlayingUI ? _pulseAnimation.value : 1.0,
          child: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: iconColor.withValues(alpha: 0.15),
              shape: BoxShape.circle,
              border: Border.all(
                color: iconColor.withValues(alpha: 0.3),
                width: 1,
              ),
            ),
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              child: Icon(
                isPlayingUI
                    ? (isPausedUI
                          ? CupertinoIcons.play_fill
                          : CupertinoIcons.pause_fill)
                    : CupertinoIcons.play_fill,
                key: ValueKey<bool>(isPlayingUI && !isPausedUI),
                color: iconColor,
                size: 20,
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildWaveformView(
    String audioPath,
    bool userIsAuthor,
    Color waveformColor,
  ) {
    final waveColor = userIsAuthor ? AppColors.overlayWhite70 : waveformColor;
    final inactive = userIsAuthor
        ? AppColors.mediaScrimWhite.withValues(alpha: 0.25)
        : waveformColor.withValues(alpha: 0.25);

    // 插件不可用时显示简化的波形可视化
    if (!_waveformPluginSupported || _waveformController == null) {
      return AnimatedBuilder(
        animation: _animationController,
        builder: (context, child) {
          final isPlaying = widget.isPlaying && !widget.isPaused;
          return SizedBox(
            height: 32,
            child: CustomPaint(
              painter: _SimpleWaveformPainter(
                isActive: isPlaying,
                color: waveColor,
                inactiveColor: inactive,
                progress: isPlaying ? _animationController.value : 0.0,
              ),
              size: const Size(double.infinity, 32),
            ),
          );
        },
      );
    }

    return SizedBox(
      height: 32,
      child: AudioFileWaveforms(
        size: const Size(double.infinity, 32),
        playerController: _waveformController!,
        enableSeekGesture: false,
        playerWaveStyle: PlayerWaveStyle(
          fixedWaveColor: inactive,
          liveWaveColor: waveColor,
          waveCap: StrokeCap.round,
          spacing: 2,
          showSeekLine: false,
          showBottom: false,
          waveThickness: 1.5,
          scaleFactor: 50,
        ),
      ),
    );
  }

  Widget _buildDurationDisplay(
    Color textColor,
    Duration current,
    Duration total,
    bool active,
  ) {
    String durationText;
    if (active) {
      final currentStr = _formatDuration(current);
      final totalStr = _formatDuration(total);
      durationText = '$currentStr/$totalStr';
    } else {
      final totalStr = total.inMilliseconds > 0
          ? _formatDuration(total)
          : "00:01";
      durationText = totalStr;
    }

    return Text(
      durationText,
      style: context
          .textStyle(
            FontSizeType.small,
            color: textColor,
            fontWeight: FontWeight.w500,
          )
          .copyWith(fontFamily: 'SF Mono'),
    );
  }

  Widget _buildUnreadIndicator(BuildContext context) {
    final unreadColor = AppColors.getIosRed(Theme.of(context).brightness);
    return Container(
      // 测试可寻址 key（audio_message_builder_test.dart 断言未读/已播状态）
      key: const ValueKey('voice_unread_indicator'),
      margin: const EdgeInsets.only(left: MessageSpacing.unreadIndicatorMargin),
      width: MessageSpacing.unreadIndicatorSize,
      height: MessageSpacing.unreadIndicatorSize,
      decoration: BoxDecoration(
        color: unreadColor,
        shape: BoxShape.circle,
        // DESIGN.md §5.2 例外：未读 Badge 类小指示器轻微 glow
        // alpha 0.3 → 0.15 弱化（保留 spreadRadius 1 维持 glow 视觉）
        boxShadow: [
          BoxShadow(
            color: unreadColor.withValues(alpha: 0.15),
            blurRadius: 4,
            spreadRadius: 1,
          ),
        ],
      ),
    );
  }

  String _formatDuration(Duration duration) {
    final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  Duration _getAudioDuration(String audioPath) {
    try {
      final file = File(audioPath);
      if (!file.existsSync()) {
        iPrint('音频文件不存在，使用默认时长');
        return const Duration(seconds: 1);
      }

      final fileSize = file.lengthSync();
      final estimatedDurationMs = (fileSize * 64 / 1000).round();
      final duration = Duration(milliseconds: estimatedDurationMs);

      iPrint('根据文件大小估算音频时长: ${duration.inMilliseconds}ms');

      if (duration.inSeconds == 0) {
        return const Duration(seconds: 1);
      }

      return duration;
    } catch (e) {
      iPrint('获取音频时长失败: ${e.runtimeType}');
      return const Duration(seconds: 1);
    }
  }

  Future<void> _handlePlayPause(
    String audioPath,
    AudioMessageViewModel vm,
    Duration totalDuration,
  ) async {
    try {
      iPrint('Audio play button tapped: ${vm.messageId}');

      if (!vm.played) {
        final Map<String, dynamic> newMeta = {...?vm.metadata, 'played': true};

        Map<String, dynamic> data = {
          'id': vm.messageId,
          'payload': json.encode(newMeta),
        };
        String tableName = MessageRepo.getTableName(widget.type);
        await MessageRepo(tableName: tableName).update(data);
      }

      // 双路径回调路由：两条路径都携带真实消息 ID（vm.messageId 即 msg.id）
      final coreMsg = widget.audioMessage;
      if (coreMsg != null) {
        widget.onPlayPauseCore?.call(audioPath, coreMsg, totalDuration);
      } else {
        final customMsg =
            widget.message ??
            (_resolvedFromInfo is CustomMessage
                ? _resolvedFromInfo as CustomMessage
                : null);
        if (customMsg != null) {
          widget.onPlayPause?.call(audioPath, customMsg, totalDuration);
        }
      }

      if (!mounted) return;
      setState(() {
        _totalDuration = totalDuration;
      });

      widget.onPlay?.call();
    } catch (e) {
      iPrint('播放音频失败: ${e.runtimeType}');
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          // 顶层 t（LocaleSettings 单例）：catch 路径不得依赖
          // TranslationProvider 这类 inherited widget（异常环境下
          // MaterialApp 可能未挂 provider）
          AppLoading.showToast(t.common.audioPlayFailed);
        }
      });
    }
  }
}

/// 简单的波形绘制器，用于音频波形插件不可用时（支持动态声波与进度流光动画）
class _SimpleWaveformPainter extends CustomPainter {
  const _SimpleWaveformPainter({
    required this.isActive,
    required this.color,
    required this.inactiveColor,
    this.progress = 0.0,
  });

  final bool isActive;
  final Color color;
  final Color inactiveColor;
  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final waveCount = 35;
    final waveWidth = size.width / waveCount;
    final paint = Paint()
      ..strokeWidth = waveWidth * 0.55
      ..strokeCap = StrokeCap.round;

    for (int i = 0; i < waveCount; i++) {
      // 1. 根据正弦波与余弦波动效计算实时动态波形高度
      double heightFactor;
      if (isActive) {
        // 利用 progress 加上水平索引偏置，形成非常自然的律动流光效果
        heightFactor =
            0.35 +
            0.55 *
                (0.5 * math.sin(progress * 2 * math.pi + i * 0.45) +
                    0.5 * math.cos(progress * 4 * math.pi - i * 0.2));
      } else {
        // 静止状态下的基础音浪特征
        heightFactor =
            0.2 +
            0.45 * (0.5 + 0.5 * (i % 3 == 0 ? 1.0 : (i % 5 == 0 ? 0.8 : 0.3)));
      }

      final waveHeight = size.height * heightFactor;

      // 2. 音频播放进度条流动高亮效果：
      // 如果当前音浪柱位置在播放进度比例内，就高亮为 active color，否则为 inactiveColor
      final x = i * waveWidth + waveWidth / 2;
      final currentProgressRatio = x / size.width;

      final isHighlighted = isActive
          ? (currentProgressRatio <= progress)
          : false;

      paint.color = isHighlighted ? color : inactiveColor;

      final y1 = (size.height - waveHeight) / 2;
      final y2 = (size.height + waveHeight) / 2;

      canvas.drawLine(Offset(x, y1), Offset(x, y2), paint);
    }
  }

  @override
  bool shouldRepaint(_SimpleWaveformPainter oldDelegate) {
    return oldDelegate.isActive != isActive || oldDelegate.progress != progress;
  }
}
