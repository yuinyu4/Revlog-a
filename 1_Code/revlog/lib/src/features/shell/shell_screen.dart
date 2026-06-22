import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_theme.dart';
import '../tutorial/tutorial.dart';

class ShellScreen extends StatefulWidget {
  const ShellScreen({super.key, required this.child});
  final Widget child;

  @override
  State<ShellScreen> createState() => _ShellScreenState();
}

class _ShellScreenState extends State<ShellScreen> {
  static const _tabs = [
    _TabItem(icon: Icons.home_rounded, label: '홈', path: '/home'),
    _TabItem(icon: Icons.calendar_today_rounded, label: '시간표', path: '/schedule'),
    _TabItem(icon: Icons.play_circle_rounded, label: '세션', path: '/session'),
    _TabItem(icon: Icons.assignment_rounded, label: '시험', path: '/exam'),
    _TabItem(icon: Icons.groups_rounded, label: '함께', path: '/together'),
  ];

  final List<GlobalKey> _tabKeys = List.generate(5, (_) => GlobalKey());

  @override
  void initState() {
    super.initState();
    // 온보딩 직후 1회 가이드 투어 시작.
    WidgetsBinding.instance.addPostFrameCallback((_) => TutorialController.instance.maybeStart());
  }

  int _currentIndex(BuildContext context) {
    final location = GoRouterState.of(context).uri.toString();
    for (int i = 0; i < _tabs.length; i++) {
      if (location.startsWith(_tabs[i].path)) return i;
    }
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    final idx = _currentIndex(context);
    // 홈이 아닌 탭에서 뒤로가기 → 홈으로. 홈에서는 시스템이 앱 종료를 처리.
    return PopScope(
      canPop: idx == 0,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) context.go('/home');
      },
      child: Stack(
        children: [
          _buildScaffold(context, idx),
          TutorialOverlay(tabKeys: _tabKeys),
        ],
      ),
    );
  }

  Widget _buildScaffold(BuildContext context, int idx) {
    return Scaffold(
      body: widget.child,
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: AppColors.white,
          border: Border(top: BorderSide(color: AppColors.border, width: 1)),
        ),
        child: SafeArea(
          child: SizedBox(
            height: 60,
            child: Row(
              children: List.generate(_tabs.length, (i) {
                final tab = _tabs[i];
                final selected = i == idx;
                final isCenter = i == 2;

                if (isCenter) {
                  return Expanded(
                    child: KeyedSubtree(
                      key: _tabKeys[i],
                      child: GestureDetector(
                      onTap: () => context.go(tab.path),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: selected ? AppColors.primary : AppColors.primarySoft,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              tab.icon,
                              size: 22,
                              color: selected ? Colors.white : AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    ),
                  );
                }

                return Expanded(
                  child: KeyedSubtree(
                    key: _tabKeys[i],
                    child: GestureDetector(
                    onTap: () => context.go(tab.path),
                    behavior: HitTestBehavior.opaque,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 150),
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                          decoration: BoxDecoration(
                            color: selected ? AppColors.primarySoft : Colors.transparent,
                            borderRadius: AppRadius.chipBR,
                          ),
                          child: Icon(
                            tab.icon,
                            size: 22,
                            color: selected ? AppColors.primary : AppColors.muted,
                          ),
                        ),
                        const SizedBox(height: 2),
                        AnimatedDefaultTextStyle(
                          duration: const Duration(milliseconds: 150),
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                            color: selected ? AppColors.primary : AppColors.muted,
                          ),
                          child: Text(tab.label),
                        ),
                      ],
                    ),
                  ),
                  ),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}

class _TabItem {
  const _TabItem({required this.icon, required this.label, required this.path});
  final IconData icon;
  final String label;
  final String path;
}
