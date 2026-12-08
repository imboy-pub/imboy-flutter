import 'package:imboy/component/ui/resource_page_layout.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:imboy/component/helper/app_clock.dart';
import 'package:imboy/component/helper/boundary_refresh.dart';
import 'package:imboy/component/helper/datetime.dart';
import 'package:imboy/component/ui/app_loading.dart';
import 'package:imboy/component/ui/cell_pressable.dart';
import 'package:imboy/component/ui/common_bar.dart';
import 'package:imboy/component/ui/nodata_view.dart';
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/page/group/task/group_task_form.dart';
import 'package:imboy/service/group_task_service.dart';
import 'package:imboy/store/repository/group_member_repo_sqlite.dart';
import 'package:imboy/theme/default/app_colors.dart';
import 'package:imboy/theme/default/app_spacing.dart';
import 'package:imboy/theme/default/font_types.dart';

/// 群作业/任务页面
class GroupTaskPage extends ConsumerStatefulWidget {
  final String groupId;

  /// 从聊天 + 面板"任务"直达时为 true：进入后自动弹出创建表单（≤2 步）
  final bool autoCreate;

  const GroupTaskPage({
    super.key,
    required this.groupId,
    this.autoCreate = false,
  });

  @override
  ConsumerState<GroupTaskPage> createState() => _GroupTaskPageState();
}

class _GroupTaskPageState extends ConsumerState<GroupTaskPage>
    with BoundaryRefreshLifecycle<GroupTaskPage> {
  List<Map<String, dynamic>> _tasks = [];
  bool _isLoading = true;
  Object? _error;
  int _currentFilter = 0; // 0: 全部, 1: 待完成, 2: 已完成

  /// 发布人显示名（alias 优先，nickname 兜底），key 为 creator_id。
  /// 本地群成员缓存缺失或查询失败时留空，meta 行退化为只显示时间。
  Map<String, String> _creatorNames = {};

  @override
  void initState() {
    super.initState();
    _loadTasks();
    if (widget.autoCreate) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _createTask();
      });
    }
  }

  Future<void> _loadTasks() async {
    if (!mounted) return;
    setState(() {
      _isLoading = true;
      _error = null;
    });

    // group_task.status 枚举：1待完成 2进行中 3已截止（foundation 迁移列注释）。
    // 原先「已完成」筛选发的是 status=2，而 2 是**进行中**——筛出来的根本不是
    // 已结束的作业。这里按真实枚举对齐：能收作业的是 1，收完了的是 3。
    int? status;
    if (_currentFilter == 1) {
      status = 1; // 待完成
    } else if (_currentFilter == 2) {
      status = 3; // 已截止
    }

    try {
      final tasks = await GroupTaskService.to.getTasks(
        groupId: widget.groupId,
        status: status,
      );

      if (mounted) {
        setState(() {
          _tasks = tasks;
          _isLoading = false;
        });
        await _resolveCreatorNames(tasks);
      }
    } on Exception catch (e) {
      if (mounted) {
        setState(() {
          _error = e;
          _isLoading = false;
        });
      }
    }
  }

  /// 解析列表中发布人的群内显示名（alias 优先，nickname 兜底，
  /// 与 group_member_page 的显示惯例一致）。查询失败静默降级。
  Future<void> _resolveCreatorNames(List<Map<String, dynamic>> tasks) async {
    final names = <String, String>{};
    for (final task in tasks) {
      final creatorId = _toText(task['creator_id']);
      if (creatorId.isEmpty || names.containsKey(creatorId)) continue;
      String name = '';
      try {
        final member = await GroupMemberRepo().findByUserId(
          widget.groupId,
          creatorId,
        );
        final alias = member?.alias.trim() ?? '';
        final nickname = member?.nickname.trim() ?? '';
        name = alias.isNotEmpty ? alias : nickname;
      } catch (_) {
        // 本地库未就绪（如 widget 测试环境）：不阻塞列表渲染
      }
      names[creatorId] = name;
    }
    if (mounted) {
      setState(() => _creatorNames = names);
    }
  }

  /// G-07：创建请求级 in-flight 防重——提交开始置忙、finally 释放；
  /// 在途时重复触发直接忽略（防弱网重试/双击造成重复任务）。仅覆盖
  /// 同一 UI 会话；跨端根治依赖服务端 requestId 幂等受理（后端依赖）。
  bool _creatingTask = false;

  Future<void> _createTask() async {
    if (_creatingTask) return;
    _creatingTask = true;
    try {
      final t = context.t;
      final form = await showGroupTaskFormDialog(
        context,
        dialogTitle: t.groupTask.createTask,
      );

      if (form == null || !mounted) return;
      final task = await GroupTaskService.to.createTask(
        groupId: widget.groupId,
        title: form.title,
        description: form.description,
      );
      if (!mounted) return;
      if (task != null) {
        _loadTasks();
        if (task['message_status'] == 'failed') {
          AppLoading.showError(t.common.sendFailed);
        }
      } else {
        AppLoading.showError(t.common.tipFailed);
      }
    } finally {
      _creatingTask = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;

    return Scaffold(
      appBar: GlassAppBar(
        title: t.groupTask.title,
        automaticallyImplyLeading: true,
        rightDMActions: [
          IconButton(
            key: const Key('create_task_fab'),
            icon: const Icon(CupertinoIcons.add, size: 22),
            onPressed: _createTask,
            tooltip: t.groupTask.createTask,
          ),
        ],
      ),
      body: ResourcePageLayout(
        child: Column(
          children: [
            _buildFilterTabs(),
            Expanded(child: _buildBody()),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterTabs() {
    final t = context.t;
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.regular,
        vertical: AppSpacing.small,
      ),
      child: SizedBox(
        width: double.infinity,
        child: CupertinoSlidingSegmentedControl<int>(
          groupValue: _currentFilter,
          thumbColor: Theme.of(context).colorScheme.surface,
          padding: const EdgeInsets.all(3),
          children: {
            // Key 供 widget 测试定位分段，避免断言 i18n 文案（10 语言易漂移）。
            0: _segmentLabel(
              t.groupTask.all,
              _currentFilter == 0,
              key: const Key('filter_tab_all'),
            ),
            1: _segmentLabel(
              t.groupTask.pending,
              _currentFilter == 1,
              key: const Key('filter_tab_todo'),
            ),
            2: _segmentLabel(
              t.groupTask.completed,
              _currentFilter == 2,
              key: const Key('filter_tab_done'),
            ),
          },
          onValueChanged: (v) {
            if (v != null && v != _currentFilter) {
              setState(() => _currentFilter = v);
              _loadTasks();
            }
          },
        ),
      ),
    );
  }

  /// 分段控件标签
  Widget _segmentLabel(String text, bool selected, {Key? key}) {
    return Padding(
      key: key,
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Text(
        text,
        style: context.textStyle(
          FontSizeType.footnote,
          fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
          color: selected
              ? AppColors.getIosBlue(Theme.of(context).brightness)
              : Theme.of(context).colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }

  /// R20-4：deadline 是否已过（秒合同，appClock 即时取值）。
  /// deadline 缺失（null/0）视为无截止，恒未过期。
  bool _taskDeadlinePassed(int? deadlineSec) {
    final deadline = deadlineSec ?? 0;
    if (deadline <= 0) return false;
    return deadline <= appClock.nowMs() ~/ 1000;
  }

  /// R20-B：下一有效边界——最近的未来 deadline（文案"X 天后截止→已过期"
  /// 翻转点）或 deadline−86400s（颜色进入 24h 橙色档），无则本地午夜。
  /// 触发即 setState 重算可见行；resume/zone 变化由 mixin 兜底。
  void _scheduleNextDeadlineBoundary() {
    final now = DateTime.now();
    final midnight = nextLocalMidnight(now);
    scheduleBoundaryAt(
      nextBoundary([
        for (final task in _tasks)
          if (task['deadline'] is int && (task['deadline'] as int) > 0) ...[
            DateTime.fromMillisecondsSinceEpoch(
              (task['deadline'] as int) * 1000,
            ),
            DateTime.fromMillisecondsSinceEpoch(
              ((task['deadline'] as int) - 86400) * 1000,
            ),
          ],
        midnight,
      ], now),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(child: CupertinoActivityIndicator());
    }

    if (_error != null) {
      return NoDataView(
        key: const Key('group_task_error'),
        text: t.common.loadError,
        icon: CupertinoIcons.exclamationmark_circle,
        onTop: _loadTasks,
      );
    }

    if (_tasks.isEmpty) {
      // 空态仅引导，不显示"重试"（避免空态/失败态混淆）
      return NoDataView(
        key: const Key('group_task_empty'),
        text: t.groupTask.noTask,
      );
    }

    _scheduleNextDeadlineBoundary();
    return CustomScrollView(
      slivers: [
        CupertinoSliverRefreshControl(onRefresh: _loadTasks),
        SliverList(
          delegate: SliverChildBuilderDelegate((context, index) {
            final task = _tasks[index];
            return _buildTaskItem(task);
          }, childCount: _tasks.length),
        ),
      ],
    );
  }

  Widget _buildTaskItem(Map<String, dynamic> task) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final status = task['status'] ?? 0;
    // 同上：1 是待完成，不是已完成。只有 3（已截止）才画成"已结束"的样式。
    final isDone = status == 3;
    final deadline = task['deadline'] is int ? task['deadline'] as int : null;
    final taskId = _resolveTaskRouteId(task);
    final createdAt = task['created_at'] is int
        ? task['created_at'] as int
        : null;
    final myAssignment = task['my_assignment'];
    // assignment.status 枚举：2 已提交、3 已批改，都算"我已完成"
    final myStatus = myAssignment is Map ? _toInt(myAssignment['status']) : 0;
    final submittedAt =
        myAssignment is Map && myAssignment['submitted_at'] is int
        ? myAssignment['submitted_at'] as int
        : null;
    final creatorName = _creatorNames[_toText(task['creator_id'])] ?? '';

    return CellPressable(
      onTap: () async {
        if (taskId.isEmpty) {
          AppLoading.showToast(t.groupTask.taskIdMissing);
          return;
        }
        final encodedId = Uri.encodeComponent(taskId);
        await context.push('/group/${widget.groupId}/task/$encodedId');
        if (mounted) {
          _loadTasks();
        }
      },
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.regular),
        decoration: BoxDecoration(
          color: isDark
              ? AppColors.darkSurfaceGroupedTertiary
              : AppColors.lightSurface,
          border: Border(
            bottom: BorderSide(
              color: AppColors.getIosSeparator(Theme.of(context).brightness)
                  .withValues(alpha: 0.3),
              width: 0.5,
            ),
          ),
        ),
        child: Row(
          children: [
            // 完成状态勾选（iOS 风格）
            CellPressable(
              onTap: isDone
                  ? null
                  : () async {
                      final submitTaskId = _resolveTaskSubmitId(task);
                      if (submitTaskId.isEmpty) {
                        AppLoading.showToast(t.groupTask.taskIdMissingSubmit);
                        return;
                      }
                      // R20-4：提交动作前即时重验 deadline（appClock 服务器
                      // 时间估计）——后台静置跨过截止时间后勾选仍可见，
                      // 但不得再提交。
                      if (_taskDeadlinePassed(deadline)) {
                        AppLoading.showToast(t.groupTask.overdue);
                        await _loadTasks();
                        return;
                      }
                      await GroupTaskService.to.submitTask(
                        groupId: widget.groupId,
                        taskId: submitTaskId,
                      );
                      if (mounted) _loadTasks();
                    },
              child: Semantics(
                label:
                    '${isDone ? t.groupTask.completed : t.groupTask.submitTask}: '
                    '${task['title'] ?? ''}',
                selected: isDone,
                enabled: !isDone,
                child: SizedBox.square(
                  dimension: AppSpacing.xxxLarge,
                  child: Icon(
                    isDone
                        ? CupertinoIcons.checkmark_seal_fill
                        : CupertinoIcons.checkmark_seal,
                    size: 26,
                    color: isDone
                        ? AppColors.getIosGreen(Theme.of(context).brightness)
                        : AppColors.iosGray3,
                  ),
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.medium),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    task['title'] as String? ?? '',
                    style: context
                        .textStyle(
                          FontSizeType.body,
                          fontWeight: FontWeight.w600,
                          color: isDone
                              ? AppColors.iosGray
                              : (isDark
                                    ? AppColors.darkTextPrimary
                                    : AppColors.lightTextPrimary),
                        )
                        .copyWith(
                          decoration: isDone
                              ? TextDecoration.lineThrough
                              : null,
                        ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (task['description'] != null) ...[
                    const SizedBox(height: AppSpacing.tiny),
                    Text(
                      task['description'] as String,
                      style: context.textStyle(
                        FontSizeType.footnote,
                        color: AppColors.iosGray,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                  // 发布人 · 发布时间 meta 行（发布人解析失败时只显示时间）
                  if (creatorName.isNotEmpty ||
                      (createdAt != null && createdAt > 0)) ...[
                    const SizedBox(height: AppSpacing.tiny),
                    Text(
                      _publishedMeta(creatorName, createdAt),
                      style: context.textStyle(
                        FontSizeType.caption2,
                        color: AppColors.iosGray,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                  if (deadline != null) ...[
                    const SizedBox(height: AppSpacing.tiny),
                    Row(
                      children: [
                        Icon(
                          CupertinoIcons.clock,
                          size: 14,
                          color: _getDeadlineColor(context, deadline),
                        ),
                        const SizedBox(width: 4),
                        Flexible(
                          child: Text(
                            _formatDeadline(deadline),
                            style: context.textStyle(
                              FontSizeType.caption2,
                              color: _getDeadlineColor(context, deadline),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                  // 我已提交（含已批改）→ 显示完成时间
                  if (myStatus >= 2 &&
                      submittedAt != null &&
                      submittedAt > 0) ...[
                    const SizedBox(height: AppSpacing.tiny),
                    Row(
                      children: [
                        Icon(
                          CupertinoIcons.checkmark_circle_fill,
                          size: 14,
                          color: AppColors.getIosGreen(
                            Theme.of(context).brightness,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Flexible(
                          child: Text(
                            t.groupTask.completedAt(
                              time: DateTimeHelper.lastTimeFmt(
                                submittedAt * 1000,
                              ),
                            ),
                            style: context.textStyle(
                              FontSizeType.caption2,
                              color: AppColors.getIosGreen(
                                Theme.of(context).brightness,
                              ),
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
            const Icon(
              CupertinoIcons.chevron_right,
              size: 14,
              color: AppColors.iosGray3,
            ),
          ],
        ),
      ),
    );
  }

  Color _getDeadlineColor(BuildContext context, int deadline) {
    final now = appClock.nowMs() ~/ 1000;
    if (deadline < now) {
      return AppColors.getIosRed(Theme.of(context).brightness);
    } else if (deadline < now + 86400) {
      return AppColors.iosOrange;
    }
    return Theme.of(context).colorScheme.onSurfaceVariant;
  }

  String _formatDeadline(int deadline) {
    final dt = DateTime.fromMillisecondsSinceEpoch(deadline * 1000);
    // R20-4：相对文案的参考时刻即时重取（appClock，不缓存 build 旧值）。
    final now = appClock.nowDateTime();
    final diff = dt.difference(now);

    if (diff.isNegative) {
      return t.groupTask.overdue;
    } else if (diff.inDays > 0) {
      return t.groupTask.daysLeft(days: diff.inDays);
    } else if (diff.inHours > 0) {
      return t.groupTask.hoursLeft(hours: diff.inHours);
    } else {
      return t.groupTask.dueSoon;
    }
  }

  String _toText(dynamic value) {
    if (value == null) return '';
    return value.toString().trim();
  }

  int _toInt(dynamic value) {
    if (value is int) return value;
    if (value is String) return int.tryParse(value) ?? 0;
    return 0;
  }

  /// 发布人 · 发布时间 meta 行；发布人缺失时只显示时间，两者都缺则空串。
  String _publishedMeta(String name, int? createdAt) {
    final parts = <String>[
      if (name.isNotEmpty) name,
      if (createdAt != null && createdAt > 0)
        t.groupTask.publishedAt(
          time: DateTimeHelper.lastTimeFmt(createdAt * 1000),
        ),
    ];
    return parts.join(' · ');
  }

  String _resolveTaskRouteId(Map<String, dynamic> task) {
    final taskId = _toText(task['id']);
    if (taskId.isNotEmpty) {
      return taskId;
    }
    return _toText(task['task_id']);
  }

  String _resolveTaskSubmitId(Map<String, dynamic> task) {
    final taskId = _toText(task['task_id']);
    if (taskId.isNotEmpty) {
      return taskId;
    }
    return _toText(task['id']);
  }
}
