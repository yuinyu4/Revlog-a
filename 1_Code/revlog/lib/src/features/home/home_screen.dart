import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_theme.dart';
import '../../data/mock_repository.dart';
import '../../domain/models.dart';
import '../../shared/widgets/components.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final repo = MockRepository.instance;
    final user = repo.user;
    final stats = repo.getStats();
    final plans = repo.getPlansForDate(DateTime.now());
    final nowPlan = plans.firstWhere((p) => p.status == SessionStatus.inProgress, orElse: () => plans[2]);

    return RevScaffold(
      backgroundColor: AppColors.surface,
      child: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(AppSpacing.lg, AppSpacing.md, AppSpacing.lg, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _HomeHeader(user: user),
                    const SizedBox(height: AppSpacing.md),
                    _DdayStrip(exams: repo.exams.take(2).toList()),
                    const SizedBox(height: AppSpacing.md),
                    _NowBlockCard(plan: nowPlan, onStart: () => context.go('/session')),
                    const SizedBox(height: AppSpacing.md),
                    _TodayScheduleCard(plans: plans, onTap: () => context.go('/schedule')),
                    const SizedBox(height: AppSpacing.md),
                    _CompetitionSnapshotCard(league: repo.leagueInfo, onTap: () => context.go('/together')),
                    const SizedBox(height: AppSpacing.lg),
                    SectionHeader(title: '오늘의 다음 행동', subtitle: '기록 기반 추천'),
                    const SizedBox(height: AppSpacing.md),
                    ...repo.nextActions.map((a) => Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                      child: _NextActionCard(action: a, onTap: () => context.push('/review')),
                    )),
                    const SizedBox(height: AppSpacing.md),
                    _GoalHeatmapCard(stats: stats),
                    const SizedBox(height: 96),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HomeHeader extends StatelessWidget {
  const _HomeHeader({required this.user});
  final UserProfile user;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '안녕하세요, ${user.name}님',
                style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w900, color: AppColors.ink, height: 1.1),
              ),
              const SizedBox(height: 4),
              Text(
                '${DateTime.now().month}월 ${DateTime.now().day}일 · 오늘 계획 5블록',
                style: const TextStyle(fontSize: 12.5, color: AppColors.muted, fontWeight: FontWeight.w500),
              ),
            ],
          ),
        ),
        IconButton(onPressed: () => context.push('/notifications'), icon: const Icon(Icons.notifications_outlined)),
        GestureDetector(onTap: () => context.push('/settings'), child: RevAvatar(name: user.name, size: 34)),
      ],
    );
  }
}

class _DdayStrip extends StatelessWidget {
  const _DdayStrip({required this.exams});
  final List<ExamSchedule> exams;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: exams.map((exam) {
          final urgent = exam.daysLeft <= 21;
          return Padding(
            padding: const EdgeInsets.only(right: AppSpacing.sm),
            child: RevChip(
              label: 'D-${exam.daysLeft}  ${exam.title}',
              color: urgent ? AppColors.warningSoft : AppColors.primarySoft,
              textColor: urgent ? AppColors.warning : AppColors.primary,
              borderColor: urgent ? const Color(0xFFFBD9BC) : AppColors.primaryBorder,
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _NowBlockCard extends StatelessWidget {
  const _NowBlockCard({required this.plan, required this.onStart});
  final StudyPlan plan;
  final VoidCallback onStart;

  @override
  Widget build(BuildContext context) {
    final end = plan.startsAt.add(Duration(minutes: plan.plannedMinutes));
    return RevCard(
      borderRadius: AppRadius.cardLargeBR,
      padding: const EdgeInsets.all(15),
      child: Column(
        children: [
          Row(
            children: const [
              Text('지금 이 시간', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 0.4, color: AppColors.muted)),
              Spacer(),
              LiveDot(color: AppColors.primary, size: 6),
              SizedBox(width: 5),
              Text('진행 중', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: AppColors.primary)),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              SizedBox(
                width: 52,
                child: Text(
                  '${_formatTime(plan.startsAt)}\n${_formatTime(end)}',
                  style: const TextStyle(fontSize: 13, height: 1.35, fontWeight: FontWeight.w800, color: AppColors.graphite),
                ),
              ),
              Container(width: 3, height: 52, decoration: BoxDecoration(color: AppColors.primary, borderRadius: AppRadius.chipBR)),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(plan.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w900, color: AppColors.ink)),
                    const SizedBox(height: 2),
                    Text('계획 ${plan.plannedMinutes}분 · 약점 단원', style: const TextStyle(fontSize: 12, color: AppColors.muted)),
                  ],
                ),
              ),
              ElevatedButton(
                onPressed: onStart,
                style: ElevatedButton.styleFrom(minimumSize: const Size(0, 42), padding: const EdgeInsets.symmetric(horizontal: 14), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
                child: const Text('세션 시작', style: TextStyle(fontSize: 12.5)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TodayScheduleCard extends StatelessWidget {
  const _TodayScheduleCard({required this.plans, required this.onTap});
  final List<StudyPlan> plans;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final done = plans.where((p) => p.status == SessionStatus.completed).length;
    final remaining = plans.where((p) => p.status != SessionStatus.completed && p.status != SessionStatus.skipped).length;
    return RevCard(
      onTap: onTap,
      borderRadius: AppRadius.cardLargeBR,
      padding: const EdgeInsets.all(15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text('오늘의 일정', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w900, color: AppColors.ink)),
              const Spacer(),
              RevChip(label: '완료 $done', color: AppColors.successSoft, textColor: AppColors.success, small: true),
              const SizedBox(width: 5),
              RevChip(label: '남음 $remaining', color: AppColors.primarySoft, textColor: AppColors.primary, small: true),
              const SizedBox(width: 4),
              const Icon(Icons.chevron_right_rounded, color: Color(0xFFC2C8D4), size: 20),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          ...plans.map((p) => _ScheduleRow(plan: p)),
        ],
      ),
    );
  }
}

class _ScheduleRow extends StatelessWidget {
  const _ScheduleRow({required this.plan});
  final StudyPlan plan;

  @override
  Widget build(BuildContext context) {
    final done = plan.status == SessionStatus.completed;
    final inProgress = plan.status == SessionStatus.inProgress;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          SizedBox(width: 40, child: Text(_formatTime(plan.startsAt), style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: done ? AppColors.subtle : AppColors.graphite))),
          const SizedBox(width: 8),
          if (done)
            const Icon(Icons.check_circle_rounded, size: 16, color: AppColors.success)
          else if (inProgress)
            const LiveDot(color: AppColors.primary, size: 10)
          else
            Container(width: 10, height: 10, decoration: BoxDecoration(color: plan.subjectColor.withValues(alpha: 0.9), shape: BoxShape.circle)),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              plan.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: done ? AppColors.subtle : AppColors.ink,
                decoration: done ? TextDecoration.lineThrough : null,
                decorationColor: AppColors.subtle,
              ),
            ),
          ),
          if (inProgress) ...[
            const SizedBox(width: 6),
            RevChip(label: '진행 중', color: AppColors.primarySoft, textColor: AppColors.primary, small: true),
          ],
        ],
      ),
    );
  }
}

class _CompetitionSnapshotCard extends StatelessWidget {
  const _CompetitionSnapshotCard({required this.league, required this.onTap});
  final LeagueInfo league;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return RevCard(
      onTap: onTap,
      borderRadius: AppRadius.cardLargeBR,
      padding: const EdgeInsets.all(15),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: [league.tier.color, league.tier.colorDeep]),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.emoji_events_rounded, color: Colors.white, size: 22),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [
                  Text('${league.tier.label} 리그 ${league.rank}위', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w900, color: AppColors.ink)),
                  const SizedBox(width: 6),
                  if (league.rankDelta != 0)
                    Text('▲${league.rankDelta}', style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w900, color: AppColors.success)),
                ]),
                const SizedBox(height: 5),
                Text(league.rank <= league.promoteCount ? '승급권 · 1위까지 ${_formatMinutes(league.gapMinutesToPromote)}만 더' : '승급까지 ${league.ranksToPromote}계단 · ${_formatMinutes(league.gapMinutesToPromote)}만 더', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.warning)),
                const SizedBox(height: 7),
                RevProgressBar(value: league.progressToPromotion, color: AppColors.warning, height: 6),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          const Icon(Icons.chevron_right_rounded, color: Color(0xFFC2C8D4)),
        ],
      ),
    );
  }
}

class _NextActionCard extends StatelessWidget {
  const _NextActionCard({required this.action, required this.onTap});
  final NextAction action;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return RevCard(
      onTap: onTap,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(action.title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: AppColors.ink)),
                const SizedBox(height: 7),
                Row(
                  children: [
                    RevChip(label: action.statusLabel, color: action.statusColor.withValues(alpha: 0.12), textColor: action.statusColor, small: true, icon: action.icon),
                    const SizedBox(width: 7),
                    Expanded(child: Text(action.detail, style: const TextStyle(fontSize: 11.5, color: AppColors.muted))),
                  ],
                ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right_rounded, color: Color(0xFFC2C8D4)),
        ],
      ),
    );
  }
}

class _GoalHeatmapCard extends StatelessWidget {
  const _GoalHeatmapCard({required this.stats});
  final StatsSummary stats;

  @override
  Widget build(BuildContext context) {
    final bars = stats.weeklyData + const [110, 150, 95, 180, 145, 205, 160];
    return RevCard(
      borderRadius: AppRadius.cardLargeBR,
      padding: const EdgeInsets.all(15),
      child: Row(
        children: [
          SizedBox(
            width: 78,
            height: 78,
            child: Stack(
              alignment: Alignment.center,
              children: [
                CircularProgressIndicator(value: stats.goalRate, strokeWidth: 8, backgroundColor: AppColors.primarySoft, valueColor: const AlwaysStoppedAnimation(AppColors.primary)),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('${(stats.goalRate * 100).round()}%', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: AppColors.ink)),
                    const Text('목표', style: TextStyle(fontSize: 9, fontWeight: FontWeight.w700, color: AppColors.subtle)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.lg),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('최근 14일', style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w800, color: AppColors.ink)),
                const SizedBox(height: 9),
                SizedBox(
                  height: 40,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: bars.take(14).map((m) {
                      final h = (m / 210).clamp(0.25, 1.0).toDouble();
                      final color = m > 170 ? AppColors.primary : m > 120 ? const Color(0xFF6E97FF) : AppColors.primaryBorder;
                      return Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(right: 3.5),
                          child: FractionallySizedBox(
                            heightFactor: h,
                            alignment: Alignment.bottomCenter,
                            child: Container(decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(3))),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

String _formatTime(DateTime date) {
  return '${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
}

String _formatMinutes(int minutes) {
  final h = minutes ~/ 60;
  final m = minutes % 60;
  return h > 0 ? '${h}h ${m}m' : '${m}m';
}