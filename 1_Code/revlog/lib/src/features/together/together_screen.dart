import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_theme.dart';
import '../../data/mock_repository.dart';
import '../../domain/models.dart';
import '../../shared/widgets/components.dart';

/// 함께 — 목업 기준 라이트 단일 스크롤(내 순위 + 그룹/학교 대항전 카드 + 리그 순위).
class TogetherScreen extends StatelessWidget {
  const TogetherScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final repo = MockRepository.instance;
    final league = repo.leagueInfo;
    final entries = repo.getLeagueLeaderboard();
    final battle = repo.battle;
    final school = repo.schoolBattle;
    final leader = entries.firstWhere((e) => e.rank == 1, orElse: () => entries.first);
    final third = entries.where((e) => e.rank == league.rank + 1).toList();

    return RevScaffold(
      backgroundColor: AppColors.surface,
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(AppSpacing.lg, AppSpacing.md, AppSpacing.lg, 28),
          children: [
            // 헤더
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    const Text('함께', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: AppColors.ink)),
                    const SizedBox(height: 2),
                    Text('${league.tier.label} 리그 · 일요일 밤 마감', style: const TextStyle(fontSize: 13, color: AppColors.muted, fontWeight: FontWeight.w600)),
                  ]),
                ),
                _GoldBadge(label: '${league.tier.label} III'),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
            _LiveStrip(count: 7, daysUntilReset: league.daysUntilReset, onTap: () => context.push('/friends')),
            const SizedBox(height: AppSpacing.md),
            _MyRankHero(league: league, leader: leader, behind: third.isNotEmpty ? third.first : null),
            const SizedBox(height: AppSpacing.lg),
            _GroupBattleCard(battle: battle, onTap: () => context.push('/battle')),
            const SizedBox(height: AppSpacing.md),
            _SchoolCard(school: school, onTap: () => context.push('/school-battle')),
            const SizedBox(height: AppSpacing.xl),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(child: Text('${league.tier.label} 리그 순위', style: Theme.of(context).textTheme.titleMedium?.copyWith(color: AppColors.ink))),
                const _ZoneLegend(),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            ...entries.map((e) => Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: _LeagueRow(entry: e, league: league),
            )),
          ],
        ),
      ),
    );
  }
}

class _GoldBadge extends StatelessWidget {
  const _GoldBadge({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [AppColors.gold, Color(0xFFC4842A)]),
        borderRadius: AppRadius.chipBR,
        boxShadow: [BoxShadow(color: AppColors.gold.withValues(alpha: 0.35), blurRadius: 10, offset: const Offset(0, 3))],
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        const Icon(Icons.workspace_premium_rounded, color: Colors.white, size: 16),
        const SizedBox(width: 4),
        Text(label, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w900, color: Colors.white)),
      ]),
    );
  }
}

class _LiveStrip extends StatelessWidget {
  const _LiveStrip({required this.count, required this.daysUntilReset, this.onTap});
  final int count;
  final int daysUntilReset;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return RevCard(
      onTap: onTap,
      color: AppColors.white,
      borderColor: AppColors.border,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: 12),
      child: Row(children: [
        const LiveDot(),
        const SizedBox(width: 8),
        Text('지금 친구 $count명 공부 중', style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: AppColors.ink)),
        const Spacer(),
        Text('마감 D-$daysUntilReset', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.muted)),
      ]),
    );
  }
}

/// 내 순위 히어로(다크) — 얼마나 밀리고/앞서는지 한눈에.
class _MyRankHero extends StatelessWidget {
  const _MyRankHero({required this.league, required this.leader, required this.behind});
  final LeagueInfo league;
  final LeaderboardEntry leader;
  final LeaderboardEntry? behind;

  @override
  Widget build(BuildContext context) {
    final up = league.rankDelta >= 0;
    final gapToLeader = leader.minutes - league.weeklyMinutes;
    final progress = (league.weeklyMinutes / leader.minutes).clamp(0.0, 1.0).toDouble();
    return Container(
      decoration: BoxDecoration(color: AppColors.darkHero, borderRadius: AppRadius.heroBR),
      padding: const EdgeInsets.all(AppSpacing.xl),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('내 순위 · ${league.tier.label} 리그', style: const TextStyle(fontSize: 12, color: Colors.white60, fontWeight: FontWeight.w600)),
          const Spacer(),
          Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
            Text(_h(league.weeklyMinutes), style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: AppColors.primary, height: 1.0)),
            const Text('이번 주 공부', style: TextStyle(fontSize: 11, color: Colors.white54)),
          ]),
        ]),
        const SizedBox(height: 2),
        Row(crossAxisAlignment: CrossAxisAlignment.baseline, textBaseline: TextBaseline.alphabetic, children: [
          Text('${league.rank}위', style: const TextStyle(fontSize: 40, fontWeight: FontWeight.w900, color: Colors.white, height: 1.1)),
          const SizedBox(width: 6),
          if (league.rankDelta != 0)
            Text('${up ? '↑' : '↓'}${league.rankDelta.abs()}', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w900, color: up ? AppColors.success : AppColors.error)),
        ]),
        const SizedBox(height: AppSpacing.md),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: 10),
          decoration: BoxDecoration(color: AppColors.warning.withValues(alpha: 0.16), borderRadius: AppRadius.cardBR),
          child: Row(children: [
            const Icon(Icons.local_fire_department_rounded, color: AppColors.warning, size: 18),
            const SizedBox(width: 6),
            Text('1위 ${leader.name}까지 ${_h(gapToLeader)} · 추격 중', style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: AppColors.warning)),
          ]),
        ),
        const SizedBox(height: AppSpacing.md),
        RevProgressBar(value: progress, color: AppColors.primary, backgroundColor: Colors.white24, height: 7),
        const SizedBox(height: AppSpacing.sm),
        Row(children: [
          if (behind != null)
            Expanded(child: Text('${behind!.rank}위 ${behind!.name}를 ${_h(league.weeklyMinutes - behind!.minutes)} 차로 앞서는 중', style: const TextStyle(fontSize: 11, color: Colors.white54)))
          else
            const Spacer(),
          Text(league.rank <= league.promoteCount ? '승급권 진입' : '승급까지 ${league.ranksToPromote}계단', style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: AppColors.primary)),
        ]),
      ]),
    );
  }
}

class _GroupBattleCard extends StatelessWidget {
  const _GroupBattleCard({required this.battle, required this.onTap});
  final GroupBattle battle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final lead = battle.leadMinutes;
    final leading = lead >= 0;
    return RevCard(
      onTap: onTap,
      color: AppColors.white,
      borderColor: AppColors.border,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          const Icon(Icons.local_fire_department_rounded, color: AppColors.error, size: 18),
          const SizedBox(width: 5),
          const Text('그룹 대항전', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w900, color: AppColors.ink)),
          const Spacer(),
          Text('${battle.countdown} 남음', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.warning)),
        ]),
        const SizedBox(height: AppSpacing.md),
        Row(children: [
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(battle.myTeamName, style: const TextStyle(fontSize: 12, color: AppColors.muted, fontWeight: FontWeight.w700)),
            Text(_h(battle.myMinutes), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: AppColors.ink)),
          ]),
          const Spacer(),
          Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
            Text(battle.opponentTeamName, style: const TextStyle(fontSize: 12, color: AppColors.muted, fontWeight: FontWeight.w700)),
            Text(_h(battle.opponentMinutes), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: AppColors.ink)),
          ]),
        ]),
        const SizedBox(height: AppSpacing.sm),
        _SplitBar(left: battle.myMinutes, right: battle.opponentMinutes, leftColor: AppColors.primary, rightColor: AppColors.error.withValues(alpha: 0.32)),
        const SizedBox(height: AppSpacing.sm),
        Row(children: [
          Text('${leading ? battle.myTeamName : battle.opponentTeamName}가 ${_h(lead.abs())} 앞서는 중', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: AppColors.success)),
          const Spacer(),
          const Text('자세히', style: TextStyle(fontSize: 12, color: AppColors.muted, fontWeight: FontWeight.w600)),
          const Icon(Icons.chevron_right_rounded, color: AppColors.muted, size: 18),
        ]),
      ]),
    );
  }
}

class _SchoolCard extends StatelessWidget {
  const _SchoolCard({required this.school, required this.onTap});
  final SchoolBattleSummary school;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final shortName = school.schoolName.replaceAll('등학교', '');
    return RevCard(
      onTap: onTap,
      color: AppColors.white,
      borderColor: AppColors.border,
      child: Row(children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(color: AppColors.primarySoft, borderRadius: BorderRadius.circular(12)),
          child: const Icon(Icons.school_rounded, color: AppColors.primary, size: 22),
        ),
        const SizedBox(width: AppSpacing.md),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('학교 대항전 · $shortName', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w900, color: AppColors.ink)),
          const SizedBox(height: 2),
          Text('전국 ${school.nationalRank}위 / ${_comma(school.totalSchools)}교 · ▲${school.rankDelta}', style: const TextStyle(fontSize: 12, color: AppColors.muted, fontWeight: FontWeight.w600)),
        ])),
        const Icon(Icons.chevron_right_rounded, color: AppColors.muted),
      ]),
    );
  }
}

class _ZoneLegend extends StatelessWidget {
  const _ZoneLegend();

  @override
  Widget build(BuildContext context) {
    return Row(children: const [
      Icon(Icons.arrow_drop_up_rounded, color: AppColors.success, size: 18),
      Text('승급권', style: TextStyle(fontSize: 11, color: AppColors.muted, fontWeight: FontWeight.w700)),
      SizedBox(width: 8),
      Icon(Icons.arrow_drop_down_rounded, color: AppColors.error, size: 18),
      Text('강등권', style: TextStyle(fontSize: 11, color: AppColors.muted, fontWeight: FontWeight.w700)),
    ]);
  }
}

class _LeagueRow extends StatelessWidget {
  const _LeagueRow({required this.entry, required this.league});
  final LeaderboardEntry entry;
  final LeagueInfo league;

  @override
  Widget build(BuildContext context) {
    final demote = entry.rank > league.totalMembers - league.demoteCount;
    final lane = entry.isMe ? AppColors.primary : entry.rank == 1 ? AppColors.success : demote ? AppColors.error : Colors.transparent;
    final accent = entry.isMe ? AppColors.primary : entry.rank == 1 ? AppColors.success : demote ? AppColors.error : AppColors.muted;
    final status = entry.isMe ? '추격 중' : entry.isLive ? '공부 중' : null;
    final statusColor = entry.isMe ? AppColors.warning : AppColors.success;

    return Container(
      decoration: BoxDecoration(
        color: entry.isMe ? AppColors.primarySoft : AppColors.white,
        borderRadius: AppRadius.cardBR,
        border: Border.all(color: entry.isMe ? AppColors.primaryBorder : AppColors.border),
      ),
      child: ClipRRect(
        borderRadius: AppRadius.cardBR,
        child: Row(children: [
          Container(width: 3, height: 52, color: lane),
          const SizedBox(width: AppSpacing.md - 3),
          SizedBox(width: 20, child: Text('${entry.rank}', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w900, color: accent))),
          const SizedBox(width: 4),
          RevAvatar(name: entry.name, size: 32, color: accent == AppColors.muted ? AppColors.primary : accent, isLive: entry.isLive),
          const SizedBox(width: AppSpacing.sm),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(entry.isMe ? '${entry.name} (나)' : entry.name, style: TextStyle(fontSize: 14, fontWeight: entry.isMe ? FontWeight.w900 : FontWeight.w700, color: AppColors.ink)),
            if (status != null) Text(status, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: statusColor)),
          ])),
          if (entry.delta != 0)
            Row(children: [
              Icon(entry.delta > 0 ? Icons.arrow_drop_up_rounded : Icons.arrow_drop_down_rounded, color: entry.delta > 0 ? AppColors.success : AppColors.error, size: 18),
              Text('${entry.delta.abs()}', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w900, color: entry.delta > 0 ? AppColors.success : AppColors.error)),
            ])
          else
            const Text('-', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: AppColors.subtle)),
          const SizedBox(width: AppSpacing.sm),
          Padding(
            padding: const EdgeInsets.only(right: AppSpacing.md),
            child: Text(_h(entry.minutes), style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w900, color: AppColors.ink)),
          ),
        ]),
      ),
    );
  }
}

/// 좌/우 비율 분할 바.
class _SplitBar extends StatelessWidget {
  const _SplitBar({required this.left, required this.right, required this.leftColor, required this.rightColor});
  final int left;
  final int right;
  final Color leftColor;
  final Color rightColor;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(99),
      child: Row(children: [
        Expanded(flex: left.clamp(1, 1 << 30), child: Container(height: 8, color: leftColor)),
        Expanded(flex: right.clamp(1, 1 << 30), child: Container(height: 8, color: rightColor)),
      ]),
    );
  }
}

String _h(int minutes) => '${(minutes / 60).toStringAsFixed(1)}h';

String _comma(int n) {
  final s = n.toString();
  final buf = StringBuffer();
  for (var i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) buf.write(',');
    buf.write(s[i]);
  }
  return buf.toString();
}
