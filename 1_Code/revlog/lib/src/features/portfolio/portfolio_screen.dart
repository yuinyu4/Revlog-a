import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_theme.dart';
import '../../data/mock_repository.dart';
import '../../domain/models.dart';
import '../../shared/widgets/components.dart';

class PortfolioScreen extends StatelessWidget {
  const PortfolioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final repo = MockRepository.instance;
    final user = repo.user;
    final portfolio = repo.portfolio;
    final stats = repo.getStats();

    return RevScaffold(
      backgroundColor: AppColors.surface,
      child: CustomScrollView(
        slivers: [
          _buildHeader(context, user, stats),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(AppSpacing.lg, AppSpacing.lg, AppSpacing.lg, 96),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                _CompletionCard(sections: portfolio),
                const SizedBox(height: AppSpacing.xl),
                SectionHeader(title: '포트폴리오 섹션', subtitle: '기록 기반 자동 구성'),
                const SizedBox(height: AppSpacing.md),
                ...portfolio.map((s) => Padding(padding: const EdgeInsets.only(bottom: AppSpacing.sm), child: _PortfolioSectionCard(section: s))),
                const SizedBox(height: AppSpacing.xl),
                _DayFrameEntry(onTap: () => context.push('/dayframe')),
                const SizedBox(height: AppSpacing.sm),
                _SeniorPortfolioEntry(),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  SliverAppBar _buildHeader(BuildContext context, UserProfile user, StatsSummary stats) {
    return SliverAppBar(
      expandedHeight: 196,
      pinned: true,
      backgroundColor: AppColors.darkHero,
      leading: IconButton(icon: const Icon(Icons.arrow_back_rounded, color: Colors.white), onPressed: () => Navigator.pop(context)),
      actions: [IconButton(icon: const Icon(Icons.share_rounded, color: Colors.white), onPressed: () => context.push('/dayframe'))],
      title: const Text('포트폴리오', style: TextStyle(color: Colors.white)),
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          color: AppColors.darkHero,
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(AppSpacing.lg, 64, AppSpacing.lg, AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Row(
                    children: [
                      RevAvatar(name: user.name, size: 52, color: Colors.white),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text('${user.name}의 포트폴리오', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: Colors.white)),
                        Text('${user.school} ${user.grade}학년 ${user.className} · ${user.target}', maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 13, color: Colors.white70)),
                      ])),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Row(children: [
                    _HeaderStat(label: '총 공부', value: '${stats.monthMinutes ~/ 60}h'),
                    const SizedBox(width: AppSpacing.xl),
                    _HeaderStat(label: '연속', value: '${stats.streakDays}일'),
                    const SizedBox(width: AppSpacing.xl),
                    _HeaderStat(label: '집중률', value: '${(stats.focusRate * 100).round()}%'),
                  ]),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CompletionCard extends StatelessWidget {
  const _CompletionCard({required this.sections});
  final List<PortfolioSection> sections;

  @override
  Widget build(BuildContext context) {
    final avg = sections.fold<int>(0, (sum, s) => sum + s.completionPercent) ~/ sections.length;
    return RevCard(
      color: AppColors.primarySoft,
      borderColor: AppColors.primary.withValues(alpha: 0.2),
      child: Row(
        children: [
          SizedBox(width: 68, height: 68, child: Stack(alignment: Alignment.center, children: [
            CircularProgressIndicator(value: avg / 100, strokeWidth: 7, backgroundColor: AppColors.white, valueColor: const AlwaysStoppedAnimation(AppColors.primary)),
            Text('$avg%', style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w900, color: AppColors.primary)),
          ])),
          const SizedBox(width: AppSpacing.lg),
          const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('포트폴리오 완성도', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w900, color: AppColors.primary)),
            SizedBox(height: 4),
            Text('공부 기록, 오답, 성취가 자동으로 채워집니다.', style: TextStyle(fontSize: 12, color: AppColors.muted)),
          ])),
        ],
      ),
    );
  }
}

class _PortfolioSectionCard extends StatefulWidget {
  const _PortfolioSectionCard({required this.section});
  final PortfolioSection section;

  @override
  State<_PortfolioSectionCard> createState() => _PortfolioSectionCardState();
}

class _PortfolioSectionCardState extends State<_PortfolioSectionCard> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final s = widget.section;
    return RevCard(
      onTap: () => setState(() => _expanded = !_expanded),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Container(width: 42, height: 42, decoration: BoxDecoration(color: s.color.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(12)), child: Center(child: Text('${s.completionPercent}%', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w900, color: s.color)))),
            const SizedBox(width: AppSpacing.md),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(s.title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w900, color: AppColors.ink)),
              Text(s.summary, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 12, color: AppColors.muted)),
            ])),
            Icon(_expanded ? Icons.expand_less_rounded : Icons.expand_more_rounded, color: AppColors.muted),
          ]),
          const SizedBox(height: AppSpacing.sm),
          RevProgressBar(value: s.completionPercent / 100, color: s.color, height: 5),
          if (_expanded) ...[
            const SizedBox(height: AppSpacing.md),
            const RevDivider(),
            const SizedBox(height: AppSpacing.md),
            ...s.details.map((d) => Padding(padding: const EdgeInsets.only(bottom: 6), child: Row(children: [
              Container(width: 4, height: 4, margin: const EdgeInsets.only(right: 8), decoration: BoxDecoration(color: s.color, shape: BoxShape.circle)),
              Expanded(child: Text(d, style: const TextStyle(fontSize: 13, color: AppColors.ink))),
            ]))),
          ],
        ],
      ),
    );
  }
}

class _DayFrameEntry extends StatelessWidget {
  const _DayFrameEntry({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return RevHeroCard(
      onTap: onTap,
      gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [AppColors.primary, AppColors.primaryPress]),
      child: Row(children: const [
        Icon(Icons.ios_share_rounded, color: Colors.white, size: 28),
        SizedBox(width: AppSpacing.md),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('DayFrame 공유 카드', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: Colors.white)),
          SizedBox(height: 3),
          Text('하루 공부 요약을 이미지 카드로 저장', style: TextStyle(fontSize: 12, color: Colors.white70)),
        ])),
        Icon(Icons.chevron_right_rounded, color: Colors.white),
      ]),
    );
  }
}

class _SeniorPortfolioEntry extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return RevCard(
      child: Row(children: const [
        Icon(Icons.school_rounded, color: AppColors.success),
        SizedBox(width: AppSpacing.md),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('선배 포트폴리오 보기', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: AppColors.ink)),
          Text('합격한 선배들의 공부법을 참고하세요', style: TextStyle(fontSize: 12, color: AppColors.muted)),
        ])),
        Icon(Icons.chevron_right_rounded, color: AppColors.border),
      ]),
    );
  }
}

class _HeaderStat extends StatelessWidget {
  const _HeaderStat({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(value, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w900, color: Colors.white)),
      Text(label, style: const TextStyle(fontSize: 11, color: Colors.white60)),
    ]);
  }
}