import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../data/mock_repository.dart';
import '../../domain/models.dart';
import '../../shared/widgets/components.dart';

class ReviewScreen extends StatefulWidget {
  const ReviewScreen({super.key});

  @override
  State<ReviewScreen> createState() => _ReviewScreenState();
}

class _ReviewScreenState extends State<ReviewScreen> {
  final repo = MockRepository.instance;
  int _index = 0;
  String _cause = '개념';
  double _mastery = 0.38;

  @override
  Widget build(BuildContext context) {
    final wrongAnswers = repo.wrongAnswers;
    final current = wrongAnswers[_index % wrongAnswers.length];
    final total = wrongAnswers.length;

    return RevScaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        title: const Text('오답 정리'),
        actions: [IconButton(icon: const Icon(Icons.add_rounded), onPressed: () {})],
      ),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(AppSpacing.lg, AppSpacing.md, AppSpacing.lg, 96),
        children: [
          _ReviewProgress(done: _index, total: total),
          const SizedBox(height: AppSpacing.lg),
          _WrongAnswerCard(
            answer: current,
            cause: _cause,
            mastery: _mastery,
            onCauseChanged: (v) => setState(() => _cause = v),
            onMasteryChanged: (v) => setState(() => _mastery = v),
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              Expanded(child: OutlinedButton(onPressed: () {}, child: const Text('보류'))),
              const SizedBox(width: AppSpacing.sm),
              Expanded(child: OutlinedButton(onPressed: () {}, child: const Text('생략'))),
              const SizedBox(width: AppSpacing.sm),
              Expanded(child: OutlinedButton(onPressed: () {}, style: OutlinedButton.styleFrom(foregroundColor: AppColors.error, side: const BorderSide(color: AppColors.error)), child: const Text('폐기'))),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          ElevatedButton.icon(
            onPressed: () => setState(() {
              _index = (_index + 1) % total;
              _cause = repo.wrongAnswers[_index].cause;
              _mastery = repo.wrongAnswers[_index].masteryPct / 100;
            }),
            icon: const Icon(Icons.arrow_forward_rounded),
            label: const Text('저장하고 다음'),
          ),
          const SizedBox(height: AppSpacing.xl),
          _ReviewQueue(tasks: repo.reviewTasks),
        ],
      ),
    );
  }
}

class _ReviewProgress extends StatelessWidget {
  const _ReviewProgress({required this.done, required this.total});
  final int done;
  final int total;

  @override
  Widget build(BuildContext context) {
    return RevCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text('정리됨 $done / $total', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: AppColors.ink)),
              const Spacer(),
              RevChip(label: '복습 큐 구성', color: AppColors.primarySoft, textColor: AppColors.primary, small: true),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          RevProgressBar(value: total == 0 ? 0 : done / total, color: AppColors.primary, height: 8),
        ],
      ),
    );
  }
}

class _WrongAnswerCard extends StatelessWidget {
  const _WrongAnswerCard({required this.answer, required this.cause, required this.mastery, required this.onCauseChanged, required this.onMasteryChanged});
  final WrongAnswer answer;
  final String cause;
  final double mastery;
  final ValueChanged<String> onCauseChanged;
  final ValueChanged<double> onMasteryChanged;

  @override
  Widget build(BuildContext context) {
    final causes = ['개념', '실수', '시간'];
    return RevCard(
      borderRadius: AppRadius.cardLargeBR,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              RevChip(label: answer.subjectName, color: answer.subjectColor.withValues(alpha: 0.12), textColor: answer.subjectColor, small: true),
              const SizedBox(width: AppSpacing.sm),
              Text(answer.problemLabel, style: const TextStyle(fontSize: 12, color: AppColors.muted, fontWeight: FontWeight.w700)),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Text(answer.unit, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: AppColors.ink)),
          const SizedBox(height: AppSpacing.xl),
          const Text('원인 태그', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w900, color: AppColors.ink)),
          const SizedBox(height: AppSpacing.sm),
          Row(
            children: causes.map((c) => Expanded(
              child: Padding(
                padding: const EdgeInsets.only(right: 6),
                child: RevOutlineChip(label: c, selected: cause == c, onTap: () => onCauseChanged(c)),
              ),
            )).toList(),
          ),
          const SizedBox(height: AppSpacing.lg),
          Row(
            children: [
              const Text('단원 완성도', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w900, color: AppColors.ink)),
              const Spacer(),
              Text('${(mastery * 100).round()}%', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: answer.subjectColor)),
            ],
          ),
          Slider(value: mastery, onChanged: onMasteryChanged, activeColor: answer.subjectColor),
          const SizedBox(height: AppSpacing.md),
          RevCard(
            color: AppColors.primarySoft,
            borderColor: AppColors.primary.withValues(alpha: 0.2),
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.psychology_rounded, color: AppColors.primary, size: 18),
                const SizedBox(width: AppSpacing.sm),
                Expanded(child: Text(answer.coachHint, style: const TextStyle(fontSize: 12.5, color: AppColors.graphite, height: 1.5, fontWeight: FontWeight.w600))),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ReviewQueue extends StatelessWidget {
  const _ReviewQueue({required this.tasks});
  final List<ReviewTask> tasks;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(title: '복습 예약 큐', subtitle: '1일 · 3일 · 7일 · 14일 간격'),
        const SizedBox(height: AppSpacing.md),
        ...tasks.take(3).map((task) => Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.sm),
          child: RevCard(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Row(
              children: [
                Container(width: 8, height: 8, decoration: BoxDecoration(color: task.subjectColor, shape: BoxShape.circle)),
                const SizedBox(width: AppSpacing.sm),
                Expanded(child: Text(task.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: AppColors.ink))),
                RevChip(label: task.isWrongAnswer ? '오답' : '노트', color: task.isWrongAnswer ? AppColors.errorSoft : AppColors.primarySoft, textColor: task.isWrongAnswer ? AppColors.error : AppColors.primary, small: true),
              ],
            ),
          ),
        )),
      ],
    );
  }
}