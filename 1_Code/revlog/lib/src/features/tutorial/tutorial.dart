import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/app_session.dart';
import '../../core/theme/app_theme.dart';

class TutorialStep {
  final String path;
  final IconData icon;
  final String title;
  final String body;
  const TutorialStep(this.path, this.icon, this.title, this.body);
}

/// 온보딩 직후 1회, 5개 탭을 이동하며 보여주는 가이드 투어.
class TutorialController extends ChangeNotifier {
  TutorialController._();
  static final TutorialController instance = TutorialController._();

  static const steps = <TutorialStep>[
    TutorialStep('/home', Icons.home_rounded, '홈', '오늘 할 일과 완료·남은 일정, 그리고 내 경쟁 순위를 한눈에 봐요.'),
    TutorialStep('/schedule', Icons.calendar_today_rounded, '시간표', '공부 블록을 계획하고 하루/주 단위 시간표로 관리해요.'),
    TutorialStep('/session', Icons.play_circle_rounded, '세션', '타이머와 집중 잠금으로 몰입하고, 끝나면 인증·평가해요.'),
    TutorialStep('/exam', Icons.assignment_rounded, '시험', '약점 단원부터 자동으로 정렬해 시험을 효율적으로 대비해요.'),
    TutorialStep('/together', Icons.groups_rounded, '함께', "리그 승급과 그룹·학교 대항전으로 '이겨야지' 동기를 얻어요."),
  ];

  bool active = false;
  bool _consumed = false;
  int index = 0;

  /// 온보딩 완료 + 튜토리얼 미완료일 때 1회 시작.
  void maybeStart() {
    if (_consumed) return;
    if (AppSession.instance.onboarded && !AppSession.instance.tutorialDone) {
      _consumed = true;
      active = true;
      index = 0;
      notifyListeners();
    }
  }

  void next(BuildContext context) {
    if (index < steps.length - 1) {
      index++;
      context.go(steps[index].path);
      notifyListeners();
    } else {
      finish(context);
    }
  }

  void finish(BuildContext context) {
    active = false;
    notifyListeners();
    AppSession.instance.completeTutorial();
    context.go('/home');
  }
}

class TutorialOverlay extends StatefulWidget {
  const TutorialOverlay({super.key, required this.tabKeys});
  final List<GlobalKey> tabKeys;

  @override
  State<TutorialOverlay> createState() => _TutorialOverlayState();
}

class _TutorialOverlayState extends State<TutorialOverlay> {
  final TutorialController _ctrl = TutorialController.instance;
  Rect? _hole;

  @override
  void initState() {
    super.initState();
    _ctrl.addListener(_onChange);
  }

  @override
  void dispose() {
    _ctrl.removeListener(_onChange);
    super.dispose();
  }

  void _onChange() {
    if (_ctrl.active) _scheduleMeasure();
    if (mounted) setState(() {});
  }

  void _scheduleMeasure() {
    WidgetsBinding.instance.addPostFrameCallback((_) => _measure());
  }

  void _measure() {
    if (!_ctrl.active || !mounted) return;
    final ctx = widget.tabKeys[_ctrl.index].currentContext;
    if (ctx == null) return;
    final box = ctx.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize) return;
    final rect = box.localToGlobal(Offset.zero) & box.size;
    if (rect != _hole) setState(() => _hole = rect);
  }

  @override
  Widget build(BuildContext context) {
    if (!_ctrl.active) return const SizedBox.shrink();
    // 첫 표시/탭 전환 직후 측정.
    _scheduleMeasure();
    final ctrl = _ctrl;
    final step = TutorialController.steps[ctrl.index];
    final isLast = ctrl.index == TutorialController.steps.length - 1;
    return Positioned.fill(
      child: Material(
        type: MaterialType.transparency,
        child: Stack(
          children: [
            Positioned.fill(child: CustomPaint(painter: _SpotlightPainter(_hole))),
            SafeArea(
              child: Column(
                children: [
                  const Spacer(),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(AppSpacing.lg, 0, AppSpacing.lg, 80),
                    child: Container(
                      padding: const EdgeInsets.all(AppSpacing.xl),
                      decoration: BoxDecoration(color: AppColors.white, borderRadius: AppRadius.cardLargeBR),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(children: [
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(color: AppColors.primarySoft, borderRadius: BorderRadius.circular(12)),
                              child: Icon(step.icon, color: AppColors.primary, size: 22),
                            ),
                            const SizedBox(width: AppSpacing.md),
                            Text(step.title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: AppColors.ink)),
                            const Spacer(),
                            Text('${ctrl.index + 1}/${TutorialController.steps.length}', style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: AppColors.muted)),
                          ]),
                          const SizedBox(height: AppSpacing.md),
                          Text(step.body, style: const TextStyle(fontSize: 14, color: AppColors.graphite, height: 1.5)),
                          const SizedBox(height: AppSpacing.lg),
                          Row(children: List.generate(TutorialController.steps.length, (i) => Container(
                            width: i == ctrl.index ? 18 : 6,
                            height: 6,
                            margin: const EdgeInsets.only(right: 5),
                            decoration: BoxDecoration(color: i == ctrl.index ? AppColors.primary : AppColors.border, borderRadius: BorderRadius.circular(3)),
                          ))),
                          const SizedBox(height: AppSpacing.lg),
                          Row(children: [
                            TextButton(
                              onPressed: () => ctrl.finish(context),
                              child: const Text('건너뛰기', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.muted)),
                            ),
                            const Spacer(),
                            ElevatedButton(
                              onPressed: () => ctrl.next(context),
                              style: ElevatedButton.styleFrom(minimumSize: const Size(120, 48)),
                              child: Text(isLast ? '시작하기' : '다음'),
                            ),
                          ]),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SpotlightPainter extends CustomPainter {
  _SpotlightPainter(this.hole);
  final Rect? hole;

  @override
  void paint(Canvas canvas, Size size) {
    final full = Offset.zero & size;
    final scrim = Paint()..color = Colors.black.withValues(alpha: 0.62);
    if (hole == null) {
      canvas.drawRect(full, scrim);
      return;
    }
    final rrect = RRect.fromRectAndRadius(hole!.inflate(6), const Radius.circular(14));
    canvas.saveLayer(full, Paint());
    canvas.drawRect(full, scrim);
    canvas.drawRRect(rrect, Paint()..blendMode = BlendMode.clear);
    canvas.restore();
    canvas.drawRRect(rrect, Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..color = AppColors.primary);
  }

  @override
  bool shouldRepaint(_SpotlightPainter old) => old.hole != hole;
}
