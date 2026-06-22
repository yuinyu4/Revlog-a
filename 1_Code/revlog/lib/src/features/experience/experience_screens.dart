import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_theme.dart';
import '../../data/mock_repository.dart';
import '../../domain/models.dart';
import '../../shared/widgets/components.dart';

class FocusLockScreen extends StatelessWidget {
  const FocusLockScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: AppTheme.dark(),
      child: RevScaffold(
        backgroundColor: AppColors.darkBg,
        appBar: AppBar(title: const Text('포커스 락')),
        bottomNavigationBar: RevBottomCta(label: '세션으로 돌아가기', icon: Icons.keyboard_return_rounded, dark: true, onPressed: () => context.go('/session')),
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(AppSpacing.lg, AppSpacing.xl, AppSpacing.lg, 96),
            children: const [
              _ShieldHero(),
              SizedBox(height: AppSpacing.lg),
              _BlockedAppCard(),
              SizedBox(height: AppSpacing.md),
              _StreakWarning(),
            ],
          ),
        ),
      ),
    );
  }
}

class _ShieldHero extends StatelessWidget {
  const _ShieldHero();

  @override
  Widget build(BuildContext context) {
    return RevHeroCard(
      gradient: const RadialGradient(colors: [Color(0xFF16213D), Color(0xFF080B14)], radius: 1.1),
      child: Column(children: [
        Container(width: 112, height: 112, decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: AppColors.primary.withValues(alpha: 0.4), width: 10)), child: const Icon(Icons.shield_rounded, color: AppColors.primary, size: 52)),
        const SizedBox(height: AppSpacing.xl),
        const Text('집중 잠금', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: Colors.white)),
        const SizedBox(height: 6),
        const Text('00:42:18', style: TextStyle(fontSize: 54, fontWeight: FontWeight.w900, color: Colors.white, letterSpacing: 0)),
        const Text('외부 앱 전환 시도가 차단됩니다.', style: TextStyle(fontSize: 13, color: AppColors.darkMuted)),
      ]),
    );
  }
}

class _BlockedAppCard extends StatelessWidget {
  const _BlockedAppCard();

  @override
  Widget build(BuildContext context) {
    return RevCard(
      color: AppColors.darkCard,
      borderColor: AppColors.darkBorder,
      child: Row(children: [
        Container(width: 44, height: 44, decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFFFF7A59), Color(0xFF7B4BFF)]), borderRadius: BorderRadius.circular(12)), child: const Icon(Icons.camera_alt_rounded, color: Colors.white)),
        const SizedBox(width: AppSpacing.md),
        const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Instagram', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w900, color: Colors.white)),
          Text('차단된 앱 전환 시도', style: TextStyle(fontSize: 12, color: AppColors.darkMuted)),
        ])),
        const RevChip(label: 'LOCKED', color: AppColors.errorSoft, textColor: AppColors.error, small: true),
      ]),
    );
  }
}

class _StreakWarning extends StatelessWidget {
  const _StreakWarning();

  @override
  Widget build(BuildContext context) {
    return RevCard(
      color: AppColors.warning.withValues(alpha: 0.12),
      borderColor: AppColors.warning.withValues(alpha: 0.25),
      child: Row(children: const [
        Icon(Icons.local_fire_department_rounded, color: AppColors.warning),
        SizedBox(width: AppSpacing.md),
        Expanded(child: Text('긴급 종료하면 이번 세션 기록이 중단되고 연속 기록이 끊깁니다.', style: TextStyle(fontSize: 13, color: AppColors.warning, fontWeight: FontWeight.w800))),
      ]),
    );
  }
}

class StudyProofScreen extends StatelessWidget {
  const StudyProofScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: AppTheme.dark(),
      child: RevScaffold(
        backgroundColor: const Color(0xFF0A0C10),
        appBar: AppBar(title: const Text('공부 인증'), actions: const [Icon(Icons.flash_on_rounded)]),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(children: [
              const Row(children: [RevChip(label: '수학 · 42분', color: Colors.white24, textColor: Colors.white, icon: Icons.timer_rounded)]),
              const SizedBox(height: AppSpacing.lg),
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(color: AppColors.darkCard, borderRadius: BorderRadius.circular(24), border: Border.all(color: Colors.white24, width: 1.5)),
                  child: Stack(children: const [
                    Center(child: Icon(Icons.note_alt_rounded, size: 96, color: AppColors.darkSubtle)),
                    Center(child: Padding(padding: EdgeInsets.only(top: 132), child: Text('노트가 프레임 안에 오도록 촬영하세요', style: TextStyle(fontSize: 13, color: AppColors.darkMuted)))),
                  ]),
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
                IconButton(onPressed: () {}, icon: const Icon(Icons.photo_library_rounded, size: 30)),
                GestureDetector(onTap: () => context.go('/review'), child: Container(width: 74, height: 74, decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 6)), child: Container(margin: const EdgeInsets.all(8), decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle)))),
                IconButton(onPressed: () {}, icon: const Icon(Icons.cameraswitch_rounded, size: 30)),
              ]),
            ]),
          ),
        ),
      ),
    );
  }
}

class GroupBattleScreen extends StatelessWidget {
  const GroupBattleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final repo = MockRepository.instance;
    final battle = repo.battle;
    final lead = battle.leadMinutes;
    final leading = lead >= 0;
    final maxRoster = battle.roster.isEmpty ? 1 : battle.roster.map((m) => m.minutes).reduce((a, b) => a > b ? a : b);
    final memberLabel = battle.mySubLabel.contains('· ') ? battle.mySubLabel.split('· ').last : '';
    return Theme(
      data: AppTheme.dark(),
      child: RevScaffold(
        backgroundColor: AppColors.darkBg,
        appBar: AppBar(title: const Text('그룹 대항전'), actions: const [Padding(padding: EdgeInsets.only(right: AppSpacing.lg), child: Icon(Icons.info_outline_rounded))]),
        bottomNavigationBar: RevBottomCta(label: '세션 시작해 격차 벌리기', dark: true, onPressed: () => context.go('/session')),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(AppSpacing.lg, AppSpacing.md, AppSpacing.lg, 96),
          children: [
            // VS 히어로
            ClipRRect(
              borderRadius: BorderRadius.circular(22),
              child: Column(children: [
                Stack(alignment: Alignment.center, children: [
                  Row(children: [
                    Expanded(child: _BattleHalf(initial: battle.myTeamName.characters.first, name: battle.myTeamName, sub: battle.mySubLabel, minutes: battle.myMinutes, gradient: const [Color(0xFF2E5BFF), Color(0xFF1E3A8A)])),
                    Expanded(child: _BattleHalf(initial: battle.opponentTeamName.characters.first, name: battle.opponentTeamName, sub: battle.opponentSubLabel, minutes: battle.opponentMinutes, gradient: const [Color(0xFFE5483C), Color(0xFF8B1D1D)], alignEnd: true)),
                  ]),
                  Container(
                    width: 46,
                    height: 46,
                    decoration: BoxDecoration(color: AppColors.darkBg, shape: BoxShape.circle, border: Border.all(color: Colors.white24, width: 2)),
                    child: const Center(child: Text('VS', style: TextStyle(fontWeight: FontWeight.w900, color: Colors.white, fontSize: 13))),
                  ),
                ]),
                Container(
                  color: AppColors.darkSurface,
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Column(children: [
                    _SplitBar(left: battle.myMinutes, right: battle.opponentMinutes, leftColor: AppColors.primary, rightColor: AppColors.error, height: 10),
                    const SizedBox(height: 10),
                    Row(children: [
                      Icon(leading ? Icons.arrow_upward_rounded : Icons.arrow_downward_rounded, color: leading ? AppColors.success : AppColors.error, size: 15),
                      const SizedBox(width: 4),
                      Text('${leading ? battle.myTeamName : battle.opponentTeamName} ${_h(lead.abs())} ${leading ? '리드' : '추격'}', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: leading ? AppColors.success : AppColors.error)),
                      const Spacer(),
                      Text('${battle.countdown} 남음', style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.warning)),
                    ]),
                  ]),
                ),
              ]),
            ),
            const SizedBox(height: AppSpacing.lg),
            RevCard(color: AppColors.darkCard, borderColor: AppColors.darkBorder, child: Row(children: [
              const Icon(Icons.workspace_premium_rounded, color: AppColors.gold, size: 20),
              const SizedBox(width: AppSpacing.md),
              Expanded(child: Text(battle.reward, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Colors.white))),
              const Text('규칙', style: TextStyle(fontSize: 12, color: AppColors.darkMuted, fontWeight: FontWeight.w700)),
            ])),
            const SizedBox(height: AppSpacing.lg),
            Row(children: [
              Text('${battle.myTeamName} 기여 · $memberLabel', style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w900, color: Colors.white)),
              const Spacer(),
              const Text('실시간', style: TextStyle(fontSize: 12, color: AppColors.darkMuted, fontWeight: FontWeight.w700)),
            ]),
            const SizedBox(height: AppSpacing.md),
            ...battle.roster.map((m) => Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: Container(
                padding: const EdgeInsets.all(AppSpacing.md),
                decoration: BoxDecoration(
                  color: m.isMe ? AppColors.primary.withValues(alpha: 0.14) : AppColors.darkCard,
                  borderRadius: AppRadius.cardBR,
                  border: Border.all(color: m.isMe ? AppColors.primary : AppColors.darkBorder),
                ),
                child: Row(children: [
                  RevAvatar(name: m.name, color: AppColors.primary, size: 38),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Row(children: [
                      Text(m.isMe ? '${m.name} (나)' : m.name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: Colors.white)),
                      if (m.isMvp) ...[
                        const SizedBox(width: 6),
                        Container(padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2), decoration: BoxDecoration(color: AppColors.gold.withValues(alpha: 0.22), borderRadius: AppRadius.chipBR), child: const Text('MVP', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w900, color: AppColors.gold))),
                      ],
                    ]),
                    const SizedBox(height: 7),
                    RevProgressBar(value: m.minutes / maxRoster, color: AppColors.primary, backgroundColor: Colors.white.withValues(alpha: 0.10), height: 6),
                  ])),
                  const SizedBox(width: AppSpacing.md),
                  Text(_h(m.minutes), style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w900, color: Colors.white)),
                ]),
              ),
            )),
          ],
        ),
      ),
    );
  }
}

class _BattleHalf extends StatelessWidget {
  const _BattleHalf({required this.initial, required this.name, required this.sub, required this.minutes, required this.gradient, this.alignEnd = false});
  final String initial;
  final String name;
  final String sub;
  final int minutes;
  final List<Color> gradient;
  final bool alignEnd;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 152,
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: gradient)),
      child: Column(
        crossAxisAlignment: alignEnd ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          Container(
            width: 32,
            height: 32,
            alignment: Alignment.center,
            decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.22), borderRadius: BorderRadius.circular(9)),
            child: Text(initial, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w900, color: Colors.white)),
          ),
          const Spacer(),
          Text(name, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w900, color: Colors.white)),
          Text(sub, style: const TextStyle(fontSize: 12, color: Colors.white70, fontWeight: FontWeight.w500)),
          const SizedBox(height: 6),
          Text(_h(minutes), style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w900, color: Colors.white, height: 1.0)),
        ],
      ),
    );
  }
}

class _SplitBar extends StatelessWidget {
  const _SplitBar({required this.left, required this.right, required this.leftColor, required this.rightColor, this.height = 8});
  final int left;
  final int right;
  final Color leftColor;
  final Color rightColor;
  final double height;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(99),
      child: Row(children: [
        Expanded(flex: left.clamp(1, 1 << 30), child: Container(height: height, color: leftColor)),
        const SizedBox(width: 3),
        Expanded(flex: right.clamp(1, 1 << 30), child: Container(height: height, color: rightColor)),
      ]),
    );
  }
}

class TeamStyleScreen extends StatefulWidget {
  const TeamStyleScreen({super.key});

  @override
  State<TeamStyleScreen> createState() => _TeamStyleScreenState();
}

class _TeamStyleScreenState extends State<TeamStyleScreen> {
  int _colorIndex = 0;
  int _badgeIndex = 0;

  @override
  Widget build(BuildContext context) {
    final repo = MockRepository.instance;
    final color = repo.teamColors[_colorIndex];
    final badge = repo.teamBadges[_badgeIndex];
    return Theme(
      data: AppTheme.dark(),
      child: RevScaffold(
        backgroundColor: AppColors.darkBg,
        appBar: AppBar(title: const Text('팀 꾸미기'), actions: [Center(child: Padding(padding: const EdgeInsets.only(right: AppSpacing.lg), child: Text('${repo.user.points} P', style: const TextStyle(color: AppColors.gold, fontWeight: FontWeight.w900))))]),
        bottomNavigationBar: RevBottomCta(label: '적용하기', dark: true, onPressed: () => context.go('/together')),
        child: ListView(padding: const EdgeInsets.fromLTRB(AppSpacing.lg, AppSpacing.md, AppSpacing.lg, 96), children: [
          RevHeroCard(gradient: LinearGradient(colors: [color.startColor, color.endColor]), child: Row(children: [
            Icon(badge.icon, color: Colors.white, size: 44),
            const SizedBox(width: AppSpacing.md),
            const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('2반 드림팀', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: Colors.white)),
              Text('대결 카드 상단에 즉시 반영됩니다.', style: TextStyle(fontSize: 12, color: Colors.white70)),
            ])),
          ])),
          const SizedBox(height: AppSpacing.xl),
          const SectionHeader(title: '팀 컬러'),
          const SizedBox(height: AppSpacing.md),
          Wrap(spacing: AppSpacing.sm, runSpacing: AppSpacing.sm, children: List.generate(repo.teamColors.length, (i) {
            final option = repo.teamColors[i];
            return GestureDetector(onTap: () => setState(() => _colorIndex = i), child: Container(width: 72, height: 72, decoration: BoxDecoration(gradient: LinearGradient(colors: [option.startColor, option.endColor]), borderRadius: BorderRadius.circular(18), border: Border.all(color: _colorIndex == i ? Colors.white : AppColors.darkBorder, width: _colorIndex == i ? 2.5 : 1)), child: option.unlocked ? const SizedBox.shrink() : Center(child: Text('${option.price}P', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900)))));
          })),
          const SizedBox(height: AppSpacing.xl),
          const SectionHeader(title: '팀 배지'),
          const SizedBox(height: AppSpacing.md),
          Wrap(spacing: AppSpacing.sm, runSpacing: AppSpacing.sm, children: List.generate(repo.teamBadges.length, (i) {
            final option = repo.teamBadges[i];
            return GestureDetector(onTap: () => setState(() => _badgeIndex = i), child: Container(width: 76, height: 76, decoration: BoxDecoration(color: AppColors.darkCard, borderRadius: BorderRadius.circular(18), border: Border.all(color: _badgeIndex == i ? Colors.white : AppColors.darkBorder, width: _badgeIndex == i ? 2.5 : 1)), child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(option.icon, color: option.unlocked ? AppColors.gold : AppColors.darkMuted), const SizedBox(height: 4), Text(option.unlocked ? option.label : '${option.price}P', style: const TextStyle(fontSize: 10, color: AppColors.darkMuted, fontWeight: FontWeight.w800))])));
          })),
        ]),
      ),
    );
  }
}

class SchoolBattleScreen extends StatelessWidget {
  const SchoolBattleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final repo = MockRepository.instance;
    final school = repo.schoolBattle;
    final shortName = school.schoolName.replaceAll('등학교', '');
    return RevScaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(title: const Text('학교 대항전'), actions: const [Padding(padding: EdgeInsets.only(right: AppSpacing.lg), child: Icon(Icons.ios_share_rounded, color: AppColors.ink))]),
      child: ListView(padding: const EdgeInsets.fromLTRB(AppSpacing.lg, AppSpacing.md, AppSpacing.lg, 28), children: [
        Container(
          decoration: BoxDecoration(color: AppColors.darkHero, borderRadius: AppRadius.heroBR),
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Container(width: 44, height: 44, decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(12)), child: const Icon(Icons.school_rounded, color: Colors.white, size: 22)),
              const SizedBox(width: AppSpacing.md),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(school.schoolName, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: Colors.white)),
                Text('${school.region} · 참여 ${school.participants}명', style: const TextStyle(fontSize: 12, color: Colors.white60)),
              ])),
              Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                Row(crossAxisAlignment: CrossAxisAlignment.baseline, textBaseline: TextBaseline.alphabetic, children: [
                  Text('${school.nationalRank}위', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: Colors.white)),
                  const SizedBox(width: 4),
                  Text('↑${school.rankDelta}', style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w900, color: AppColors.success)),
                ]),
                Text('전국 ${_comma(school.totalSchools)}교', style: const TextStyle(fontSize: 11, color: Colors.white54)),
              ]),
            ]),
            const SizedBox(height: AppSpacing.lg),
            Row(children: [
              const Text('이번 주 학교 누적', style: TextStyle(fontSize: 12, color: Colors.white60, fontWeight: FontWeight.w600)),
              const Spacer(),
              Text(_hInt(school.weeklyMinutes), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: AppColors.primary)),
            ]),
            const SizedBox(height: AppSpacing.md),
            RevProgressBar(value: 0.72, color: AppColors.primary, backgroundColor: Colors.white24, height: 8),
            const SizedBox(height: AppSpacing.md),
            Row(children: [
              const Icon(Icons.local_fire_department_rounded, color: AppColors.warning, size: 18),
              const SizedBox(width: 6),
              Expanded(child: Text('${school.nextRank}위 ${school.nextSchoolName}까지 ${_hInt(school.nextSchoolGap)} · 추격 중', style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: AppColors.warning))),
            ]),
          ]),
        ),
        const SizedBox(height: AppSpacing.xl),
        Text('전국 학교 순위 · 공부시간', style: Theme.of(context).textTheme.titleMedium?.copyWith(color: AppColors.ink)),
        const SizedBox(height: AppSpacing.md),
        ...repo.getSchoolLeaderboard().map((e) => Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: 12),
            decoration: BoxDecoration(
              color: e.isMe ? AppColors.primarySoft : AppColors.white,
              borderRadius: AppRadius.cardBR,
              border: Border.all(color: e.isMe ? AppColors.primaryBorder : AppColors.border),
            ),
            child: Row(children: [
              SizedBox(width: 26, child: Text('${e.rank}', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w900, color: e.rank == 1 ? AppColors.gold : e.isMe ? AppColors.primary : AppColors.muted))),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  Text(e.name, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w900, color: e.isMe ? AppColors.primary : AppColors.ink)),
                  Text(' · ${e.isMe ? '우리 학교' : e.subLabel ?? ''}', style: const TextStyle(fontSize: 12, color: AppColors.muted, fontWeight: FontWeight.w600)),
                ]),
                Text('참여 ${e.participants}명${e.isMe ? ' · 추격 중' : ''}', style: TextStyle(fontSize: 11, color: e.isMe ? AppColors.warning : AppColors.subtle, fontWeight: FontWeight.w600)),
              ])),
              Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                Text(_hInt(e.minutes), style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w900, color: AppColors.ink)),
                _SchoolDelta(delta: e.delta),
              ]),
            ]),
          ),
        )),
        const SizedBox(height: AppSpacing.md),
        Container(
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(color: AppColors.primarySoft, borderRadius: AppRadius.cardBR, border: Border.all(color: AppColors.primaryBorder)),
          child: Row(children: [
            const RevAvatar(name: '은찬', color: AppColors.primary, size: 38),
            const SizedBox(width: AppSpacing.md),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('내 기여 · 이번 주 ($shortName)', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w900, color: AppColors.ink)),
              Text(school.myClassRankText, style: const TextStyle(fontSize: 12, color: AppColors.muted, fontWeight: FontWeight.w600)),
            ])),
            Text(_h(school.myContribution), style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w900, color: AppColors.primary)),
          ]),
        ),
      ]),
    );
  }
}

class _SchoolDelta extends StatelessWidget {
  const _SchoolDelta({required this.delta});
  final int delta;

  @override
  Widget build(BuildContext context) {
    if (delta == 0) return const Text('유지', style: TextStyle(fontSize: 11, color: AppColors.subtle, fontWeight: FontWeight.w700));
    final up = delta > 0;
    return Row(mainAxisSize: MainAxisSize.min, children: [
      Icon(up ? Icons.arrow_drop_up_rounded : Icons.arrow_drop_down_rounded, color: up ? AppColors.success : AppColors.error, size: 16),
      Text('${delta.abs()}', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w900, color: up ? AppColors.success : AppColors.error)),
    ]);
  }
}

class DayFrameScreen extends StatelessWidget {
  const DayFrameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final summary = MockRepository.instance.dayFrame;
    return Theme(
      data: AppTheme.dark(),
      child: RevScaffold(
        backgroundColor: AppColors.darkHero,
        appBar: AppBar(title: const Text('DayFrame')),
        child: ListView(padding: const EdgeInsets.fromLTRB(AppSpacing.lg, AppSpacing.md, AppSpacing.lg, 96), children: [
          Container(
            padding: const EdgeInsets.all(AppSpacing.xl),
            decoration: BoxDecoration(gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [AppColors.primary, AppColors.primaryPress]), borderRadius: BorderRadius.circular(28)),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('REVLOG', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: Colors.white)),
              const SizedBox(height: AppSpacing.xl),
              Text(_formatDate(summary.date), style: const TextStyle(fontSize: 13, color: Colors.white70)),
              Text(_formatMinutes(summary.totalMinutes), style: const TextStyle(fontSize: 52, fontWeight: FontWeight.w900, color: Colors.white, height: 1.05)),
              const SizedBox(height: AppSpacing.lg),
              Row(crossAxisAlignment: CrossAxisAlignment.end, children: summary.timeline.map((m) => Expanded(child: Padding(padding: const EdgeInsets.only(right: 6), child: Container(height: 24 + m.toDouble(), decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.28 + (m / 300)), borderRadius: BorderRadius.circular(6)))))).toList()),
              const SizedBox(height: AppSpacing.lg),
              Wrap(spacing: AppSpacing.sm, children: summary.subjects.map((s) => RevChip(label: s, color: Colors.white24, textColor: Colors.white, small: true)).toList()),
              const SizedBox(height: AppSpacing.xl),
              Text(summary.handle, style: const TextStyle(fontSize: 12, color: Colors.white70)),
            ]),
          ),
          const SizedBox(height: AppSpacing.lg),
          ElevatedButton.icon(onPressed: () {}, icon: const Icon(Icons.download_rounded), label: const Text('이미지 저장')),
        ]),
      ),
    );
  }
}

class LockWidgetScreen extends StatelessWidget {
  const LockWidgetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final plans = MockRepository.instance.getPlansForDate(DateTime.now());
    final upcoming = plans.where((p) => p.status == SessionStatus.planned || p.status == SessionStatus.inProgress).take(4).toList();
    return Theme(
      data: AppTheme.dark(),
      child: RevScaffold(
        backgroundColor: const Color(0xFF0A0E1A),
        appBar: AppBar(title: const Text('잠금화면 위젯')),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(AppSpacing.lg, AppSpacing.lg, AppSpacing.lg, 96),
          children: [
            const Center(child: Text('9:41', style: TextStyle(fontSize: 72, fontWeight: FontWeight.w900, color: Colors.white, letterSpacing: 0))),
            const Center(child: Text('6월 22일 일요일', style: TextStyle(fontSize: 13, color: Colors.white60, fontWeight: FontWeight.w600))),
            const SizedBox(height: AppSpacing.xl),
            RevCard(color: Colors.white.withValues(alpha: 0.10), borderColor: Colors.white24, borderRadius: BorderRadius.circular(26), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: const [
              Row(children: [LiveDot(color: AppColors.primary), SizedBox(width: 6), Text('진행 중', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800))]),
              SizedBox(height: AppSpacing.md),
              Text('수학 · 이차함수', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: Colors.white)),
              SizedBox(height: 4),
              Text('16:00 - 17:00 · 42% 완료', style: TextStyle(fontSize: 13, color: Colors.white70)),
            ])),
            const SizedBox(height: AppSpacing.md),
            // 잠금화면 일정 타임라인 위젯
            RevCard(
              color: Colors.white.withValues(alpha: 0.07),
              borderColor: Colors.white24,
              borderRadius: BorderRadius.circular(26),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Row(children: [
                  Icon(Icons.event_note_rounded, color: Colors.white70, size: 16),
                  SizedBox(width: 6),
                  Text('오늘 남은 일정', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: Colors.white)),
                ]),
                const SizedBox(height: AppSpacing.md),
                _DayTimeline(plans: upcoming),
              ]),
            ),
          ],
        ),
      ),
    );
  }
}

/// 일정 타임라인 위젯(다크) — 잠금화면/알림 공용.
class _DayTimeline extends StatelessWidget {
  const _DayTimeline({required this.plans});
  final List<StudyPlan> plans;

  @override
  Widget build(BuildContext context) {
    if (plans.isEmpty) {
      return const Text('남은 일정이 없어요. 오늘도 수고했어요!', style: TextStyle(fontSize: 13, color: Colors.white60));
    }
    return Column(
      children: List.generate(plans.length, (i) {
        final p = plans[i];
        final done = p.status == SessionStatus.completed;
        final now = p.status == SessionStatus.inProgress;
        final dotColor = done ? AppColors.success : now ? AppColors.primary : p.subjectColor;
        final isLast = i == plans.length - 1;
        return IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(width: 42, child: Text(_formatTime(p.startsAt), style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: Colors.white70))),
              const SizedBox(width: 8),
              Column(children: [
                Container(width: 11, height: 11, margin: const EdgeInsets.only(top: 2), decoration: BoxDecoration(color: dotColor, shape: BoxShape.circle, border: Border.all(color: Colors.white24, width: 2))),
                if (!isLast) Expanded(child: Container(width: 2, color: Colors.white24)),
              ]),
              const SizedBox(width: 10),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(bottom: isLast ? 0 : AppSpacing.md),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(p.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: now ? Colors.white : Colors.white70)),
                    const SizedBox(height: 1),
                    Text('${p.subjectName} · ${p.plannedMinutes}분${now ? ' · 진행 중' : ''}', style: TextStyle(fontSize: 11, color: now ? AppColors.primary : Colors.white54, fontWeight: now ? FontWeight.w700 : FontWeight.w500)),
                  ]),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}

class NotificationTimelineScreen extends StatelessWidget {
  const NotificationTimelineScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final repo = MockRepository.instance;
    final notifications = repo.notifications;
    final plans = repo.getPlansForDate(DateTime.now());
    return Theme(
      data: AppTheme.dark(),
      child: RevScaffold(
        backgroundColor: const Color(0xFF0E1117),
        appBar: AppBar(title: const Text('알림 타임라인')),
        child: ListView(padding: const EdgeInsets.fromLTRB(AppSpacing.lg, AppSpacing.md, AppSpacing.lg, 96), children: [
          RevHeroCard(color: AppColors.darkCard, child: const Row(children: [
            Icon(Icons.more_horiz_rounded, color: Colors.white),
            SizedBox(width: AppSpacing.md),
            Expanded(child: Text('Dynamic Island · 세션 잔여 18분', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w900, color: Colors.white))),
          ])),
          const SizedBox(height: AppSpacing.lg),
          RevCard(
            color: AppColors.darkCard,
            borderColor: AppColors.darkBorder,
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Row(children: [
                Icon(Icons.event_note_rounded, color: Colors.white70, size: 16),
                SizedBox(width: 6),
                Text('오늘 일정 타임라인', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w900, color: Colors.white)),
              ]),
              const SizedBox(height: AppSpacing.md),
              _DayTimeline(plans: plans),
            ]),
          ),
          const SizedBox(height: AppSpacing.xl),
          const Text('예약된 알림', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: Colors.white70)),
          const SizedBox(height: AppSpacing.md),
          ...notifications.map((n) => Padding(padding: const EdgeInsets.only(bottom: AppSpacing.sm), child: RevCard(color: AppColors.darkCard, borderColor: AppColors.darkBorder, child: Row(children: [
            Container(width: 42, height: 42, decoration: BoxDecoration(color: n.color.withValues(alpha: 0.18), borderRadius: BorderRadius.circular(12)), child: Icon(n.icon, color: n.color, size: 20)),
            const SizedBox(width: AppSpacing.md),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(n.title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w900, color: Colors.white)),
              Text(n.body, style: const TextStyle(fontSize: 12, color: AppColors.darkMuted, height: 1.4)),
            ])),
            RevChip(label: n.actionLabel, color: n.color.withValues(alpha: 0.16), textColor: n.color, small: true),
          ])))),
        ]),
      ),
    );
  }
}

String _formatMinutes(int minutes) {
  final h = minutes ~/ 60;
  final m = minutes % 60;
  return h > 0 ? '${h}h ${m}m' : '${m}m';
}

String _formatDate(DateTime date) => '${date.month}월 ${date.day}일';

String _formatTime(DateTime date) => '${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';

String _h(int minutes) => '${(minutes / 60).toStringAsFixed(1)}h';

String _hInt(int minutes) => '${_comma((minutes / 60).round())}h';

String _comma(int n) {
  final s = n.toString();
  final buf = StringBuffer();
  for (var i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) buf.write(',');
    buf.write(s[i]);
  }
  return buf.toString();
}