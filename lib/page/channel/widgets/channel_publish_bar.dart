import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart' show defaultTargetPlatform, kIsWeb;
import 'package:material_ui/material_ui.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:imboy/store/model/attachment_recovery_origin.dart';
import 'package:imboy/component/upload/business_attachment_recovery_button.dart';
import 'package:imboy/component/upload/resumable_attachment_uploader.dart';
import 'package:imboy/component/chat/composer_emoji_panel.dart';
import 'package:imboy/component/chat/composer_field.dart';
import 'package:imboy/component/ui/app_loading.dart';
import 'package:imboy/component/upload/batch_upload_controller.dart';
import 'package:imboy/component/voice_record/voice_widget.dart';
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/service/message_type_constants.dart';
import 'package:imboy/service/account_draft_store.dart';
import 'package:imboy/store/api/attachment_api.dart';
import 'package:imboy/theme/default/app_colors.dart';
import 'package:imboy/theme/default/app_spacing.dart';
import 'package:imboy/theme/default/font_types.dart';
import 'package:file_picker/file_picker.dart';
import 'package:wechat_assets_picker/wechat_assets_picker.dart';
import 'package:xid/xid.dart';

import '../channel_provider.dart';
import '../channel_publish_rules.dart';
import '../channel_detail_rules.dart';

/// 频道发布输入栏
///
/// 从详情页 [_buildMessageInput] + [_sendMessage] + 媒体/语音上传逻辑抽出。
/// 独立 StatefulWidget，通过 Provider 编排发布行为，详情页只负责挂载。
part 'channel_publish_recovery.dart';

class ChannelPublishBar extends ConsumerStatefulWidget {
  /// 输入框焦点（父层持有，用于键盘/语音切换管理）
  final FocusNode focusNode;
  final String channelId;
  final VoidCallback? onMessageSent;

  const ChannelPublishBar({
    super.key,
    required this.focusNode,
    required this.channelId,
    this.onMessageSent,
  });

  @override
  ConsumerState<ChannelPublishBar> createState() => _ChannelPublishBarState();
}

class _ChannelPublishBarState extends ConsumerState<ChannelPublishBar> {
  /// 频道媒体单批并发上限。
  /// ponytail: 固定 3，避免大文件同批打满带宽；需要更细粒度限流时再升级为信号量池。
  static const int _uploadConcurrency = 3;

  final TextEditingController _messageController = TextEditingController();

  /// 表情面板开关由本栏持有：面板要挂在整条 Row 下方才拿得满屏宽，
  /// 留在 ComposerField 内部只能拿到输入框那一列（390pt 屏实测仅 256pt）。
  final ValueNotifier<bool> _emojiOpen = ValueNotifier(false);

  bool _isUploadingMedia = false;
  RecoveredBusinessAttachment? _recoveredAttachment;
  bool _showVoiceInput = false;

  /// 输入框是否获焦：控制附件栏展开/收起（附件栏在输入 Row 下方，
  /// 不参与行宽分配，与发送按钮显示条件无关）。
  bool _isInputFocused = false;

  late final AccountDraftStore _drafts;

  bool get _sessionCurrent => _drafts.isCurrent;

  @override
  void initState() {
    super.initState();
    _drafts = AccountDraftStore.capture('channel-text', widget.channelId);
    widget.focusNode.addListener(_onFocusChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) => _restoreDraft());
  }

  void _onFocusChanged() {
    if (!mounted) return;
    final focused = widget.focusNode.hasFocus;
    if (focused != _isInputFocused) {
      setState(() => _isInputFocused = focused);
    }
  }

  @override
  void dispose() {
    widget.focusNode.removeListener(_onFocusChanged);
    _persistDraftOnExit();
    _messageController.dispose();
    _emojiOpen.dispose();
    super.dispose();
  }

  /// 仅恢复创建输入栏时所属会话的草稿。
  void _restoreDraft() {
    if (!mounted) return;
    final draft = _drafts.read().text;
    if (draft.isEmpty) return;
    // 静默恢复草稿，不弹 toast 打扰（文本回填本身即反馈）
    setState(() => _messageController.text = draft);
  }

  /// 退出前把未发送文本落盘；已清空则顺带清掉旧草稿，避免残留。
  /// 使用创建时捕获的账号和路由，延迟退出也不会写入切换后的账号。
  void _persistDraftOnExit() {
    unawaited(_drafts.save(_messageController.text.trim()));
  }

  /// 打开「撰写图文」页（公众号式多图+正文，作为单条 imageText 发布）。
  void _openCompose() {
    final channelId = _channelScopeRef;
    if (channelId == null) return;
    context.push('/channel/$channelId/compose');
  }

  /// 发送文本消息
  Future<void> _sendMessage() async {
    if (!_sessionCurrent) return;
    if (ref.read(channelDetailProvider).isPublishing || _isUploadingMedia) {
      return;
    }
    final content = _messageController.text.trim();
    if (content.isEmpty) return;

    final success = await ref
        .read(channelDetailProvider.notifier)
        .publishMessage(
          content: content,
          msgType: ChannelMessageType.text,
          expectedChannelId: widget.channelId,
        );

    // await 之后必须查 mounted：用户发送后立刻返回上一页(dispose)时，
    // 成功分支若不检查会 setState after dispose 崩溃（失败分支已有保护）。
    if (!mounted || !_sessionCurrent) return;
    if (success) {
      _messageController.clear();
      setState(() {});
      unawaited(_drafts.clear());
      // 仅震动反馈：消息进流即确认，连发场景不再弹成功 toast
      unawaited(HapticFeedback.lightImpact());
      widget.onMessageSent?.call();
      return;
    }
    AppLoading.showToast(context.t.channel.publishFailed);
  }

  /// 频道附件上传的 scope_ref：后端 attach_logic:can_upload 拿它查订阅关系，
  /// 缺了就走 to_int(undefined)=error 分支直接 403「无权向该范围上传」——
  /// presign 阶段就失败，压根到不了 PUT。频道未加载时返回 null。
  String? get _channelScopeRef {
    if (!_sessionCurrent) return null;
    final channel = ref.read(channelDetailProvider).channel;
    return channelTargetId(channel, widget.channelId);
  }

  /// 语音录制完成
  Future<void> _handleVoiceRecordFinished(AudioFile? obj) async {
    if (obj == null || !mounted || !_sessionCurrent || _isUploadingMedia) {
      return;
    }
    final t = context.t;
    final channelId = widget.channelId;
    final scopeRef = _channelScopeRef;
    if (scopeRef == null) {
      AppLoading.showError(t.channel.publishFailed);
      return;
    }

    setState(() => _isUploadingMedia = true);
    final progress = AppLoading.beginProgress();
    unawaited(AppLoading.showOwned(progress, status: t.common.loading));
    bool isCurrent() =>
        mounted &&
        widget.channelId == channelId &&
        _channelScopeRef == scopeRef;
    var phase = 'read_file';
    UploadCheckpointStage? checkpoint;

    try {
      final bytes = await obj.file.readAsBytes();
      if (!isCurrent()) return;
      if (bytes.isEmpty) {
        AppLoading.showError(t.common.fileOpenFailed);
        return;
      }
      phase = 'upload';
      final String mime = obj.mimeType;
      final String ext = mime.contains('/') ? mime.split('/').last : 'mp3';
      final String name = '${Xid().toString()}.$ext';

      final meta = await AttachmentApi.uploadBytesViaPresignMeta(
        bytes,
        name,
        mime,
        process: false,
        // 与同文件的频道视频上传对齐。此前漏传，落到默认 scope='private'：
        // 对象只有上传者可读，其他订阅者点开语音会 403 播不出来。
        scope: 'channel',
        scopeRef: scopeRef,
        recoveryOrigin: AttachmentRecoveryOrigin(
          AttachmentRecoverySurface.channelPublish,
          durationMs: obj.duration.inMilliseconds,
        ),
        requireSession: () {
          if (!isCurrent()) throw StateError('channel voice context changed');
        },
        onUploadCheckpoint: (event) async => checkpoint = event.stage,
      );
      if (!isCurrent()) return;
      final String? uploadedUri = meta['object_key'] as String?;

      // 上传失败与发布失败必须分开报：此前两条链共用一句「语音发送失败」，
      // 线上无法判断是 presign/PUT（前端+对象存储）还是 publish（后端）出的问题。
      if (uploadedUri == null || uploadedUri.isEmpty) {
        debugPrint('[channel][voice] stage=upload result=missing_object_key');
        AppLoading.showError(t.common.uploadFailed);
        return;
      }

      phase = 'publish';
      final success = await ref
          .read(channelDetailProvider.notifier)
          .publishMessage(
            expectedChannelId: channelId,
            // 后端 send_message 对所有 msg_type 一律拒收空 content
            // （channel_handler_message.erl:226），媒体消息内容本在 payload 里。
            // 同文件图片/视频链路早已用 fileName / '[media]' 占位，只有语音传空串
            // 被拒。阅读页无音频播放器（channel_article_page.dart _displayBody），
            // 渲染侧把 '[voice]' 映射为本地化「语音」提示，占位不会原样漏给用户。
            content: '[voice]',
            msgType: ChannelMessageType.audio,
            payload: {
              'uri': uploadedUri,
              'duration_ms': obj.duration.inMilliseconds,
              'size': bytes.length,
              'waveform': obj.waveform,
            },
          );
      if (!isCurrent()) return;
      if (success) {
        AppLoading.showSuccess(t.common.tipSuccess);
        widget.onMessageSent?.call();
        return;
      }
      debugPrint('[channel][voice] stage=publish result=failed');
      AppLoading.showError(t.channel.publishFailed);
    } on Object catch (error) {
      debugPrint(
        '[channel][voice] stage=$phase checkpoint=${checkpoint?.name} '
        'error_type=${error.runtimeType}',
      );
      if (!isCurrent()) return;
      AppLoading.showError(switch (phase) {
        'read_file' => t.common.fileOpenFailed,
        'publish' => t.channel.publishFailed,
        _ => t.common.uploadFailed,
      });
    } finally {
      unawaited(AppLoading.dismissOwnedProgress(progress));
      if (mounted) setState(() => _isUploadingMedia = false);
    }
  }

  /// 选择并发送媒体文件（并行上传，分批限流；多图聚合发布见 channel_publish_rules）
  Future<void> _pickAndSendMedia() async {
    if (ref.read(channelDetailProvider).isPublishing || _isUploadingMedia) {
      return;
    }
    if (_channelScopeRef == null) {
      AppLoading.showError(context.t.channel.publishFailed);
      return;
    }
    setState(() => _isUploadingMedia = true);

    // macOS 保证可发图：wechat 相册依赖照片库 TCC 授权（用户可拒）。先尝试
    // 请求授权，被拒或超时则绕行系统文件选择器（仅图片，只依赖已签入的
    // user-selected entitlement，行为确定）；授权通过走原相册路径（图片+视频）。
    var viaFilePicker = false;
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.macOS) {
      viaFilePicker = !await _photoPermissionGranted();
      // 授权探测是异步间隙（await 后离页保护），后续 pickAssets 还要用 context
      if (!mounted) return;
    }
    List<AssetEntity>? assets;
    var pickedFiles = const <File>[];
    if (viaFilePicker) {
      pickedFiles = await _pickImageFilesViaFilePicker();
      if (pickedFiles.isEmpty || !mounted) {
        if (mounted) setState(() => _isUploadingMedia = false);
        return;
      }
    } else {
      try {
        assets = await AssetPicker.pickAssets(
          context,
          pickerConfig: AssetPickerConfig(
            maxAssets: 9,
            requestType: RequestType.common,
            textDelegate: const EnglishAssetPickerTextDelegate(),
          ),
        );
      } on Object catch (error) {
        // 选择器任何异常都不能逃逸：uncaught 之外，更要紧的是上面已置位的
        // _isUploadingMedia 永不复位——发布栏被自身守卫挡死，所有入口点击
        // 无反应，直到页面重建。兜底口径与 channel_compose_page._pickImages
        // 一致（真实异常透出为 toast）；权限拒绝单独给专用文案（前缀判定同
        // moment_album_picker）。
        debugPrint(
          '[channel][publish_bar] pickAssets THREW, errType='
          '${error.runtimeType}',
        );
        final isPermissionDenied =
            error is StateError &&
            error.message.toString().startsWith(
              'Permission state error with PermissionState.',
            );
        if (!mounted) return;
        setState(() => _isUploadingMedia = false);
        AppLoading.showError(
          isPermissionDenied
              ? context.t.common.permissionAcquisitionFailed
              : context.t.common.operationFailedAgainLater,
        );
        return;
      }

      if (assets == null || assets.isEmpty) {
        if (mounted) setState(() => _isUploadingMedia = false);
        return;
      }
    }
    if (!mounted || !_sessionCurrent) return;
    final t = context.t;

    // 逐项上传控制器：批内并行、批间串行限流（_uploadConcurrency），失败项保留
    // 为可重试态而非整批作废。已发布项记入 publishedIdx，避免重试后重复发布。
    final controller = BatchUploadController.forCurrentAccount(
      uploader: _uploadSingleAsset,
      // file_picker 绕行项（macOS）走 File 管道，与相册项同一状态机
      fileUploader: _uploadImageFile,
      concurrency: _uploadConcurrency,
    );
    void onProgress() {
      final total = controller.length;
      if (total == 0) return;
      final finished = controller.items
          .where((i) => i.isDone || i.isFailed)
          .length;
      AppLoading.showProgress(
        finished / total,
        status: '${t.common.uploading} $finished/$total',
      );
    }

    controller.addListener(onProgress);
    final publishedIdx = <int>{};
    final publishFailedIdx = <int>{};

    // 发布规划：≥2 张图片聚合为单条 imageText（一帖多图，与撰写图文页一致），
    // 视频/文件/单图仍逐条；部分失败重试时，新成功项按剩余数量再规划。
    Future<void> publishDone() async {
      final items = controller.items;
      final pending = <int, ChannelMediaUpload>{
        for (var i = 0; i < items.length; i++)
          if (items[i].isDone && !publishedIdx.contains(i)) i: items[i].result!,
      };
      for (final job in planChannelMediaPublish(pending)) {
        if (!_sessionCurrent) return;
        final ok = await ref
            .read(channelDetailProvider.notifier)
            .publishMessage(
              expectedChannelId: widget.channelId,
              content: job.content,
              msgType: job.msgType,
              payload: job.payload,
            );
        if (!mounted) return;
        if (ok) {
          publishedIdx.addAll(job.indices);
          publishFailedIdx.removeAll(job.indices);
        } else {
          publishFailedIdx.addAll(job.indices);
        }
      }
    }

    try {
      final total = viaFilePicker ? pickedFiles.length : assets!.length;
      AppLoading.showProgress(0, status: '${t.common.uploading} 0/$total');
      if (viaFilePicker) {
        await controller.addFilesAndUpload(pickedFiles);
      } else {
        await controller.addAndUpload(assets!);
      }
      AppLoading.dismiss();
      controller.removeListener(onProgress);
      if (!mounted) return;

      await publishDone();
      if (!mounted) return;

      final uploadFailedCount = controller.items
          .where((i) => i.isFailed)
          .length;
      if (uploadFailedCount > 0 || publishFailedIdx.isNotEmpty) {
        _showMediaFailureSnackBar(
          uploadFailedCount: uploadFailedCount,
          publishFailedCount: publishFailedIdx.length,
          controller: controller,
          publishFailedIdx: publishFailedIdx,
          publishDone: publishDone,
        );
      } else if (publishedIdx.isNotEmpty) {
        unawaited(HapticFeedback.lightImpact());
        AppLoading.showSuccess(t.common.tipSuccess);
        widget.onMessageSent?.call();
      }
    } finally {
      controller.removeListener(onProgress);
      if (mounted) setState(() => _isUploadingMedia = false);
    }
  }

  /// 弹出上传/发布失败反馈；重试只上传失败项，并只补发布尚未成功的项目。
  void _showMediaFailureSnackBar({
    required int uploadFailedCount,
    required int publishFailedCount,
    required BatchUploadController<ChannelMediaUpload> controller,
    required Set<int> publishFailedIdx,
    required Future<void> Function() publishDone,
  }) {
    if (!mounted) return;
    final t = context.t;
    final message = uploadFailedCount > 0
        ? t.common.uploadPartialFailed(count: uploadFailedCount)
        : t.channel.publishFailed;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          uploadFailedCount > 0 && publishFailedCount > 0
              ? '${t.common.uploadPartialFailed(count: uploadFailedCount)} · ${t.channel.publishFailed}'
              : message,
        ),
        action: SnackBarAction(
          label: t.common.buttonRetry,
          onPressed: () => unawaited(
            _retryFailedMedia(controller, publishFailedIdx, publishDone),
          ),
        ),
      ),
    );
  }

  Future<void> _retryFailedMedia(
    BatchUploadController<ChannelMediaUpload> controller,
    Set<int> publishFailedIdx,
    Future<void> Function() publishDone,
  ) async {
    if (!mounted || _isUploadingMedia) return;
    setState(() => _isUploadingMedia = true);
    try {
      await controller.retryFailed();
      if (!mounted) return;
      await publishDone();
      if (!mounted) return;
      final uploadFailedCount = controller.items
          .where((i) => i.isFailed)
          .length;
      if (uploadFailedCount > 0 || publishFailedIdx.isNotEmpty) {
        _showMediaFailureSnackBar(
          uploadFailedCount: uploadFailedCount,
          publishFailedCount: publishFailedIdx.length,
          controller: controller,
          publishFailedIdx: publishFailedIdx,
          publishDone: publishDone,
        );
      } else {
        unawaited(HapticFeedback.lightImpact());
        AppLoading.showSuccess(context.t.common.tipSuccess);
        widget.onMessageSent?.call();
      }
    } finally {
      if (mounted) setState(() => _isUploadingMedia = false);
    }
  }

  /// 上传单个已选资源，返回待发布的消息素材；失败（含文件读取失败）返回
  /// null，由调用方计入失败计数并在汇总提示中体现。
  Future<ChannelMediaUpload?> _uploadSingleAsset(AssetEntity asset) async {
    final file = await asset.file;
    if (file == null) return null;

    String msgType = ChannelMessageType.file;
    String uploadPrefix = 'files';
    final payload = <String, dynamic>{
      'name': asset.title ?? file.path.split('/').last,
      'size': await file.length(),
      'w': asset.width, // 宽高随行：聚合 imageText 时与 compose 页 {uri, w, h} 对齐
      'h': asset.height,
    };

    if (asset.type == AssetType.image) {
      msgType = ChannelMessageType.image;
      uploadPrefix = 'img';
    } else if (asset.type == AssetType.video) {
      msgType = ChannelMessageType.video;
    }

    if (msgType == ChannelMessageType.video) {
      final scopeRef = _channelScopeRef;
      if (scopeRef == null) return null;
      // 视频走统一上传方法（压缩+缩略图+上传三件套）
      final result = await AttachmentApi.uploadVideoFileViaPresign(
        file,
        durationMs: (asset.duration * 1000).toInt(),
        width: asset.width,
        height: asset.height,
        scope: 'channel',
        scopeRef: scopeRef,
        recoveryOrigin: AttachmentRecoveryOrigin(
          AttachmentRecoverySurface.channelPublish,
          name: asset.title,
          assetId: asset.id,
        ),
      );
      if (result == null) return null;
      payload['uri'] = result['video_uri'];
      payload['size'] = result['size'];
      payload['duration'] = asset.duration;
      payload['thumb'] = {'uri': result['thumb_uri']};
    } else {
      // 图片/文件仍走单文件上传
      final uploadedUri = await _uploadChannelFile(
        file,
        prefix: uploadPrefix,
        name: asset.title,
        width: asset.width,
        height: asset.height,
        assetId: asset.id,
      );
      if (uploadedUri == null || uploadedUri.isEmpty) return null;
      payload['uri'] = uploadedUri;
    }

    final fileName = asset.title ?? file.path.split('/').last;
    final content = channelMediaContent(fileName);
    return (msgType: msgType, content: content, payload: payload);
  }

  /// macOS 照片库授权探测：requestPermissionExtend 会触发系统 TCC 弹窗
  /// （依赖已签入的 photos-library entitlement）。原生层若挂起则超时兜底走
  /// 绕行（15s：用户阅读/点击系统弹窗需要时间，不能沿用探测类的 5s）。
  Future<void> _publishRecovered(RecoveredBusinessAttachment recovered) async {
    if (!_sessionCurrent ||
        _isUploadingMedia ||
        _channelScopeRef != recovered.task.scopeRef) {
      return;
    }
    setState(() => _isUploadingMedia = true);
    try {
      final item = _recoveredChannelMedia(recovered);
      final sent = await ref
          .read(channelDetailProvider.notifier)
          .publishRecoveredMessage(
            expectedChannelId: widget.channelId,
            msgType: item.msgType,
            content: item.content,
            payload: item.payload,
            reserve: (isTargetCurrent, requestId) =>
                reserveRecoveredAttachmentDispatch(
                  surface: AttachmentRecoverySurface.channelPublish,
                  requestId: requestId,
                  scopeRef: recovered.task.scopeRef,
                  keys: [recovered.objectKey, ?recovered.thumbnail],
                  isCurrent: () =>
                      mounted &&
                      _sessionCurrent &&
                      _channelScopeRef == recovered.task.scopeRef &&
                      isTargetCurrent(),
                ),
          );
      if (!mounted || !_sessionCurrent) return;
      if (sent) {
        setState(() => _recoveredAttachment = null);
        widget.onMessageSent?.call();
      } else {
        AppLoading.showError(context.t.channel.publishFailed);
      }
    } on Object {
      if (mounted && _sessionCurrent) {
        AppLoading.showError(context.t.common.attachmentRecoveryUnavailable);
      }
    } finally {
      if (mounted) setState(() => _isUploadingMedia = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final surfaceGrouped = isDark
        ? AppColors.darkSurface
        : AppColors.lightSurfaceGrouped;
    final separator = isDark
        ? AppColors.iosTertiaryLabel
        : AppColors.iosSeparator;

    final state = ref.watch(channelDetailProvider);
    final isBusy = state.isPublishing || _isUploadingMedia;
    final hasText = _messageController.text.isNotEmpty;

    return Container(
      decoration: BoxDecoration(
        color: surfaceGrouped,
        border: Border(top: BorderSide(color: separator, width: 0.33)),
      ),
      child: SafeArea(
        top: false,
        bottom: true,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            BusinessAttachmentRecoveryButton(
              surface: AttachmentRecoverySurface.channelPublish,
              scopeRef: _channelScopeRef,
              enabled:
                  !isBusy &&
                  _channelScopeRef != null &&
                  _recoveredAttachment == null,
              onRecovered: (value) =>
                  setState(() => _recoveredAttachment = value),
            ),
            if (_recoveredAttachment case final recovered?)
              _RecoveredChannelPublishRow(
                recovered: recovered,
                onCancel: isBusy
                    ? null
                    : () => setState(() => _recoveredAttachment = null),
                onPublish: isBusy ? null : () => _publishRecovered(recovered),
              ),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.tiny,
                vertical: AppSpacing.small,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  // 语音态左侧的「切回键盘」按钮（与聊天输入栏一致）：
                  // 此前语音态只有 VoiceWidget，附件栏与表情面板又都被隐藏，
                  // 进入语音后没有任何回到文本输入的入口，只能退出页面。
                  if (_showVoiceInput) _buildVoiceToTextButton(context),
                  Expanded(
                    child: _showVoiceInput
                        ? VoiceWidget(
                            startRecord: () {},
                            stopRecord: _handleVoiceRecordFinished,
                            height: 44,
                            margin: EdgeInsets.zero,
                          )
                        : ComposerField(
                            controller: _messageController,
                            focusNode: widget.focusNode,
                            enabled: !isBusy,
                            hintText: context.t.channel.writeMessage,
                            maxLength: 2000,
                            warnThreshold: 280,
                            maxLines: 6,
                            emojiOpen: _emojiOpen,
                            textInputAction: TextInputAction.send,
                            onChanged: (_) => setState(() {}),
                            onSubmitted: () {
                              if (!isBusy) _sendMessage();
                            },
                          ),
                  ),
                  if (!_showVoiceInput)
                    AnimatedSize(
                      duration: const Duration(milliseconds: 180),
                      curve: Curves.easeOutCubic,
                      alignment: Alignment.centerLeft,
                      child: (hasText || isBusy)
                          ? Container(
                              margin: const EdgeInsets.only(
                                top: 4,
                                left: AppSpacing.small,
                              ),
                              width: 44,
                              height: 44,
                              alignment: Alignment.center,
                              child: Container(
                                width: 36,
                                height: 36,
                                decoration: const BoxDecoration(
                                  color: AppColors.primary,
                                  shape: BoxShape.circle,
                                ),
                                alignment: Alignment.center,
                                child: isBusy
                                    ? const SizedBox(
                                        width: 20,
                                        height: 20,
                                        child: CupertinoActivityIndicator(
                                          color: AppColors.onPrimary,
                                        ),
                                      )
                                    : IconButton(
                                        padding: EdgeInsets.zero,
                                        constraints: const BoxConstraints(
                                          minWidth: 44,
                                          minHeight: 44,
                                        ),
                                        icon: const Icon(
                                          CupertinoIcons.chevron_up,
                                          size: 22,
                                          color: AppColors.onPrimary,
                                        ),
                                        onPressed: hasText
                                            ? _sendMessage
                                            : null,
                                        tooltip: context.t.common.buttonSend,
                                      ),
                              ),
                            )
                          : const SizedBox(height: 48),
                    ),
                ],
              ),
            ),
            // 附件栏：输入框聚焦时展开（语音模式不显示）
            if (_isInputFocused && !_showVoiceInput && !isBusy)
              _buildAttachmentBar(context),
            // 表情面板：整条 Row 之下，铺满整宽（语音态不显示）。
            ValueListenableBuilder<bool>(
              valueListenable: _emojiOpen,
              builder: (context, open, _) => (open && !_showVoiceInput)
                  ? ComposerEmojiPanel(
                      controller: _messageController,
                      backgroundColor: surfaceGrouped,
                      maxLength: 2000,
                      onChanged: (_) => setState(() {}),
                    )
                  : const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }

  /// 语音态切回文本输入：收起 VoiceWidget（dispose 会取消未完成的录音），
  /// 重建出 ComposerField 后立即聚焦，键盘随之一并弹出，一键完成切换。
  void _switchToTextInput() {
    if (!_showVoiceInput) return;
    setState(() => _showVoiceInput = false);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) widget.focusNode.requestFocus();
    });
  }

  /// 语音态左侧「切回键盘」按钮：44pt 触达，图标语义与聊天输入栏一致。
  Widget _buildVoiceToTextButton(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Semantics(
      label: context.t.chat.switchToKeyboardInput,
      button: true,
      child: CupertinoButton(
        key: const Key('channel_voice_to_keyboard_button'),
        padding: EdgeInsets.zero,
        minimumSize: const Size.square(44),
        onPressed: _switchToTextInput,
        child: Icon(
          CupertinoIcons.keyboard,
          size: 24,
          color: isDark
              ? AppColors.darkTextSecondary
              : AppColors.lightTextSecondary,
        ),
      ),
    );
  }

  /// 附件栏：输入框聚焦时展开，提供快捷操作入口
  Widget _buildAttachmentBar(BuildContext context) {
    final t = context.t;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(
            color: isDark ? AppColors.iosTertiaryLabel : AppColors.iosSeparator,
            width: 0.33,
          ),
        ),
      ),
      child: SizedBox(
        height: 48,
        child: ListView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 8),
          children: [
            _attachmentButton(
              icon: CupertinoIcons.photo,
              label: t.chat.image,
              onTap: () => _pickAndSendMedia(),
            ),
            _attachmentButton(
              icon: CupertinoIcons.videocam,
              label: t.chat.video,
              onTap: () => _pickAndSendMedia(),
            ),
            _attachmentButton(
              icon: CupertinoIcons.mic,
              label: t.chat.voice,
              onTap: () {
                setState(() {
                  _showVoiceInput = !_showVoiceInput;
                  if (_showVoiceInput) {
                    widget.focusNode.unfocus();
                  } else {
                    widget.focusNode.requestFocus();
                  }
                });
              },
            ),
            _attachmentButton(
              icon: CupertinoIcons.doc_text,
              label: t.channel.writeArticle,
              onTap: _openCompose,
            ),
            _attachmentButton(
              icon: CupertinoIcons.smiley,
              label: t.channel.emoji,
              onTap: () {
                _emojiOpen.value = !_emojiOpen.value;
              },
            ),
          ],
        ),
      ),
    );
  }

  /// 附件栏单个按钮：图标+文字
}
