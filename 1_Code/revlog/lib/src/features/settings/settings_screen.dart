import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/app_session.dart';
import '../../core/theme/app_theme.dart';
import '../../data/mock_repository.dart';
import '../../domain/models.dart';
import '../../shared/widgets/components.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final repo = MockRepository.instance;
  bool _reviewReminder = true;
  bool _planReminder = true;
  bool _leagueReminder = true;
  PrivacyScope _privacy = PrivacyScope.friends;

  @override
  Widget build(BuildContext context) {
    final user = repo.user;
    return RevScaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(title: const Text('설정')),
      child: ListView(
        padding: const EdgeInsets.only(bottom: AppSpacing.xxl),
        children: [
          const SizedBox(height: AppSpacing.sm),
          _buildProfileCard(user),
          const SizedBox(height: AppSpacing.sm),
          _buildSection('공개 범위', [
            _buildPrivacyOption('전체 비공개', PrivacyScope.private, Icons.lock_rounded),
            const RevDivider(indent: 16),
            _buildPrivacyOption('친구 공개', PrivacyScope.friends, Icons.people_rounded),
            const RevDivider(indent: 16),
            _buildPrivacyOption('우리 반 공개', PrivacyScope.classroom, Icons.class_rounded),
            const RevDivider(indent: 16),
            _buildPrivacyOption('학교 전체 공개', PrivacyScope.school, Icons.school_rounded),
          ]),
          const SizedBox(height: AppSpacing.sm),
          _buildSection('알림', [
            _buildToggle('복습 알림', '복습 최적일 오전 8시에 알려드려요', _reviewReminder, (v) => setState(() => _reviewReminder = v)),
            const RevDivider(indent: 16),
            _buildToggle('블록 시작 알림', '시작 5분 전 미리 알려드려요', _planReminder, (v) => setState(() => _planReminder = v)),
            const RevDivider(indent: 16),
            _buildToggle('리그 변동 알림', '강등권 진입과 마감 임박을 알려드려요', _leagueReminder, (v) => setState(() => _leagueReminder = v)),
            const RevDivider(indent: 16),
            _buildNavItem(Icons.notifications_active_rounded, '알림 타임라인 미리보기', () => context.push('/notifications'), color: AppColors.primary),
          ]),
          const SizedBox(height: AppSpacing.sm),
          _buildSection('시스템 프리뷰', [
            _buildNavItem(Icons.shield_rounded, '포커스 락', () => context.push('/focus-lock'), color: AppColors.primary),
            const RevDivider(indent: 16),
            _buildNavItem(Icons.camera_alt_rounded, '공부 인증 촬영', () => context.push('/study-proof'), color: AppColors.warning),
            const RevDivider(indent: 16),
            _buildNavItem(Icons.widgets_rounded, '잠금화면 위젯', () => context.push('/lock-widget'), color: AppColors.success),
          ]),
          const SizedBox(height: AppSpacing.sm),
          _buildSection('집중 모드 허용 앱', [
            const _AllowedAppRow(name: '전화', icon: Icons.phone_rounded, allowed: true),
            const RevDivider(indent: 16),
            const _AllowedAppRow(name: '카카오톡', icon: Icons.chat_bubble_rounded, allowed: false),
            const RevDivider(indent: 16),
            const _AllowedAppRow(name: '유튜브', icon: Icons.play_circle_rounded, allowed: false),
            const RevDivider(indent: 16),
            const _AllowedAppRow(name: '인스타그램', icon: Icons.camera_alt_rounded, allowed: false),
          ]),
          const SizedBox(height: AppSpacing.sm),
          _buildSection('계정', [
            _buildNavItem(Icons.person_rounded, '프로필 편집', () {}),
            const RevDivider(indent: 16),
            _buildNavItem(Icons.school_rounded, '학교/학년 변경', () {}),
            const RevDivider(indent: 16),
            _buildNavItem(Icons.book_rounded, '과목 관리', () {}),
            const RevDivider(indent: 16),
            _buildNavItem(Icons.logout_rounded, '로그아웃', _confirmLogout, color: AppColors.error),
          ]),
          const SizedBox(height: AppSpacing.xl),
          const Center(child: Text('REVLOG v1.0.0', style: TextStyle(fontSize: 12, color: AppColors.muted))),
        ],
      ),
    );
  }

  Future<void> _confirmLogout() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('로그아웃'),
        content: const Text('로그아웃하면 다시 휴대폰 인증이 필요합니다. 계속할까요?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('취소')),
          TextButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('로그아웃', style: TextStyle(color: AppColors.error, fontWeight: FontWeight.w800))),
        ],
      ),
    );
    if (ok == true) {
      await AppSession.instance.signOut();
      // redirect가 /login으로 보냄
    }
  }

  Widget _buildProfileCard(UserProfile user) {
    return Container(
      color: AppColors.white,
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Row(children: [
        RevAvatar(name: user.name, size: 52),
        const SizedBox(width: AppSpacing.md),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(user.name, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w900, color: AppColors.ink)),
          Text('${user.school} ${user.grade}학년 ${user.className}', style: const TextStyle(fontSize: 13, color: AppColors.muted)),
          const SizedBox(height: 5),
          Wrap(spacing: 6, runSpacing: 6, children: [
            RevChip(label: user.verifyStatus, color: AppColors.warningSoft, textColor: AppColors.warning, small: true),
            RevChip(label: '${user.points} P', color: AppColors.primarySoft, textColor: AppColors.primary, small: true),
          ]),
        ])),
        const Icon(Icons.chevron_right_rounded, color: AppColors.border),
      ]),
    );
  }

  Widget _buildSection(String title, List<Widget> children) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Padding(padding: const EdgeInsets.fromLTRB(AppSpacing.lg, AppSpacing.md, AppSpacing.lg, AppSpacing.sm), child: Text(title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: AppColors.muted))),
      Container(color: AppColors.white, child: Column(children: children)),
    ]);
  }

  Widget _buildPrivacyOption(String label, PrivacyScope scope, IconData icon) {
    final selected = _privacy == scope;
    return ListTile(
      leading: Container(width: 36, height: 36, decoration: BoxDecoration(color: selected ? AppColors.primarySoft : AppColors.surface, borderRadius: BorderRadius.circular(10)), child: Icon(icon, size: 18, color: selected ? AppColors.primary : AppColors.muted)),
      title: Text(label, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: selected ? AppColors.primary : AppColors.ink)),
      trailing: selected ? const Icon(Icons.check_rounded, color: AppColors.primary) : null,
      onTap: () => setState(() => _privacy = scope),
    );
  }

  Widget _buildToggle(String title, String subtitle, bool value, ValueChanged<bool> onChanged) {
    return ListTile(
      title: Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.ink)),
      subtitle: Text(subtitle, style: const TextStyle(fontSize: 12, color: AppColors.muted)),
      trailing: Switch(value: value, onChanged: onChanged, activeThumbColor: AppColors.primary),
    );
  }

  Widget _buildNavItem(IconData icon, String label, VoidCallback onTap, {Color? color}) {
    return ListTile(
      leading: Container(width: 36, height: 36, decoration: BoxDecoration(color: (color ?? AppColors.muted).withValues(alpha: 0.1), borderRadius: BorderRadius.circular(10)), child: Icon(icon, size: 18, color: color ?? AppColors.muted)),
      title: Text(label, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: color ?? AppColors.ink)),
      trailing: const Icon(Icons.chevron_right_rounded, color: AppColors.border),
      onTap: onTap,
    );
  }
}

class _AllowedAppRow extends StatefulWidget {
  const _AllowedAppRow({required this.name, required this.icon, required this.allowed});
  final String name;
  final IconData icon;
  final bool allowed;

  @override
  State<_AllowedAppRow> createState() => _AllowedAppRowState();
}

class _AllowedAppRowState extends State<_AllowedAppRow> {
  late bool _allowed;

  @override
  void initState() {
    super.initState();
    _allowed = widget.allowed;
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(width: 36, height: 36, decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(10)), child: Icon(widget.icon, size: 18, color: AppColors.muted)),
      title: Text(widget.name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.ink)),
      trailing: Switch(value: _allowed, onChanged: (v) => setState(() => _allowed = v), activeThumbColor: AppColors.success),
    );
  }
}