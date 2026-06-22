import 'package:go_router/go_router.dart';
import '../app_session.dart';
import '../../features/auth/login_screen.dart';
import '../../features/splash/splash_screen.dart';
import '../../features/onboarding/onboarding_screen.dart';
import '../../features/friends/friends_screen.dart';
import '../../features/shell/shell_screen.dart';
import '../../features/home/home_screen.dart';
import '../../features/schedule/schedule_screen.dart';
import '../../features/session/session_screen.dart';
import '../../features/exam/exam_screen.dart';
import '../../features/together/together_screen.dart';
import '../../features/portfolio/portfolio_screen.dart';
import '../../features/stats/stats_screen.dart';
import '../../features/review/review_screen.dart';
import '../../features/settings/settings_screen.dart';
import '../../features/experience/experience_screens.dart';

final appRouter = GoRouter(
  initialLocation: '/splash',
  refreshListenable: AppSession.instance,
  redirect: (context, state) {
    final s = AppSession.instance;
    final loc = state.matchedLocation;
    if (loc == '/splash') return null; // 스플래시는 스스로 분기
    if (!s.loggedIn) return loc == '/login' ? null : '/login';
    if (!s.onboarded) return loc == '/onboarding' ? null : '/onboarding';
    if (loc == '/login' || loc == '/onboarding') return '/home';
    return null;
  },
  routes: [
    GoRoute(path: '/splash', builder: (context, state) => const SplashScreen()),
    GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
    GoRoute(path: '/onboarding', builder: (context, state) => const OnboardingScreen()),
    ShellRoute(
      builder: (context, state, child) => ShellScreen(child: child),
      routes: [
        GoRoute(path: '/home', builder: (ctx, st) => const HomeScreen()),
        GoRoute(path: '/schedule', builder: (ctx, st) => const ScheduleScreen()),
        GoRoute(path: '/session', builder: (ctx, st) => const SessionScreen()),
        GoRoute(path: '/exam', builder: (ctx, st) => const ExamScreen()),
        GoRoute(path: '/together', builder: (ctx, st) => const TogetherScreen()),
        GoRoute(path: '/portfolio', builder: (ctx, st) => const PortfolioScreen()),
        GoRoute(path: '/stats', builder: (ctx, st) => const StatsScreen()),
        GoRoute(path: '/review', builder: (ctx, st) => const ReviewScreen()),
        GoRoute(path: '/settings', builder: (ctx, st) => const SettingsScreen()),
      ],
    ),
    GoRoute(path: '/focus-lock', builder: (ctx, st) => const FocusLockScreen()),
    GoRoute(path: '/study-proof', builder: (ctx, st) => const StudyProofScreen()),
    GoRoute(path: '/battle', builder: (ctx, st) => const GroupBattleScreen()),
    GoRoute(path: '/team-style', builder: (ctx, st) => const TeamStyleScreen()),
    GoRoute(path: '/school-battle', builder: (ctx, st) => const SchoolBattleScreen()),
    GoRoute(path: '/dayframe', builder: (ctx, st) => const DayFrameScreen()),
    GoRoute(path: '/lock-widget', builder: (ctx, st) => const LockWidgetScreen()),
    GoRoute(path: '/notifications', builder: (ctx, st) => const NotificationTimelineScreen()),
    GoRoute(path: '/friends', builder: (ctx, st) => const FriendsScreen()),
  ],
);