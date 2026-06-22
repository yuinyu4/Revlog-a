import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import '../../core/app_session.dart';
import '../../core/theme/app_theme.dart';
import '../../data/mock_repository.dart';
import '../../shared/widgets/components.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _pageCtrl = PageController();
  final _phoneCtrl = TextEditingController(text: '01012345678');
  final _otpCtrl = TextEditingController(text: '123456');
  final _nameCtrl = TextEditingController(text: '김은찬');
  final _schoolCtrl = TextEditingController(text: '서울고등학교');
  int _page = 0;
  int _grade = 2;
  String _className = '3반';
  double _weeklyGoal = 18;
  bool _studentCardSubmitted = false;
  final _selectedSubjects = <String>{'국어', '수학', '영어', '물리학I', '한국사'};
  final _subjects = const ['국어', '수학', '영어', '한국사', '물리학I', '화학I', '생명과학I', '지구과학I', '사회문화', '생활과윤리'];

  @override
  void dispose() {
    _pageCtrl.dispose();
    _phoneCtrl.dispose();
    _otpCtrl.dispose();
    _nameCtrl.dispose();
    _schoolCtrl.dispose();
    super.dispose();
  }

  Future<void> _next() async {
    if (_page < 3) {
      _pageCtrl.animateToPage(_page + 1, duration: const Duration(milliseconds: 280), curve: Curves.easeInOut);
    } else {
      MockRepository.instance.updateProfile(
        name: _nameCtrl.text.trim(),
        school: _schoolCtrl.text.trim(),
        grade: _grade,
        className: _className,
      );
      await AppSession.instance.completeOnboarding();
      if (mounted) context.go('/home');
    }
  }

  void _back() {
    if (_page > 0) {
      _pageCtrl.animateToPage(_page - 1, duration: const Duration(milliseconds: 280), curve: Curves.easeInOut);
    }
  }

  @override
  Widget build(BuildContext context) {
    return RevScaffold(
      backgroundColor: AppColors.white,
      child: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            _buildProgressBar(),
            Expanded(
              child: PageView(
                controller: _pageCtrl,
                physics: const NeverScrollableScrollPhysics(),
                onPageChanged: (p) => setState(() => _page = p),
                children: [
                  _PhoneStep(phoneCtrl: _phoneCtrl, otpCtrl: _otpCtrl),
                  _ProfileStep(nameCtrl: _nameCtrl, schoolCtrl: _schoolCtrl, grade: _grade, className: _className, onGradeChanged: (v) => setState(() => _grade = v), onClassChanged: (v) => setState(() => _className = v)),
                  _SubjectGoalStep(subjects: _subjects, selected: _selectedSubjects, weeklyGoal: _weeklyGoal, onToggle: (s) => setState(() => _selectedSubjects.contains(s) ? _selectedSubjects.remove(s) : _selectedSubjects.add(s)), onGoalChanged: (v) => setState(() => _weeklyGoal = v)),
                  _StudentCardStep(submitted: _studentCardSubmitted, onSubmit: () => setState(() => _studentCardSubmitted = true)),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(AppSpacing.lg, AppSpacing.md, AppSpacing.lg, AppSpacing.xl),
              child: ElevatedButton(onPressed: _next, child: Text(_page == 3 ? 'REVLOG 시작' : '다음')),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(AppSpacing.lg, AppSpacing.xl, AppSpacing.lg, AppSpacing.md),
      child: Row(
        children: [
          if (_page > 0)
            IconButton(onPressed: _back, icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18))
          else
            const SizedBox(width: 48),
          const Spacer(),
          Container(width: 36, height: 36, decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(10)), child: const Icon(Icons.check_circle_outline_rounded, color: Colors.white, size: 20)),
          const SizedBox(width: 8),
          const Text('REVLOG', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: AppColors.primary, letterSpacing: 1)),
          const Spacer(),
          SizedBox(width: 48, child: Text('${_page + 1}/4', textAlign: TextAlign.right, style: const TextStyle(fontSize: 12, color: AppColors.muted, fontWeight: FontWeight.w800))),
        ],
      ),
    );
  }

  Widget _buildProgressBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
      child: Row(
        children: List.generate(4, (i) => Expanded(
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            height: 4,
            margin: EdgeInsets.only(right: i < 3 ? 4 : 0),
            decoration: BoxDecoration(color: i <= _page ? AppColors.primary : AppColors.border, borderRadius: BorderRadius.circular(2)),
          ),
        )),
      ),
    );
  }
}

class _StepShell extends StatelessWidget {
  const _StepShell({required this.title, required this.subtitle, required this.children});
  final String title;
  final String subtitle;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: AppSpacing.xl),
          Text(title, style: Theme.of(context).textTheme.displayMedium),
          const SizedBox(height: AppSpacing.sm),
          Text(subtitle, style: const TextStyle(fontSize: 14, color: AppColors.muted, height: 1.5)),
          const SizedBox(height: AppSpacing.xxl),
          ...children,
        ],
      ),
    );
  }
}

class _PhoneStep extends StatelessWidget {
  const _PhoneStep({required this.phoneCtrl, required this.otpCtrl});
  final TextEditingController phoneCtrl;
  final TextEditingController otpCtrl;

  @override
  Widget build(BuildContext context) {
    return _StepShell(
      title: '전화번호 인증',
      subtitle: '휴대폰 OTP로 본인 1계정을 보장합니다.',
      children: [
        Text('휴대폰 번호', style: Theme.of(context).textTheme.labelLarge),
        const SizedBox(height: AppSpacing.sm),
        TextField(controller: phoneCtrl, keyboardType: TextInputType.phone, inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(11)], decoration: const InputDecoration(prefixText: '+82  ', hintText: '01012345678')),
        const SizedBox(height: AppSpacing.lg),
        Text('OTP 6자리', style: Theme.of(context).textTheme.labelLarge),
        const SizedBox(height: AppSpacing.sm),
        TextField(controller: otpCtrl, keyboardType: TextInputType.number, inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(6)], decoration: const InputDecoration(hintText: '6자리 숫자')),
        const SizedBox(height: AppSpacing.sm),
        const Text('재전송 24초 · 6자리 완성 시 자동 검증', style: TextStyle(fontSize: 12, color: AppColors.warning, fontWeight: FontWeight.w700)),
      ],
    );
  }
}

class _ProfileStep extends StatelessWidget {
  const _ProfileStep({required this.nameCtrl, required this.schoolCtrl, required this.grade, required this.className, required this.onGradeChanged, required this.onClassChanged});
  final TextEditingController nameCtrl;
  final TextEditingController schoolCtrl;
  final int grade;
  final String className;
  final ValueChanged<int> onGradeChanged;
  final ValueChanged<String> onClassChanged;

  @override
  Widget build(BuildContext context) {
    return _StepShell(
      title: '프로필 설정',
      subtitle: '시간표와 랭킹에 표시될 기본 정보를 입력합니다.',
      children: [
        Text('이름', style: Theme.of(context).textTheme.labelLarge),
        const SizedBox(height: AppSpacing.sm),
        TextField(controller: nameCtrl, decoration: const InputDecoration(hintText: '이름')),
        const SizedBox(height: AppSpacing.lg),
        Text('학교', style: Theme.of(context).textTheme.labelLarge),
        const SizedBox(height: AppSpacing.sm),
        TextField(
          controller: schoolCtrl,
          decoration: InputDecoration(
            hintText: '학교 검색',
            suffixIcon: Padding(
              padding: const EdgeInsets.all(10),
              child: RevChip(label: '변경', color: AppColors.primarySoft, textColor: AppColors.primary, small: true),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        Row(children: [
          Expanded(child: _GradeSelector(grade: grade, onChanged: onGradeChanged)),
          const SizedBox(width: AppSpacing.md),
          Expanded(child: _ClassSelector(className: className, onChanged: onClassChanged)),
        ]),
      ],
    );
  }
}

class _GradeSelector extends StatelessWidget {
  const _GradeSelector({required this.grade, required this.onChanged});
  final int grade;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text('학년', style: Theme.of(context).textTheme.labelLarge),
      const SizedBox(height: AppSpacing.sm),
      Row(children: [1, 2, 3].map((g) => Expanded(child: Padding(padding: const EdgeInsets.only(right: 4), child: RevOutlineChip(label: '$g', selected: grade == g, onTap: () => onChanged(g))))).toList()),
    ]);
  }
}

class _ClassSelector extends StatelessWidget {
  const _ClassSelector({required this.className, required this.onChanged});
  final String className;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text('반', style: Theme.of(context).textTheme.labelLarge),
      const SizedBox(height: AppSpacing.sm),
      DropdownButtonFormField<String>(
        initialValue: className,
        items: List.generate(8, (i) => '${i + 1}반').map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
        onChanged: (v) => onChanged(v!),
      ),
    ]);
  }
}

class _SubjectGoalStep extends StatelessWidget {
  const _SubjectGoalStep({required this.subjects, required this.selected, required this.weeklyGoal, required this.onToggle, required this.onGoalChanged});
  final List<String> subjects;
  final Set<String> selected;
  final double weeklyGoal;
  final ValueChanged<String> onToggle;
  final ValueChanged<double> onGoalChanged;

  @override
  Widget build(BuildContext context) {
    return _StepShell(
      title: '과목 · 목표',
      subtitle: '약점 분석과 추천의 기준이 되는 과목과 주간 목표를 설정합니다.',
      children: [
        Wrap(spacing: AppSpacing.sm, runSpacing: AppSpacing.sm, children: subjects.map((s) => RevOutlineChip(label: s, selected: selected.contains(s), onTap: () => onToggle(s), icon: selected.contains(s) ? Icons.check_rounded : null)).toList()),
        const SizedBox(height: AppSpacing.xl),
        RevCard(
          color: AppColors.panel,
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              const Text('주간 목표시간', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w900, color: AppColors.ink)),
              const Spacer(),
              Text('${weeklyGoal.round()}h', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: AppColors.primary)),
            ]),
            Slider(value: weeklyGoal, min: 5, max: 30, divisions: 25, onChanged: onGoalChanged),
          ]),
        ),
      ],
    );
  }
}

class _StudentCardStep extends StatelessWidget {
  const _StudentCardStep({required this.submitted, required this.onSubmit});
  final bool submitted;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    return _StepShell(
      title: '학생증 인증',
      subtitle: '학교 대항전과 교내 랭킹은 인증완료 후 열립니다.',
      children: [
        GestureDetector(
          onTap: onSubmit,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(AppSpacing.xxl),
            decoration: BoxDecoration(color: AppColors.panel, borderRadius: AppRadius.cardLargeBR, border: Border.all(color: AppColors.subtle, width: 1.5)),
            child: Column(children: [
              Icon(submitted ? Icons.verified_rounded : Icons.badge_rounded, size: 42, color: submitted ? AppColors.success : AppColors.muted),
              const SizedBox(height: AppSpacing.md),
              Text(submitted ? '학생증 검토중' : '학생증 촬영', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: AppColors.ink)),
              const SizedBox(height: 4),
              const Text('이미지는 대조 직후 폐기하고 텍스트만 저장합니다.', textAlign: TextAlign.center, style: TextStyle(fontSize: 12, color: AppColors.muted)),
            ]),
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        RevCard(
          color: submitted ? AppColors.warningSoft : AppColors.primarySoft,
          borderColor: submitted ? AppColors.warning.withValues(alpha: 0.25) : AppColors.primary.withValues(alpha: 0.2),
          child: Row(children: [
            Icon(submitted ? Icons.pending_rounded : Icons.lock_open_rounded, color: submitted ? AppColors.warning : AppColors.primary),
            const SizedBox(width: AppSpacing.md),
            Expanded(child: Text(submitted ? '이름·학교 대조 완료 · 관리자 검토 대기' : '나중에 인증해도 개인 리그는 사용할 수 있어요', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: submitted ? AppColors.warning : AppColors.primary))),
          ]),
        ),
      ],
    );
  }
}