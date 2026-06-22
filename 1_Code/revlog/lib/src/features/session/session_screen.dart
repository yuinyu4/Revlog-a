import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_theme.dart';
import '../../data/mock_repository.dart';
import '../../domain/models.dart';
import '../../shared/widgets/components.dart';

class SessionScreen extends StatefulWidget {
  const SessionScreen({super.key});

  @override
  State<SessionScreen> createState() => _SessionScreenState();
}

class _SessionScreenState extends State<SessionScreen> with TickerProviderStateMixin {
  final repo = MockRepository.instance;
  Subject? _subject;
  String _material = '수능특강 수학Ⅱ · 7단원 적분';
  int _plannedMinutes = 60;
  bool _running = false;
  bool _focusMode = true;
  int _elapsedSeconds = 0;
  Timer? _timer;
  late AnimationController _pulseCtrl;
  late Animation<double> _pulseAnim;

  @override
  void initState() {
    super.initState();
    _subject = repo.subjects.first;
    _pulseCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 1500));
    _pulseAnim = Tween<double>(begin: 0.96, end: 1.04).animate(CurvedAnimation(parent: _pulseCtrl, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pulseCtrl.dispose();
    super.dispose();
  }

  void _toggleTimer() {
    setState(() => _running = !_running);
    if (_running) {
      _pulseCtrl.repeat(reverse: true);
      _timer = Timer.periodic(const Duration(seconds: 1), (_) {
        if (mounted) setState(() => _elapsedSeconds++);
      });
    } else {
      _pulseCtrl.stop();
      _timer?.cancel();
    }
  }

  void _endSession() {
    _timer?.cancel();
    _pulseCtrl.stop();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _SessionResultSheet(
        subject: _subject!,
        elapsedSeconds: _elapsedSeconds,
        onClose: () {
          Navigator.pop(context);
          setState(() {
            _running = false;
            _elapsedSeconds = 0;
          });
          context.push('/study-proof');
        },
      ),
    );
  }

  String get _timeDisplay {
    final h = _elapsedSeconds ~/ 3600;
    final m = (_elapsedSeconds % 3600) ~/ 60;
    final s = _elapsedSeconds % 60;
    if (h > 0) return '${h.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  double get _progress => (_elapsedSeconds / (_plannedMinutes * 60)).clamp(0.0, 1.0).toDouble();

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: AppTheme.dark(),
      child: RevScaffold(
        backgroundColor: AppColors.darkBg,
        appBar: AppBar(
          title: const Text('공부 세션'),
          actions: [
            IconButton(onPressed: () => context.push('/focus-lock'), icon: const Icon(Icons.shield_rounded)),
            if (_running || _elapsedSeconds > 0)
              TextButton(onPressed: _endSession, child: const Text('완료', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w800))),
          ],
        ),
        child: SafeArea(child: _elapsedSeconds == 0 && !_running ? _buildSetup() : _buildActiveSession()),
      ),
    );
  }

  Widget _buildSetup() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: AppSpacing.lg),
          const Text('오늘 무엇을 공부할까요?', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: Colors.white, height: 1.15)),
          const SizedBox(height: 6),
          const Text('세션 시작 시 집중 잠금과 평가 루프가 함께 켜집니다.', style: TextStyle(fontSize: 13, color: AppColors.darkMuted)),
          const SizedBox(height: AppSpacing.xxl),
          const Text('과목', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: AppColors.darkMuted)),
          const SizedBox(height: AppSpacing.sm),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: repo.subjects.map((s) {
                final selected = _subject?.id == s.id;
                return Padding(
                  padding: const EdgeInsets.only(right: AppSpacing.sm),
                  child: GestureDetector(
                    onTap: () => setState(() => _subject = s),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 150),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      decoration: BoxDecoration(
                        color: selected ? s.color : AppColors.darkCard,
                        borderRadius: AppRadius.chipBR,
                        border: Border.all(color: selected ? s.color : AppColors.darkBorder, width: 1.5),
                      ),
                      child: Row(mainAxisSize: MainAxisSize.min, children: [
                        Container(width: 8, height: 8, decoration: BoxDecoration(color: selected ? Colors.white : s.color, shape: BoxShape.circle)),
                        const SizedBox(width: 6),
                        Text(s.name, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: selected ? Colors.white : AppColors.darkMuted)),
                      ]),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          const Text('학습 자료', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: AppColors.darkMuted)),
          const SizedBox(height: AppSpacing.sm),
          TextField(
            style: const TextStyle(color: Colors.white),
            controller: TextEditingController(text: _material),
            onChanged: (v) => _material = v,
            decoration: _darkInput('예: 수능특강 수학Ⅱ 7단원'),
          ),
          const SizedBox(height: AppSpacing.lg),
          const Text('목표 시간', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: AppColors.darkMuted)),
          const SizedBox(height: AppSpacing.sm),
          Row(
            children: [30, 45, 60, 90, 120].map((m) {
              final selected = _plannedMinutes == m;
              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(right: 6),
                  child: GestureDetector(
                    onTap: () => setState(() => _plannedMinutes = m),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 150),
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(color: selected ? AppColors.primary : AppColors.darkCard, borderRadius: BorderRadius.circular(10), border: Border.all(color: selected ? AppColors.primary : AppColors.darkBorder)),
                      child: Text(m >= 60 ? '${m ~/ 60}h' : '${m}m', textAlign: TextAlign.center, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: selected ? Colors.white : AppColors.darkMuted)),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: AppSpacing.lg),
          RevCard(
            color: AppColors.darkCard,
            borderColor: AppColors.darkBorder,
            child: Row(
              children: [
                Container(width: 42, height: 42, decoration: BoxDecoration(color: _focusMode ? AppColors.primary.withValues(alpha: 0.18) : AppColors.darkBorder, borderRadius: BorderRadius.circular(12)), child: Icon(Icons.shield_rounded, color: _focusMode ? AppColors.primary : AppColors.darkMuted, size: 20)),
                const SizedBox(width: AppSpacing.md),
                const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('집중 모드', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: Colors.white)),
                  Text('화이트리스트 외 앱 전환 차단', style: TextStyle(fontSize: 12, color: AppColors.darkMuted)),
                ])),
                Switch(value: _focusMode, onChanged: (v) => setState(() => _focusMode = v), activeThumbColor: AppColors.primary),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          ElevatedButton.icon(onPressed: _toggleTimer, icon: const Icon(Icons.play_arrow_rounded), label: const Text('공부 시작')),
        ],
      ),
    );
  }

  Widget _buildActiveSession() {
    final subject = _subject!;
    return Column(
      children: [
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              RevChip(label: '${subject.name} · $_material', color: AppColors.darkCard, textColor: Colors.white, borderColor: AppColors.darkBorder, icon: Icons.circle),
              const SizedBox(height: AppSpacing.xl),
              AnimatedBuilder(
                animation: _pulseAnim,
                builder: (_, child) => Transform.scale(scale: _running ? _pulseAnim.value : 1, child: child),
                child: Container(
                  width: 236,
                  height: 236,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.darkCard,
                    border: Border.all(color: subject.color, width: 3),
                    boxShadow: _running ? [BoxShadow(color: subject.color.withValues(alpha: 0.25), blurRadius: 28, spreadRadius: 5)] : null,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(_timeDisplay, style: const TextStyle(fontSize: 58, fontWeight: FontWeight.w900, color: Colors.white, letterSpacing: 0)),
                      const SizedBox(height: 6),
                      Text(_running ? '집중 잠금 ON' : '일시정지', style: const TextStyle(fontSize: 12, color: AppColors.darkMuted, fontWeight: FontWeight.w700)),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xxl),
                child: Column(
                  children: [
                    RevProgressBar(value: _progress, color: subject.color, backgroundColor: AppColors.darkCard, height: 8),
                    const SizedBox(height: AppSpacing.sm),
                    Text('목표 $_plannedMinutes분 · ${(_progress * 100).round()}% 완료', style: const TextStyle(fontSize: 12, color: AppColors.darkMuted)),
                  ],
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(AppSpacing.lg, 0, AppSpacing.lg, AppSpacing.xl),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _ControlButton(icon: Icons.stop_rounded, label: '종료', onTap: _endSession, color: AppColors.error),
              const SizedBox(width: AppSpacing.xl),
              GestureDetector(
                onTap: _toggleTimer,
                child: Container(width: 72, height: 72, decoration: BoxDecoration(color: _running ? subject.color : AppColors.darkCard, shape: BoxShape.circle, border: Border.all(color: subject.color, width: 2)), child: Icon(_running ? Icons.pause_rounded : Icons.play_arrow_rounded, color: _running ? Colors.white : subject.color, size: 34)),
              ),
              const SizedBox(width: AppSpacing.xl),
              _ControlButton(icon: Icons.camera_alt_rounded, label: '촬영', onTap: () => context.push('/study-proof'), color: AppColors.primary),
            ],
          ),
        ),
      ],
    );
  }
}

class _ControlButton extends StatelessWidget {
  const _ControlButton({required this.icon, required this.label, required this.onTap, required this.color});
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(width: 48, height: 48, decoration: BoxDecoration(color: color.withValues(alpha: 0.15), shape: BoxShape.circle), child: Icon(icon, color: color, size: 22)),
          const SizedBox(height: 6),
          Text(label, style: TextStyle(fontSize: 11, color: color, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}

class _SessionResultSheet extends StatefulWidget {
  const _SessionResultSheet({required this.subject, required this.elapsedSeconds, required this.onClose});
  final Subject subject;
  final int elapsedSeconds;
  final VoidCallback onClose;

  @override
  State<_SessionResultSheet> createState() => _SessionResultSheetState();
}

class _SessionResultSheetState extends State<_SessionResultSheet> {
  int _understanding = 1;
  int _focus = 1;
  int _wrongCount = 3;

  @override
  Widget build(BuildContext context) {
    final m = (widget.elapsedSeconds % 3600) ~/ 60;
    final s = widget.elapsedSeconds % 60;
    final timeStr = m > 0 ? '$m분 $s초' : '$s초';
    return Container(
      decoration: const BoxDecoration(color: AppColors.darkSurface, borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      padding: EdgeInsets.only(left: AppSpacing.lg, right: AppSpacing.lg, top: AppSpacing.lg, bottom: MediaQuery.of(context).viewInsets.bottom + AppSpacing.xl),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(child: Container(width: 38, height: 4, decoration: BoxDecoration(color: AppColors.darkBorder, borderRadius: BorderRadius.circular(2)))),
          const SizedBox(height: AppSpacing.xl),
          Row(
            children: [
              Container(width: 48, height: 48, decoration: BoxDecoration(color: widget.subject.color.withValues(alpha: 0.18), borderRadius: BorderRadius.circular(14)), child: Icon(Icons.check_rounded, color: widget.subject.color, size: 24)),
              const SizedBox(width: AppSpacing.md),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text('세션 평가', style: TextStyle(fontSize: 19, fontWeight: FontWeight.w900, color: Colors.white)),
                Text('${widget.subject.name} · $timeStr', style: const TextStyle(fontSize: 13, color: AppColors.darkMuted)),
              ])),
            ],
          ),
          const SizedBox(height: AppSpacing.xl),
          const Text('이해도', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: Colors.white)),
          const SizedBox(height: AppSpacing.sm),
          RevSegmentedControl(labels: const ['어려움', '보통', '좋음'], selectedIndex: _understanding, onChanged: (v) => setState(() => _understanding = v), dark: true),
          const SizedBox(height: AppSpacing.lg),
          const Text('집중도', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: Colors.white)),
          const SizedBox(height: AppSpacing.sm),
          RevSegmentedControl(labels: const ['흔들림', '보통', '몰입'], selectedIndex: _focus, onChanged: (v) => setState(() => _focus = v), dark: true),
          const SizedBox(height: AppSpacing.lg),
          Row(
            children: [
              const Expanded(child: Text('오답 개수', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: Colors.white))),
              IconButton(onPressed: () => setState(() => _wrongCount = _wrongCount > 0 ? _wrongCount - 1 : 0), icon: const Icon(Icons.remove_circle_outline_rounded)),
              Text('$_wrongCount', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: Colors.white)),
              IconButton(onPressed: () => setState(() => _wrongCount++), icon: const Icon(Icons.add_circle_outline_rounded)),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          ElevatedButton(onPressed: widget.onClose, child: const Text('저장하고 복습 예약')),
          const SizedBox(height: AppSpacing.sm),
          OutlinedButton(onPressed: () => Navigator.pop(context), child: const Text('나중에')),
        ],
      ),
    );
  }
}

InputDecoration _darkInput(String hint) {
  return InputDecoration(
    hintText: hint,
    hintStyle: const TextStyle(color: AppColors.darkMuted),
    filled: true,
    fillColor: AppColors.darkCard,
    border: OutlineInputBorder(borderRadius: AppRadius.cardBR, borderSide: const BorderSide(color: AppColors.darkBorder)),
    enabledBorder: OutlineInputBorder(borderRadius: AppRadius.cardBR, borderSide: const BorderSide(color: AppColors.darkBorder)),
    focusedBorder: OutlineInputBorder(borderRadius: AppRadius.cardBR, borderSide: const BorderSide(color: AppColors.primary, width: 2)),
  );
}