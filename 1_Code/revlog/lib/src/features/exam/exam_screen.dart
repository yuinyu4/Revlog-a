import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_theme.dart';
import '../../data/mock_repository.dart';
import '../../domain/models.dart';
import '../../shared/widgets/components.dart';

class ExamScreen extends StatelessWidget {
  const ExamScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final repo = MockRepository.instance;
    final exams = repo.exams;

    if (exams.isEmpty) {
      return RevScaffold(
        appBar: AppBar(title: const Text('시험')),
        child: const RevEmptyState(icon: Icons.assignment_rounded, title: '등록된 시험 일정이 없습니다.'),
      );
    }

    final primary = exams.first;
    final units = [...primary.units]..sort((a, b) => a.masteryPct.compareTo(b.masteryPct));

    return RevScaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        title: const Text('시험'),
        actions: [IconButton(icon: const Icon(Icons.add_rounded), onPressed: () {})],
      ),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(AppSpacing.lg, AppSpacing.md, AppSpacing.lg, 96),
        children: [
          _DdayHero(exam: primary),
          const SizedBox(height: AppSpacing.xl),
          SectionHeader(title: '단원 약점 자동 산정', subtitle: '위험도 낮은 완성도부터 정렬'),
          const SizedBox(height: AppSpacing.md),
          ...units.map((unit) => Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
            child: _ExamUnitCard(unit: unit),
          )),
          const SizedBox(height: AppSpacing.lg),
          ElevatedButton.icon(
            onPressed: () => context.go('/session'),
            icon: const Icon(Icons.play_arrow_rounded),
            label: Text(primary.ctaLabel),
          ),
          const SizedBox(height: AppSpacing.xl),
          SectionHeader(title: '다가오는 시험'),
          const SizedBox(height: AppSpacing.md),
          ...exams.skip(1).map((e) => Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
            child: _UpcomingExamCard(exam: e),
          )),
        ],
      ),
    );
  }
}

class _DdayHero extends StatelessWidget {
  const _DdayHero({required this.exam});
  final ExamSchedule exam;

  @override
  Widget build(BuildContext context) {
    return RevHeroCard(
      color: AppColors.darkHero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              RevChip(label: exam.riskLabel, color: exam.riskColor.withValues(alpha: 0.16), textColor: exam.riskColor, icon: Icons.warning_amber_rounded),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                decoration: BoxDecoration(color: AppColors.warningSoft, borderRadius: AppRadius.chipBR),
                child: Text('D-${exam.daysLeft}', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: AppColors.warning)),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(exam.title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: Colors.white)),
          const SizedBox(height: 5),
          Text(exam.subject, style: const TextStyle(fontSize: 13, color: Colors.white70, fontWeight: FontWeight.w600)),
          const SizedBox(height: AppSpacing.lg),
          const Divider(color: Colors.white24, height: 1),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              const Icon(Icons.calendar_today_rounded, size: 14, color: Colors.white70),
              const SizedBox(width: 6),
              Text(_formatKoreanFullDate(exam.date), style: const TextStyle(fontSize: 13, color: Colors.white70)),
            ],
          ),
        ],
      ),
    );
  }
}

class _ExamUnitCard extends StatelessWidget {
  const _ExamUnitCard({required this.unit});
  final ExamUnit unit;

  @override
  Widget build(BuildContext context) {
    return RevCard(
      borderColor: unit.statusColor.withValues(alpha: 0.28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Text(unit.name, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w900, color: AppColors.ink))),
              RevChip(label: unit.statusLabel, color: unit.statusColor.withValues(alpha: 0.12), textColor: unit.statusColor, small: true),
              const SizedBox(width: AppSpacing.sm),
              Text('${unit.masteryPct}%', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: unit.statusColor)),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          RevProgressBar(value: unit.masteryPct / 100, color: unit.statusColor, height: 7),
          const SizedBox(height: AppSpacing.sm),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.insights_rounded, size: 15, color: unit.statusColor),
              const SizedBox(width: 6),
              Expanded(child: Text(unit.evidence, style: const TextStyle(fontSize: 12, color: AppColors.muted, height: 1.45))),
            ],
          ),
        ],
      ),
    );
  }
}

class _UpcomingExamCard extends StatelessWidget {
  const _UpcomingExamCard({required this.exam});
  final ExamSchedule exam;

  @override
  Widget build(BuildContext context) {
    return RevCard(
      onTap: () {},
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(color: exam.riskColor.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(14)),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('D-', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800, color: exam.riskColor)),
                Text('${exam.daysLeft}', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: exam.riskColor, height: 1)),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(exam.title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: AppColors.ink)),
                const SizedBox(height: 3),
                Text(_formatKoreanShortDate(exam.date), style: const TextStyle(fontSize: 12, color: AppColors.muted)),
              ],
            ),
          ),
          RevChip(label: exam.riskLabel, color: exam.riskColor.withValues(alpha: 0.1), textColor: exam.riskColor, small: true),
        ],
      ),
    );
  }
}

String _formatKoreanFullDate(DateTime date) {
  const weekdays = ['월', '화', '수', '목', '금', '토', '일'];
  final weekday = weekdays[date.weekday - 1];
  return '${date.year}년 ${date.month}월 ${date.day}일 ($weekday)';
}

String _formatKoreanShortDate(DateTime date) => '${date.month}월 ${date.day}일';