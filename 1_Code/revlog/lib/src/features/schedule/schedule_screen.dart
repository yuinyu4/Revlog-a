import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_theme.dart';
import '../../data/mock_repository.dart';
import '../../domain/models.dart';
import '../../shared/widgets/components.dart';

class ScheduleScreen extends StatefulWidget {
  const ScheduleScreen({super.key});

  @override
  State<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends State<ScheduleScreen> {
  DateTime _selectedDate = DateTime.now();
  int _mode = 0;
  final repo = MockRepository.instance;

  @override
  Widget build(BuildContext context) {
    final plans = repo.getPlansForDate(_selectedDate);
    return RevScaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        title: const Text('시간표'),
        actions: [IconButton(icon: const Icon(Icons.add_rounded), onPressed: () => _showAddPlanSheet(context))],
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(AppSpacing.lg, 0, AppSpacing.lg, AppSpacing.md),
            child: Column(
              children: [
                RevSegmentedControl(labels: const ['일', '주'], selectedIndex: _mode, onChanged: (v) => setState(() => _mode = v)),
                const SizedBox(height: AppSpacing.md),
                _WidgetHintCard(onTap: () => context.push('/lock-widget')),
              ],
            ),
          ),
          _buildWeekStrip(),
          Expanded(
            child: plans.isEmpty
                ? RevEmptyState(
                    icon: Icons.calendar_today_rounded,
                    title: '이날 일정이 없어요',
                    subtitle: '+ 버튼으로 공부 계획을 추가해보세요',
                    action: ElevatedButton(
                      onPressed: () => _showAddPlanSheet(context),
                      style: ElevatedButton.styleFrom(minimumSize: const Size(160, 44)),
                      child: const Text('계획 추가'),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(AppSpacing.lg, AppSpacing.md, AppSpacing.lg, 96),
                    itemCount: plans.length,
                    itemBuilder: (_, i) => _TimelinePlanCard(plan: plans[i], isFirst: i == 0, isLast: i == plans.length - 1),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildWeekStrip() {
    final today = DateTime.now();
    final startOfWeek = _selectedDate.subtract(Duration(days: _selectedDate.weekday - 1));
    const days = ['월', '화', '수', '목', '금', '토', '일'];

    return Container(
      color: AppColors.surface,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.sm),
            child: Row(
              children: [
                Text(_formatMonth(_selectedDate), style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: AppColors.ink)),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.chevron_left_rounded, size: 20),
                  onPressed: () => setState(() => _selectedDate = _selectedDate.subtract(const Duration(days: 7))),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(maxWidth: 32, maxHeight: 32),
                ),
                IconButton(
                  icon: const Icon(Icons.chevron_right_rounded, size: 20),
                  onPressed: () => setState(() => _selectedDate = _selectedDate.add(const Duration(days: 7))),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(maxWidth: 32, maxHeight: 32),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 72,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              itemCount: 7,
              itemBuilder: (_, i) {
                final date = startOfWeek.add(Duration(days: i));
                final isSelected = _sameDate(date, _selectedDate);
                final isToday = _sameDate(date, today);
                return GestureDetector(
                  onTap: () => setState(() => _selectedDate = date),
                  child: Container(
                    width: 44,
                    margin: const EdgeInsets.symmetric(horizontal: 3, vertical: 8),
                    decoration: BoxDecoration(
                      color: isSelected ? AppColors.primary : AppColors.white,
                      borderRadius: AppRadius.cardBR,
                      border: Border.all(color: isSelected ? AppColors.primary : AppColors.border),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(days[i], style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: isSelected ? Colors.white70 : i >= 5 ? AppColors.error : AppColors.muted)),
                        const SizedBox(height: 4),
                        Text('${date.day}', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: isSelected ? Colors.white : isToday ? AppColors.primary : AppColors.ink)),
                        if (isToday && !isSelected)
                          Container(width: 4, height: 4, decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle)),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _showAddPlanSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _AddPlanSheet(date: _selectedDate),
    );
  }
}

class _WidgetHintCard extends StatelessWidget {
  const _WidgetHintCard({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return RevCard(
      onTap: onTap,
      color: AppColors.primary,
      borderColor: AppColors.primary,
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.18), borderRadius: BorderRadius.circular(12)),
            child: const Icon(Icons.widgets_rounded, color: Colors.white, size: 20),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text('잠금화면에서 지금 블록 보기', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w900, color: Colors.white)),
                SizedBox(height: 2),
                Text('Live Activity 위젯 미리보기', style: TextStyle(fontSize: 12, color: Colors.white70)),
              ],
            ),
          ),
          const Icon(Icons.chevron_right_rounded, color: Colors.white),
        ],
      ),
    );
  }
}

class _TimelinePlanCard extends StatelessWidget {
  const _TimelinePlanCard({required this.plan, required this.isFirst, required this.isLast});
  final StudyPlan plan;
  final bool isFirst;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final isNow = plan.status == SessionStatus.inProgress;
    final isDone = plan.status == SessionStatus.completed;
    final statusColor = switch (plan.status) {
      SessionStatus.completed => AppColors.success,
      SessionStatus.inProgress => AppColors.primary,
      SessionStatus.skipped => AppColors.muted,
      SessionStatus.planned => AppColors.border,
    };
    final statusLabel = switch (plan.status) {
      SessionStatus.completed => '완료',
      SessionStatus.inProgress => '지금',
      SessionStatus.skipped => '건너뜀',
      SessionStatus.planned => '예정',
    };

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 58,
            child: Text(
              _formatTime(plan.startsAt),
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: isDone ? AppColors.subtle : AppColors.graphite),
            ),
          ),
          SizedBox(
            width: 24,
            child: Column(
              children: [
                Expanded(child: Container(width: 1, color: isFirst ? Colors.transparent : AppColors.border)),
                Container(
                  width: isNow ? 14 : 10,
                  height: isNow ? 14 : 10,
                  decoration: BoxDecoration(color: isDone ? AppColors.success : isNow ? AppColors.primary : Colors.white, shape: BoxShape.circle, border: Border.all(color: statusColor, width: 2)),
                ),
                Expanded(child: Container(width: 1, color: isLast ? Colors.transparent : AppColors.border)),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: RevCard(
                borderColor: isNow ? AppColors.primary : AppColors.border,
                color: isDone ? AppColors.white.withValues(alpha: 0.7) : AppColors.white,
                padding: const EdgeInsets.all(AppSpacing.md),
                onTap: () => context.go('/session'),
                child: Row(
                  children: [
                    Container(width: 3, height: 54, decoration: BoxDecoration(color: plan.subjectColor, borderRadius: BorderRadius.circular(2))),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(child: Text(plan.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w900, color: isDone ? AppColors.muted : AppColors.ink))),
                              RevChip(label: statusLabel, color: statusColor.withValues(alpha: 0.12), textColor: statusColor == AppColors.border ? AppColors.muted : statusColor, small: true),
                            ],
                          ),
                          const SizedBox(height: 5),
                          Row(
                            children: [
                              RevChip(label: plan.subjectName, color: plan.subjectColor.withValues(alpha: 0.1), textColor: plan.subjectColor, small: true),
                              if (plan.isExamLinked) ...[
                                const SizedBox(width: 4),
                                const RevChip(label: '시험연계', color: AppColors.errorSoft, textColor: AppColors.error, small: true, icon: Icons.warning_amber_rounded),
                              ],
                              const Spacer(),
                              Text('${plan.plannedMinutes}분', style: const TextStyle(fontSize: 11, color: AppColors.muted, fontWeight: FontWeight.w700)),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AddPlanSheet extends StatefulWidget {
  const _AddPlanSheet({required this.date});
  final DateTime date;

  @override
  State<_AddPlanSheet> createState() => _AddPlanSheetState();
}

class _AddPlanSheetState extends State<_AddPlanSheet> {
  final _titleCtrl = TextEditingController();
  Subject? _subject;

  @override
  void initState() {
    super.initState();
    _subject = MockRepository.instance.subjects.first;
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      padding: EdgeInsets.only(left: AppSpacing.lg, right: AppSpacing.lg, top: AppSpacing.lg, bottom: MediaQuery.of(context).viewInsets.bottom + AppSpacing.xl),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(child: Container(width: 36, height: 4, decoration: BoxDecoration(color: AppColors.border, borderRadius: BorderRadius.circular(2)))),
          const SizedBox(height: AppSpacing.lg),
          const Text('공부 계획 추가', style: TextStyle(fontSize: 19, fontWeight: FontWeight.w900, color: AppColors.ink)),
          const SizedBox(height: AppSpacing.lg),
          TextField(controller: _titleCtrl, decoration: const InputDecoration(hintText: '무엇을 공부할까요?')),
          const SizedBox(height: AppSpacing.md),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: MockRepository.instance.subjects.map((s) {
                final selected = _subject?.id == s.id;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: RevOutlineChip(label: s.name, color: s.color, selected: selected, onTap: () => setState(() => _subject = s)),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          ElevatedButton(onPressed: () => Navigator.pop(context), child: const Text('추가하기')),
        ],
      ),
    );
  }
}

bool _sameDate(DateTime a, DateTime b) => a.year == b.year && a.month == b.month && a.day == b.day;
String _formatMonth(DateTime date) => '${date.year}년 ${date.month}월';
String _formatTime(DateTime date) => '${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';