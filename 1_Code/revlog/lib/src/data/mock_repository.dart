import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../core/theme/app_theme.dart';
import '../domain/models.dart';

class MockRepository {
  static final instance = MockRepository._();
  MockRepository._();

  SharedPreferences? _prefs;

  UserProfile user = const UserProfile(
    id: 'user_01',
    name: '김은찬',
    school: '서울고등학교',
    grade: 2,
    className: '3반',
    target: '서울대학교 컴퓨터공학과',
    streakDays: 23,
    privacyScope: PrivacyScope.friends,
    totalStudyMinutes: 18420,
    points: 1260,
    verifyStatus: '검토중',
  );

  final subjects = <Subject>[
    Subject(id: 'math', name: '수학', color: AppColors.primary, todayMinutes: 85, goalMinutes: 120, weekMinutes: 480),
    Subject(id: 'english', name: '영어', color: AppColors.success, todayMinutes: 45, goalMinutes: 90, weekMinutes: 360),
    Subject(id: 'korean', name: '국어', color: AppColors.warning, todayMinutes: 30, goalMinutes: 60, weekMinutes: 240),
    Subject(id: 'science', name: '물리학I', color: Color(0xFFAB47BC), todayMinutes: 0, goalMinutes: 90, weekMinutes: 270),
    Subject(id: 'history', name: '한국사', color: Color(0xFF26C6DA), todayMinutes: 20, goalMinutes: 45, weekMinutes: 135),
  ];

  List<StudyPlan> getPlansForDate(DateTime date) {
    final now = DateTime.now();
    return [
      StudyPlan(
        id: 'p1',
        subjectId: 'math',
        subjectName: '수학',
        subjectColor: AppColors.primary,
        title: '수능특강 수학 Ⅱ — 7단원 적분',
        startsAt: DateTime(date.year, date.month, date.day, 9),
        plannedMinutes: 90,
        status: SessionStatus.completed,
      ),
      StudyPlan(
        id: 'p2',
        subjectId: 'english',
        subjectName: '영어',
        subjectColor: AppColors.success,
        title: '수능완성 영어 — 유형별 독해 실전',
        startsAt: DateTime(date.year, date.month, date.day, 11),
        plannedMinutes: 60,
        status: SessionStatus.completed,
      ),
      StudyPlan(
        id: 'p3',
        subjectId: 'math',
        subjectName: '수학',
        subjectColor: AppColors.primary,
        title: '확률과 통계 문제풀이',
        startsAt: DateTime(date.year, date.month, date.day, 14),
        plannedMinutes: 90,
        isExamLinked: true,
        status: now.hour >= 14 ? SessionStatus.inProgress : SessionStatus.planned,
      ),
      StudyPlan(
        id: 'p4',
        subjectId: 'science',
        subjectName: '물리학I',
        subjectColor: Color(0xFFAB47BC),
        title: '전기와 자기 개념정리',
        startsAt: DateTime(date.year, date.month, date.day, 16, 30),
        plannedMinutes: 60,
        isExamLinked: true,
        status: SessionStatus.planned,
      ),
      StudyPlan(
        id: 'p5',
        subjectId: 'korean',
        subjectName: '국어',
        subjectColor: AppColors.warning,
        title: '문학 작품분석 — 현대시',
        startsAt: DateTime(date.year, date.month, date.day, 18),
        plannedMinutes: 45,
        status: SessionStatus.planned,
      ),
    ];
  }

  final nextActions = const <NextAction>[
    NextAction(
      title: '이차함수 오답 3개 다시 풀기',
      detail: '이해도 2.0 · 오답 3회',
      statusLabel: '위험',
      statusColor: AppColors.error,
      icon: Icons.warning_amber_rounded,
    ),
    NextAction(
      title: '영단어 30개 복습',
      detail: '오늘이 최적 복습일',
      statusLabel: '복습 예약',
      statusColor: AppColors.primary,
      icon: Icons.replay_rounded,
    ),
    NextAction(
      title: '물리 운동법칙 정리',
      detail: '3일 미복습',
      statusLabel: '주의',
      statusColor: AppColors.warning,
      icon: Icons.bolt_rounded,
    ),
  ];

  final List<ExamSchedule> exams = [
    ExamSchedule(
      id: 'e1',
      title: '2학기 중간고사',
      subject: '수학·영어·국어·물리학I·한국사',
      date: DateTime.now().add(const Duration(days: 18)),
      riskLabel: '위험',
      riskColor: AppColors.error,
      weakAreas: ['확률과 통계', '물리학I 전자기', '현대문학'],
      units: const [
        ExamUnit(name: '확률과 통계', masteryPct: 38, statusLabel: '위험', statusColor: AppColors.error, evidence: '이해도 2.0 · 오답 12개 · 5일 미복습'),
        ExamUnit(name: '물리학I 전자기', masteryPct: 46, statusLabel: '주의', statusColor: AppColors.warning, evidence: '오답 7개 · 최근 세션 집중률 61%'),
        ExamUnit(name: '현대문학', masteryPct: 58, statusLabel: '주의', statusColor: AppColors.warning, evidence: '분석 노트 3개 미완료'),
        ExamUnit(name: '영어 빈칸추론', masteryPct: 72, statusLabel: '관리', statusColor: AppColors.success, evidence: '최근 복습 완료 · 오답 2개'),
      ],
    ),
    ExamSchedule(
      id: 'e2',
      title: '9월 모의고사',
      subject: '전 과목',
      date: DateTime.now().add(const Duration(days: 52)),
      riskLabel: '보통',
      riskColor: AppColors.warning,
      weakAreas: ['영어 빈칸추론', '수학 미적분'],
      units: const [
        ExamUnit(name: '영어 빈칸추론', masteryPct: 55, statusLabel: '주의', statusColor: AppColors.warning, evidence: '고난도 유형 오답 8개'),
        ExamUnit(name: '수학 미적분', masteryPct: 64, statusLabel: '관리', statusColor: AppColors.success, evidence: '이번 주 2회 복습 완료'),
      ],
    ),
    ExamSchedule(
      id: 'e3',
      title: '2026 수능',
      subject: '전 과목',
      date: DateTime(2026, 11, 12),
      riskLabel: '준비중',
      riskColor: AppColors.primary,
      weakAreas: [],
    ),
  ];

  final List<FriendStudyStatus> friends = <FriendStudyStatus>[
    FriendStudyStatus(id: 'f1', name: '박지수', schoolClass: '2-3', currentSubject: '수학', todayMinutes: 143, isLive: true, rank: 1),
    FriendStudyStatus(id: 'f2', name: '이민준', schoolClass: '2-3', currentSubject: '영어', todayMinutes: 127, isLive: true, rank: 2),
    FriendStudyStatus(id: 'f3', name: '최서연', schoolClass: '2-1', todayMinutes: 98, rank: 4),
    FriendStudyStatus(id: 'f4', name: '정하은', schoolClass: '2-2', currentSubject: '물리학I', todayMinutes: 76, isLive: true, rank: 6),
    FriendStudyStatus(id: 'f5', name: '김도현', schoolClass: '2-4', todayMinutes: 45, rank: 9),
  ];

  // 친구 추천(같은 반/학교) — addFriend 시 friends로 이동.
  final List<FriendSuggestion> friendSuggestions = <FriendSuggestion>[
    FriendSuggestion(id: 's1', name: '오태양', schoolClass: '2-3', handle: '@taeyang', mutualCount: 4, reason: '같은 반'),
    FriendSuggestion(id: 's2', name: '한지우', schoolClass: '2-3', handle: '@jiwoo', mutualCount: 3, reason: '같은 반'),
    FriendSuggestion(id: 's3', name: '윤서아', schoolClass: '2-5', handle: '@seoa', mutualCount: 2, reason: '같은 학교'),
    FriendSuggestion(id: 's4', name: '강민서', schoolClass: '2-1', handle: '@minseo', mutualCount: 1, reason: '같은 학교'),
  ];

  // 받은 친구 요청 — 수락 시 friends로 이동.
  final List<FriendSuggestion> friendRequests = <FriendSuggestion>[
    FriendSuggestion(id: 'rq1', name: '장하준', schoolClass: '2-3', handle: '@hajun', mutualCount: 5, reason: '같은 반'),
    FriendSuggestion(id: 'rq2', name: '문가영', schoolClass: '2-6', handle: '@gayoung', mutualCount: 2, reason: '같은 학교'),
  ];

  // 내가 보낸 요청(대기중) 추천친구 id.
  final Set<String> sentRequests = <String>{};

  void addFriend(FriendSuggestion s) {
    friends.add(FriendStudyStatus(id: s.id, name: s.name, schoolClass: s.schoolClass, todayMinutes: 0, isLive: false, rank: 0));
    friendSuggestions.removeWhere((x) => x.id == s.id);
    _saveFriends();
  }

  void sendRequest(FriendSuggestion s) {
    sentRequests.add(s.id);
    _prefs?.setStringList('store.sentRequests', sentRequests.toList());
  }

  void acceptRequest(FriendSuggestion s) {
    addFriend(s);
    friendRequests.removeWhere((x) => x.id == s.id);
    _saveFriends();
  }

  void declineRequest(FriendSuggestion s) {
    friendRequests.removeWhere((x) => x.id == s.id);
    _saveFriends();
  }

  void updateProfile({String? name, String? school, int? grade, String? className}) {
    user = user.copyWith(name: name, school: school, grade: grade, className: className);
    _prefs?.setString('store.profile', jsonEncode({
      'name': user.name,
      'school': user.school,
      'grade': user.grade,
      'className': user.className,
    }));
  }

  // ── 로컬 영속 (shared_preferences JSON) ──
  // 앱 재시작 시에도 친구·프로필이 유지되도록 한다.
  // 규모가 커지면 이 한 곳만 drift/isar로 교체하면 된다.
  void _saveFriends() {
    _prefs?.setString('store.friends', jsonEncode(friends.map((f) => f.toMap()).toList()));
    _prefs?.setString('store.friendRequests', jsonEncode(friendRequests.map((r) => r.toMap()).toList()));
    _prefs?.setString('store.friendSuggestions', jsonEncode(friendSuggestions.map((r) => r.toMap()).toList()));
  }

  Future<void> loadPersisted() async {
    final prefs = await SharedPreferences.getInstance();
    _prefs = prefs;

    final profileStr = prefs.getString('store.profile');
    if (profileStr != null) {
      final m = jsonDecode(profileStr) as Map<String, dynamic>;
      user = user.copyWith(name: m['name'] as String?, school: m['school'] as String?, grade: m['grade'] as int?, className: m['className'] as String?);
    }

    final friendsStr = prefs.getString('store.friends');
    if (friendsStr != null) {
      friends
        ..clear()
        ..addAll((jsonDecode(friendsStr) as List).map((e) => FriendStudyStatus.fromMap(e as Map<String, dynamic>)));
    }

    final reqStr = prefs.getString('store.friendRequests');
    if (reqStr != null) {
      friendRequests
        ..clear()
        ..addAll((jsonDecode(reqStr) as List).map((e) => FriendSuggestion.fromMap(e as Map<String, dynamic>)));
    }

    final sugStr = prefs.getString('store.friendSuggestions');
    if (sugStr != null) {
      friendSuggestions
        ..clear()
        ..addAll((jsonDecode(sugStr) as List).map((e) => FriendSuggestion.fromMap(e as Map<String, dynamic>)));
    }

    final sent = prefs.getStringList('store.sentRequests');
    if (sent != null) sentRequests.addAll(sent);
  }

  List<LeaderboardEntry> getClassLeaderboard() => const [
    LeaderboardEntry(rank: 1, name: '박지수', scopeLabel: '2-3', minutes: 143, isLive: true, delta: 2),
    LeaderboardEntry(rank: 2, name: '이민준', scopeLabel: '2-3', minutes: 127, isLive: true, delta: -1),
    LeaderboardEntry(rank: 3, name: '김은찬', scopeLabel: '2-3', minutes: 112, isMe: true, isLive: true, delta: 3),
    LeaderboardEntry(rank: 4, name: '최서연', scopeLabel: '2-1', minutes: 98),
    LeaderboardEntry(rank: 5, name: '오태양', scopeLabel: '2-3', minutes: 87, isLive: true, delta: 1),
    LeaderboardEntry(rank: 6, name: '정하은', scopeLabel: '2-2', minutes: 76, isLive: true, delta: -2),
    LeaderboardEntry(rank: 7, name: '한소희', scopeLabel: '2-1', minutes: 65),
  ];

  // 골드 리그 순위(주간 누적, 분 단위). 본인 2위·추격 중. 목업 기준.
  List<LeaderboardEntry> getLeagueLeaderboard() => const [
    LeaderboardEntry(rank: 1, name: '재민', scopeLabel: '골드', minutes: 978, isLive: true, delta: 0), // 16.3h
    LeaderboardEntry(rank: 2, name: '은찬', scopeLabel: '골드', minutes: 852, isMe: true, isLive: true, delta: 1), // 14.2h
    LeaderboardEntry(rank: 3, name: '지호', scopeLabel: '골드', minutes: 744, delta: 0), // 12.4h
    LeaderboardEntry(rank: 4, name: '도윤', scopeLabel: '골드', minutes: 690, delta: 1),
    LeaderboardEntry(rank: 5, name: '시우', scopeLabel: '골드', minutes: 612, isLive: true, delta: -1),
    LeaderboardEntry(rank: 6, name: '서아', scopeLabel: '골드', minutes: 540, delta: 2),
    LeaderboardEntry(rank: 7, name: '서연', scopeLabel: '골드', minutes: 366, delta: -3), // 6.1h
  ];

  // 전국 학교 순위(주간 누적). 우리 학교 = 한빛고 4위. 목업 기준.
  List<LeaderboardEntry> getSchoolLeaderboard() => const [
    LeaderboardEntry(rank: 1, name: '선유고', scopeLabel: '전국', subLabel: '서울', participants: 389, minutes: 578400, delta: 0), // 9,640h
    LeaderboardEntry(rank: 2, name: '한터고', scopeLabel: '전국', subLabel: '부산', participants: 451, minutes: 550800, delta: 1), // 9,180h
    LeaderboardEntry(rank: 3, name: '대성고', scopeLabel: '전국', subLabel: '대구', participants: 398, minutes: 523800, delta: -1), // 8,730h
    LeaderboardEntry(rank: 4, name: '한빛고', scopeLabel: '우리 학교', subLabel: '경기', participants: 412, minutes: 505200, isMe: true, delta: 2), // 8,420h
    LeaderboardEntry(rank: 5, name: '세종고', scopeLabel: '전국', subLabel: '인천', participants: 367, minutes: 474600, delta: -1), // 7,910h
  ];

  LeagueInfo get leagueInfo => LeagueInfo(
    tier: LeagueTier.gold,
    rank: 2,
    totalMembers: 30,
    weeklyMinutes: 852, // 14.2h
    promoteCount: 7,
    demoteCount: 5,
    daysUntilReset: 2,
    rankDelta: 1,
    gapMinutesToPromote: 126, // 1위 재민(978) - 본인(852) = 2.1h
    members: getLeagueLeaderboard(),
  );

  final battle = const GroupBattle(
    id: 'b1',
    title: '오늘 하루 전투',
    myTeamName: '한빛고',
    opponentTeamName: '대성고',
    mySubLabel: '새벽반 · 6명',
    opponentSubLabel: '질주반 · 7명',
    myMinutes: 3744, // 62.4h
    opponentMinutes: 3492, // 58.2h
    countdown: '2일 06:14',
    reward: "승리 시 +50 XP · '한빛고전' 승리 배지 획득",
    roster: [
      BattleMember(name: '재민', minutes: 978, isMvp: true), // 16.3h
      BattleMember(name: '은찬', minutes: 852, isMe: true), // 14.2h
      BattleMember(name: '하준', minutes: 606), // 10.1h
      BattleMember(name: '유나', minutes: 468), // 7.8h
    ],
  );

  final schoolBattle = const SchoolBattleSummary(
    schoolName: '한빛고등학교',
    region: '경기',
    participants: 412,
    nationalRank: 4,
    rankDelta: 2,
    totalSchools: 1284,
    weeklyMinutes: 505200, // 8,420h
    nextSchoolName: '대성고',
    nextRank: 3,
    nextSchoolGap: 18600, // 310h
    myContribution: 852, // 14.2h
    myClassRankText: '교내 12위 / 412명',
  );

  final wrongAnswers = const <WrongAnswer>[
    WrongAnswer(
      id: 'w1',
      subjectName: '수학',
      subjectColor: AppColors.primary,
      unit: '확률과 통계',
      problemLabel: '6월 모의 21번',
      cause: '개념',
      masteryPct: 38,
      coachHint: '조건부 확률 표를 먼저 그리고 식을 세워보세요.',
    ),
    WrongAnswer(
      id: 'w2',
      subjectName: '영어',
      subjectColor: AppColors.success,
      unit: '빈칸추론',
      problemLabel: '9월 모의 35번',
      cause: '시간',
      masteryPct: 44,
      coachHint: '문장 간 대조어와 결론 문장을 먼저 표시하세요.',
    ),
  ];

  final reviewTasks = <ReviewTask>[
    ReviewTask(id: 'r1', subjectName: '수학', subjectColor: AppColors.primary, title: '확률과 통계 — 조건부 확률 오답', reviewAt: DateTime.now(), confidence: 2, isWrongAnswer: true, cause: '개념', masteryPct: 38),
    ReviewTask(id: 'r2', subjectName: '영어', subjectColor: AppColors.success, title: '빈칸 추론 유형 — 9월 모의 35번', reviewAt: DateTime.now(), confidence: 1, isWrongAnswer: true, cause: '시간', masteryPct: 44),
    ReviewTask(id: 'r3', subjectName: '국어', subjectColor: AppColors.warning, title: '윤동주 시 분석 노트', reviewAt: DateTime.now().add(const Duration(days: 1)), confidence: 3, masteryPct: 66),
    ReviewTask(id: 'r4', subjectName: '물리학I', subjectColor: Color(0xFFAB47BC), title: '전기장 개념 정리', reviewAt: DateTime.now().add(const Duration(days: 2)), confidence: 2, masteryPct: 52),
  ];

  final portfolio = const <PortfolioSection>[
    PortfolioSection(title: '핵심 학습 자료', completionPercent: 67, summary: '수능특강 3권 · 수능완성 1권 · EBS 클리어 수학', details: ['수능특강 수학Ⅱ 완료', '수능특강 영어 완료', '수능완성 영어 진행중', '수능특강 국어 진행중'], color: AppColors.primary),
    PortfolioSection(title: '모의고사 성적', completionPercent: 45, summary: '3월·6월 모평 응시 완료 · 9월 모평 예정', details: ['3월 학평: 국어 3등급, 수학 2등급, 영어 1등급', '6월 모평: 국어 2등급, 수학 2등급, 영어 1등급'], color: AppColors.success),
    PortfolioSection(title: '취약 영역 관리', completionPercent: 30, summary: '확통 오답 12개 · 영어 빈칸 오답 8개', details: ['확률과 통계 조건부확률 12오답', '영어 빈칸추론 고난도 8오답', '현대문학 작품분석 진행중'], color: AppColors.warning),
    PortfolioSection(title: '누적 공부 시간', completionPercent: 52, summary: '총 307시간 · 이번 달 42시간', details: ['수학 98시간', '영어 72시간', '국어 56시간', '물리학I 45시간', '한국사 36시간'], color: Color(0xFFAB47BC)),
  ];

  StatsSummary getStats() => const StatsSummary(
    todayMinutes: 180,
    weekMinutes: 847,
    monthMinutes: 2520,
    focusRate: 0.82,
    goalRate: 0.75,
    streakDays: 23,
    weeklyData: [120, 180, 90, 210, 150, 180, 0],
  );

  final teamColors = const <TeamStyleOption>[
    TeamStyleOption(name: 'REV Blue', price: 0, startColor: Color(0xFF1E3A8A), endColor: AppColors.primary, unlocked: true),
    TeamStyleOption(name: 'Victory Red', price: 520, startColor: Color(0xFF7A1D1D), endColor: AppColors.error),
    TeamStyleOption(name: 'Focus Green', price: 420, startColor: Color(0xFF075E45), endColor: AppColors.success),
    TeamStyleOption(name: 'Gold Rush', price: 600, startColor: Color(0xFF8B5E00), endColor: AppColors.gold),
  ];

  final teamBadges = const <TeamBadgeOption>[
    TeamBadgeOption(label: 'CROWN', icon: Icons.workspace_premium_rounded, price: 0, unlocked: true),
    TeamBadgeOption(label: 'BOLT', icon: Icons.bolt_rounded, price: 800),
    TeamBadgeOption(label: 'SHIELD', icon: Icons.shield_rounded, price: 920),
    TeamBadgeOption(label: 'STAR', icon: Icons.star_rounded, price: 1200),
  ];

  DayFrameSummary get dayFrame => DayFrameSummary(
    date: DateTime.now(),
    totalMinutes: 180,
    subjects: const ['수학', '영어', '국어'],
    timeline: const [20, 40, 25, 60, 35],
    handle: '@revlog_eunchan',
  );

  final notifications = const <NotificationPreview>[
    NotificationPreview(title: '수학 블록 시작 5분 전', body: '확률과 통계 문제풀이가 곧 시작돼요.', actionLabel: '세션 시작', color: AppColors.primary, icon: Icons.schedule_rounded),
    NotificationPreview(title: '복습 최적일', body: '영어 빈칸추론은 오늘 복습 효율이 가장 높아요.', actionLabel: '복습하기', color: AppColors.warning, icon: Icons.replay_rounded),
    NotificationPreview(title: '강등권 접근', body: '리그 34위와 18분 차이예요. 한 세션만 더 하면 안전권입니다.', actionLabel: '공부 시작', color: AppColors.error, icon: Icons.trending_down_rounded),
  ];
}