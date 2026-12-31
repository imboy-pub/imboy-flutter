import 'dart:async';

import 'package:imboy/theme/default/app_spacing.dart';

import 'package:material_ui/material_ui.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_chat_core/flutter_chat_core.dart';
import 'package:imboy/component/ui/app_loading.dart';
import 'package:imboy/page/group/widgets/group_dialogs.dart';
import 'package:imboy/store/api/report_api.dart';
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/theme/default/app_colors.dart';
import 'package:imboy/theme/default/font_types.dart';
import 'package:imboy/theme/default/app_radius.dart';

/// Reaction 表情按钮的最小触达尺寸（pt）。
///
/// 来源：DESIGN.md §13.2 Hard Rule 1 / iOS HIG 硬指标 ——
/// 任何可点击元素最小可触区域 44×44pt。
///
/// 视觉气泡（emoji + padding）尺寸保持 ~36pt 不变，
/// 通过 `BoxConstraints(minWidth/minHeight)` 仅扩展 hit area。
const double _kReactionMinTouchTarget = 44.0;

/// 消息操作菜单组件
/// 提供现代化的消息操作界面
class MessageActionMenu extends StatefulWidget {
  const MessageActionMenu({
    super.key,
    required this.message,
    required this.isSentByMe,
    required this.onReply,
    required this.onCopy,
    required this.onEdit,
    required this.onDelete,
    required this.onForward,
    required this.onReaction,
    this.onRevoke,
    this.onSave,
    this.onCollect,
    this.onDeleteForEveryone, // 新增：删除所有人的消息
    this.onRetry, // 新增：重试功能
    this.onMultiSelect, // 多选模式入口（chat_multi_select_v1）
    this.onClose,
    this.canEdit = false,
    this.reportChatType = 'c2c',
    this.reportScopeId = '',
    this.e2eeFailed = false,
  });

  final Message message;
  final bool isSentByMe;
  final VoidCallback onReply;
  final VoidCallback onCopy;
  final VoidCallback onEdit;
  final VoidCallback onDelete; // 删除我的消息
  final VoidCallback onForward;
  final void Function(String) onReaction;
  final VoidCallback? onRevoke; // 新增：撤回功能
  final VoidCallback? onSave; // 新增：保存功能
  final VoidCallback? onCollect; // 新增：收藏功能
  final VoidCallback? onDeleteForEveryone; // 新增：删除所有人的消息
  final VoidCallback? onRetry; // 新增：重试功能

  /// 多选模式入口（chat_multi_select_v1 / W2-E）：
  /// 由 ChatPage 在 feature flag 开启且该消息可选时传入；null（flag 关闭
  /// 或消息不可选）时不渲染按钮 —— 关闭开关零 UI 变化。
  /// 回调约定与本菜单其他动作一致：先 onClose() 再动作。
  final VoidCallback? onMultiSelect;
  final VoidCallback? onClose;
  final bool canEdit;

  /// R-01 消息举报上下文：消息表面 'c2c'|'c2g'（由 ChatPage 传入）。
  final String reportChatType;

  /// R-01 消息举报上下文：c2c=对话对端 uid；c2g=群 ID。
  final String reportScopeId;

  /// E2EE 解密失败占位行门控：true 时仅保留删除/举报入口，
  /// Copy/Forward/Reply/Collect/Reaction/Edit/Retry/撤回一律不渲染，
  /// 防止把「[加密消息]」占位串当真实文本复制/转发出去。
  final bool e2eeFailed;

  @override
  State<MessageActionMenu> createState() => _MessageActionMenuState();
}

class _MessageActionMenuState extends State<MessageActionMenu> {
  StreamSubscription<dynamic>? _localeSubscription;

  @override
  void initState() {
    super.initState();
    // 监听语言变化
    _localeSubscription = LocaleSettings.getLocaleStream().listen((_) {
      if (mounted) {
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    _localeSubscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: AppRadius.borderRadiusLarge,
        // DESIGN.md §5.2 例外：长按 ActionSheet 是 FAB-like 浮起 UI
        // 推荐值 0 2 8 rgba(0,0,0,0.08)；原双层强投影 (0.15+0.05) 收敛为单层柔光
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // 快速反应区域（E2EE 解密失败占位行不提供 reaction）
          if (!widget.e2eeFailed) _buildReactionSection(context),

          // 分割线
          if (!widget.e2eeFailed)
            Container(
              height: 1,
              margin: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColors.transparent,
                    Theme.of(context).dividerColor.withValues(alpha: 0.5),
                    AppColors.transparent,
                  ],
                ),
              ),
            ),

          // 操作按钮区域
          _buildActionSection(context),
        ],
      ),
    );
  }

  /// 构建快速反应区域
  Widget _buildReactionSection(BuildContext context) {
    final reactions = ['👍', '❤️', '😂', '😮', '😢', '🙏'];

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      // 6 个表情 × (44pt 触达区 + margin) 在窄屏本就临界，字号调到
      // 「超大(140%)」后 emoji 撑破 44pt，原来的 Row 会右溢出 47px、
      // 第 6 个表情被裁掉一半（QA#47）。
      //
      // 试过换 Wrap：即使给 `width: double.infinity`，真机上 6 个表情
      // 仍然竖成一列、底部溢出 226px，把下面的操作按钮整片挤没 —— 比原 bug 更糟。
      // 不再猜父级约束，直接用横向滚动：**任何字号、任何宽度都不会溢出**，
      // 放不下时用户左右滑即可。常规字号下内容不超宽，不出现滚动，
      // 表现与原来的单行完全一致。
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: reactions.map((emoji) {
            // 触达层（≥44×44pt，DESIGN.md §13.2 Hard Rule 1）。
            // 视觉气泡保留原 padding(8)+fontSize(20) 紧凑外观，
            // 由 ConstrainedBox 把 hit area 扩到 44×44pt。
            return GestureDetector(
              key: ValueKey('reaction_$emoji'),
              behavior: HitTestBehavior.opaque,
              onTap: () {
                HapticFeedback.lightImpact();
                widget.onClose?.call();
                widget.onReaction(emoji);
              },
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  minWidth: _kReactionMinTouchTarget,
                  minHeight: _kReactionMinTouchTarget,
                ),
                child: Container(
                  alignment: Alignment.center,
                  // horizontal:4 时 6×(44+8)=312 > 窄屏可用宽(~296)，右溢出11px；
                  // 收窄到 2 → 6×48=288，保住 44pt 触达区且不溢出。
                  margin: const EdgeInsets.symmetric(horizontal: 2),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 150),
                    padding: AppSpacing.allSmall,
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primary
                          .withValues(alpha: 0.1),
                      borderRadius: AppRadius.borderRadiusLarge,
                      border: Border.all(
                        color: Theme.of(context).colorScheme.primary
                            .withValues(alpha: 0.2),
                        width: 1,
                      ),
                    ),
                    child: Text(
                      emoji,
                      style: context.textStyle(FontSizeType.extraLarge),
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  /// 构建操作区域
  Widget _buildActionSection(BuildContext context) {
    final t = context.t;
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        children: [
          // 第一行操作：通用操作（E2EE 解密失败占位行不可引用/复制/转发/收藏）
          if (!widget.e2eeFailed)
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildActionButton(
                  context: context,
                  icon: CupertinoIcons.arrowshape_turn_up_left,
                  label: t.main.quote,
                  // 本菜单所有动作一律 "先关菜单、再执行"。
                  // 反过来（先执行再关）时，onClose 里的 Navigator.pop() 会把
                  // 动作刚 push 上去的路由弹掉 —— 真机实测：点「转发」，
                  // SendToPage 被自己的 onClose 反手关掉，菜单反而留在原地，
                  // 表现为"转发按钮完全没反应"。不 push 路由的动作（复制/引用等）
                  // 顺序无所谓，统一成同一种写法，避免以后新增动作再踩。
                  onTap: () {
                    HapticFeedback.lightImpact();
                    widget.onClose?.call();
                    widget.onReply();
                  },
                ),
                _buildActionButton(
                  context: context,
                  icon: CupertinoIcons.doc_on_doc,
                  label: t.common.buttonCopy,
                  onTap: () {
                    HapticFeedback.lightImpact();
                    widget.onClose?.call();
                    widget.onCopy();
                  },
                ),
                _buildActionButton(
                  context: context,
                  icon: CupertinoIcons.arrow_up_right,
                  label: t.chat.forward,
                  onTap: () {
                    HapticFeedback.lightImpact();
                    widget.onClose?.call();
                    widget.onForward();
                  },
                ),
                if (widget.onCollect != null)
                  _buildActionButton(
                    context: context,
                    icon: CupertinoIcons.bookmark_fill,
                    label: t.main.favorites,
                    onTap: () {
                      HapticFeedback.lightImpact();
                      widget.onClose?.call();
                      widget.onCollect!();
                    },
                  ),
                // 多选入口（chat_multi_select_v1）：ChatPage 仅在 flag 开启
                // 且消息可选时传入回调；null = 完全不渲染（零 UI 变化）。
                if (widget.onMultiSelect != null)
                  _buildActionButton(
                    context: context,
                    icon: CupertinoIcons.checkmark_circle,
                    label: t.chat.multiSelect,
                    onTap: () {
                      HapticFeedback.lightImpact();
                      // 与其他动作一致：先关菜单、再进入多选（见上方顺序注释）。
                      widget.onClose?.call();
                      widget.onMultiSelect!();
                    },
                  ),
              ],
            ),

          // 第二行操作：保存和发送者操作
          AppSpacing.verticalSmall,
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              // 保存按钮（适用于图片、文件、视频、语音）
              if (!widget.e2eeFailed && widget.onSave != null)
                _buildActionButton(
                  context: context,
                  icon: CupertinoIcons.arrow_down_to_line,
                  label: t.common.buttonSave,
                  onTap: () {
                    HapticFeedback.lightImpact();
                    widget.onClose?.call();
                    widget.onSave!();
                  },
                ),

              // 发送者可见的操作
              if (widget.isSentByMe) ...[
                // 重试按钮（仅发送失败的消息）
                if (!widget.e2eeFailed && widget.onRetry != null)
                  _buildActionButton(
                    context: context,
                    icon: CupertinoIcons.arrow_clockwise,
                    label: t.common.buttonRetry,
                    onTap: () {
                      HapticFeedback.lightImpact();
                      widget.onClose?.call();
                      widget.onRetry!();
                    },
                  ),
                // 编辑按钮（仅文本消息且发送后2分钟内）
                if (!widget.e2eeFailed && widget.canEdit)
                  _buildActionButton(
                    context: context,
                    icon: CupertinoIcons.pencil,
                    label: t.common.edit,
                    onTap: () {
                      HapticFeedback.lightImpact();
                      widget.onClose?.call();
                      widget.onEdit();
                    },
                  ),
                // 撤回按钮（发送者专有）
                if (_confirmedOutgoing && widget.onRevoke != null)
                  _buildActionButton(
                    context: context,
                    icon: CupertinoIcons.square_stack,
                    label: t.chat.revoke,
                    onTap: () {
                      HapticFeedback.lightImpact();
                      widget.onClose?.call();
                      widget.onRevoke!();
                    },
                  ),
                // 删除按钮（发送者：可选择删除所有人或仅自己）
                _buildActionButton(
                  context: context,
                  icon: CupertinoIcons.delete,
                  label: t.common.buttonDelete,
                  onTap: () {
                    HapticFeedback.lightImpact();
                    _showDeleteConfirmation(context);
                  },
                  isDestructive: true,
                ),
              ] else ...[
                // 接收者：举报此条消息（合规入口）
                _buildActionButton(
                  context: context,
                  icon: CupertinoIcons.flag,
                  label: t.complaint.complaint,
                  onTap: () {
                    HapticFeedback.lightImpact();
                    _showReportDialog(context);
                  },
                  isDestructive: true,
                ),
                // 接收者只允许本地删除。
                _buildActionButton(
                  context: context,
                  icon: CupertinoIcons.delete,
                  label: t.common.deleteForMe,
                  onTap: () {
                    HapticFeedback.lightImpact();
                    widget.onClose?.call();
                    widget.onDelete();
                  },
                  isDestructive: true,
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }

  /// 构建操作按钮
  Widget _buildActionButton({
    required BuildContext context,
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    bool isDestructive = false,
  }) {
    final destructiveColor = AppColors.getIosRed(Theme.of(context).brightness);
    final primaryColor = Theme.of(context).colorScheme.primary;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          HapticFeedback.mediumImpact();
          onTap();
        },
        child: ConstrainedBox(
          constraints: const BoxConstraints(minWidth: 44, minHeight: 44),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: isDestructive
                        ? destructiveColor.withValues(alpha: 0.1)
                        : primaryColor.withValues(alpha: 0.1),
                    borderRadius: AppRadius.borderRadiusMedium,
                    border: Border.all(
                      color: isDestructive
                          ? destructiveColor.withValues(alpha: 0.2)
                          : primaryColor.withValues(alpha: 0.2),
                      width: 1,
                    ),
                  ),
                  child: Icon(
                    icon,
                    color: isDestructive ? destructiveColor : primaryColor,
                    size: 20,
                  ),
                ),
                const SizedBox(height: 6),
                // 换行优先于省略号（与 conversation/right_button 同一准则）：
                // 德语等长文案或大字号下，两行承接比截断更可读；
                // 面板高度随内容自适应，不会溢出。
                Text(
                  label,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: FontSizeType.caption2.size,
                    color: isDestructive
                        ? destructiveColor
                        : Theme.of(context).colorScheme.onSurface,
                    fontWeight: FontWeight.w500,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// 举报此条消息（R-01 一等消息举报）：target_type='message'，
  /// 携带消息表面/scope/结构化证据；服务端核验消息存在性、举报人
  /// 可见性与 scope 一致性。E2EE 消息必须经举报人明确同意后才提交
  /// 明文摘录，拒绝时仅提交哈希与上下文元数据。
  void _showReportDialog(BuildContext context) {
    final t = context.t;
    GroupDialogs.actionSheet(
      context,
      title: t.complaint.complaint,
      actions: [
        (
          label: t.complaintReason.spam,
          destructive: false,
          onPressed: () => _submitReport('spam'),
        ),
        (
          label: t.complaintReason.harassment,
          destructive: false,
          onPressed: () => _submitReport('harassment'),
        ),
        (
          label: t.complaintReason.inappropriate,
          destructive: false,
          onPressed: () => _submitReport('inappropriate'),
        ),
        (
          label: t.complaintReason.other,
          destructive: false,
          onPressed: () => _submitReport('other'),
        ),
      ],
    );
  }

  /// 该消息是否为端到端加密（metadata.e2ee 信封存在即视为加密）。
  bool get _isE2EE {
    final v = widget.message.metadata?['e2ee'];
    if (v == null) return false;
    if (v is Map) return v.isNotEmpty;
    if (v is String) return v.trim().isNotEmpty;
    return false;
  }

  /// 提取最小明文摘录：仅文本类消息有摘录，非文本（图片/语音等）
  /// 消息不提交内容。
  String _messageExcerpt() {
    final msg = widget.message;
    if (msg is TextMessage) {
      return msg.text.trim();
    }
    return '';
  }

  Future<void> _submitReport(String reason) async {
    if (_isE2EE) {
      await _confirmE2eeEvidence(reason);
      return;
    }
    await _submitMessageReport(reason, excerpt: _messageExcerpt());
  }

  /// E2EE 同意门：举报人明确选择是否随工单披露明文摘录。
  Future<void> _confirmE2eeEvidence(String reason) async {
    final t = context.t;
    await showCupertinoDialog<void>(
      context: context,
      builder: (BuildContext ctx) {
        return CupertinoAlertDialog(
          title: Text(t.complaint.e2eeConsentTitle),
          content: Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(t.complaint.e2eeConsentBody),
          ),
          actions: [
            CupertinoDialogAction(
              onPressed: () {
                Navigator.of(ctx).pop();
                // 明确同意：提交最小明文摘录 + 同意标记
                _submitMessageReport(
                  reason,
                  excerpt: _messageExcerpt(),
                  consent: true,
                );
              },
              child: Text(t.complaint.e2eeConsentSubmit),
            ),
            CupertinoDialogAction(
              onPressed: () {
                Navigator.of(ctx).pop();
                // 拒绝披露：仅举报（哈希/元数据），不携带明文
                _submitMessageReport(reason, excerpt: '');
              },
              child: Text(t.complaint.e2eeConsentDecline),
            ),
            CupertinoDialogAction(
              isDestructiveAction: false,
              onPressed: () => Navigator.of(ctx).pop(),
              child: Text(t.common.buttonCancel),
            ),
          ],
        );
      },
    );
  }

  Future<void> _submitMessageReport(
    String reason, {
    required String excerpt,
    bool consent = false,
  }) async {
    final t = context.t;
    final meta = widget.message.metadata;
    final (ok, serverMsg) = await ReportApi().createMessage(
      chatType: widget.reportChatType,
      targetId: widget.message.id,
      scopeId: widget.reportScopeId,
      reason: reason,
      excerpt: excerpt,
      consent: consent,
      clientMsgId: widget.message.id,
      msgType: meta?['msg_type'] is String ? meta!['msg_type'] as String : '',
      sentAt: widget.message.createdAt?.millisecondsSinceEpoch ?? 0,
    );
    if (ok) {
      AppLoading.showSuccess(t.common.complaintSuccess);
    } else {
      AppLoading.showError(
        ReportApi.friendlyError(serverMsg, t.common.complaintFailed),
      );
    }
    widget.onClose?.call();
  }

  bool get _confirmedOutgoing =>
      widget.isSentByMe &&
      !widget.e2eeFailed &&
      const {
        MessageStatus.sent,
        MessageStatus.delivered,
        MessageStatus.seen,
      }.contains(widget.message.status);

  /// 显示删除确认对话框
  void _showDeleteConfirmation(BuildContext context) {
    final t = context.t;
    final deleteForEveryone = widget.onDeleteForEveryone;
    if (_confirmedOutgoing && deleteForEveryone != null) {
      showCupertinoDialog<void>(
        context: context,
        builder: (BuildContext context) {
          return CupertinoAlertDialog(
            title: Text(t.common.buttonDelete),
            content: Material(
              type: MaterialType.transparency,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ListTile(
                    leading: const Icon(CupertinoIcons.person),
                    title: Text(t.common.deleteForMe),
                    subtitle: Text(t.common.chatDeleteOnlyLocal),
                    onTap: () {
                      Navigator.of(context).pop();
                      widget.onDelete();
                      widget.onClose?.call();
                    },
                  ),
                  const Divider(),
                  ListTile(
                    leading: Icon(
                      CupertinoIcons.group,
                      color: AppColors.iosRed,
                    ),
                    title: Text(t.common.deleteForEveryone),
                    subtitle: Text(t.common.chatDeleteAll),
                    onTap: () {
                      Navigator.of(context).pop();
                      deleteForEveryone();
                      widget.onClose?.call();
                    },
                  ),
                ],
              ),
            ),
            actions: [
              CupertinoButton(
                padding: EdgeInsets.zero,
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: Text(t.common.buttonCancel),
              ),
            ],
          );
        },
      );
    } else {
      // 未确认发送或无全员删除能力时，只允许明确的本地删除。
      showCupertinoDialog<void>(
        context: context,
        builder: (BuildContext context) {
          return CupertinoAlertDialog(
            title: Text(t.common.buttonDelete),
            content: Text(t.common.chatDeleteConfirm),
            actions: [
              CupertinoButton(
                padding: EdgeInsets.zero,
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: Text(t.common.buttonCancel),
              ),
              CupertinoButton(
                padding: EdgeInsets.zero,
                onPressed: () {
                  Navigator.of(context).pop();
                  widget.onDelete();
                  widget.onClose?.call();
                },
                child: Text(
                  t.common.deleteForMe,
                  style: TextStyle(
                    color: AppColors.getIosRed(Theme.of(context).brightness),
                  ),
                ),
              ),
            ],
          );
        },
      );
    }
  }
}

/// 显示消息操作菜单的工具函数
void showMessageActionMenu({
  required BuildContext context,
  required Message message,
  required bool isSentByMe,
  required VoidCallback onReply,
  required VoidCallback onCopy,
  required VoidCallback onEdit,
  required VoidCallback onDelete,
  required VoidCallback onForward,
  required void Function(String) onReaction,
  VoidCallback? onRevoke, // 新增：撤回回调
  VoidCallback? onSave, // 新增：保存回调
  VoidCallback? onCollect, // 新增：收藏回调
  VoidCallback? onDeleteForEveryone, // 新增：删除所有人的消息
  VoidCallback? onRetry, // 新增：重试回调
  VoidCallback? onMultiSelect, // 多选模式入口（chat_multi_select_v1）
  bool canEdit = false,
  String reportChatType = 'c2c',
  String reportScopeId = '',
  bool e2eeFailed = false,
}) {
  showCupertinoModalPopup<void>(
    context: context,
    builder: (BuildContext context) {
      return Container(
        margin: AppSpacing.allRegular,
        child: MessageActionMenu(
          message: message,
          isSentByMe: isSentByMe,
          reportChatType: reportChatType,
          reportScopeId: reportScopeId,
          e2eeFailed: e2eeFailed,
          onReply: onReply,
          onCopy: onCopy,
          onEdit: onEdit,
          onDelete: onDelete,
          onForward: onForward,
          onReaction: onReaction,
          onRevoke: onRevoke,
          onSave: onSave,
          onCollect: onCollect,
          onDeleteForEveryone: onDeleteForEveryone,
          onRetry: onRetry,
          onMultiSelect: onMultiSelect,
          canEdit: canEdit,
          onClose: () => Navigator.of(context).pop(),
        ),
      );
    },
  );
}
