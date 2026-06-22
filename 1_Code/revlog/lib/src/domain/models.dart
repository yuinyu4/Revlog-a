import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';

enum PrivacyScope { private, friends, classroom, school }

enum SessionStatus { planned, inProgress, completed, skipped }

enum StudyMaterial { textbook, workbook, lecture, past, mock, other }

class UserProfile {
  final String id;
  final String name;
  final String school;
  final int grade;
  final String className;
  final String target;
  final int streakDays;
  final PrivacyScope privacyScope;
  final int totalStudyMinutes;
  final int points;
  final String verifyStatus;

  const UserProfile({
    required this.id,
    required this.name,
    required this.school,
    required this.grade,
    required this.className,
    required this.target,
    this.streakDays = 0,
    this.privacyScope = PrivacyScope.friends,
    this.totalStudyMinutes = 0,
    this.points = 0,
    this.verifyStatus = '검토중',
  });

  UserProfile copyWith({String? name, String? school, int? grade, String? className}) => UserProfile(
        id: id,
        name: name ?? this.name,
        school: school ?? this.school,
        grade: grade ?? this.grade,
        className: className ?? this.className,
        target: target,
        streakDays: streakDays,
        privacyScope: privacyScope,
        totalStudyMinutes: totalStudyMinutes,
        points: points,
        verifyStatus: verifyStatus,
      );
}

class Subject {
  final String id;
  final String name;
  final Color color;
  final int todayMinutes;
  final int goalMinutes;
  final int weekMinutes;

  const Subject({
    required this.id,
    required this.name,
    required this.color,
    this.todayMinutes = 0,
    this.goalMinutes = 120,
    this.weekMinutes = 0,
  });

  double get progress => goalMinutes == 0 ? 0 : (todayMinutes / goalMinutes).clamp(0.0, 1.0).toDouble();
}

class StudyPlan {
  final String id;
  final String subjectId;
  final String subjectName;
  final Color subjectColor;
  final String title;
  final DateTime startsAt;
  final int plannedMinutes;
  final bool isExamLinked;
  final SessionStatus status;

  const StudyPlan({
    required this.id,
    required this.subjectId,
    required this.subjectName,
    required this.subjectColor,
    required this.title,
    required this.startsAt,
    this.plannedMinutes = 60,
    this.isExamLinked = false,
    this.status = SessionStatus.planned,
  });
}

class StudySession {
  final String id;
  final String subjectId;
  final String subjectName;
  final Color subjectColor;
  final String material;
  final int plannedMinutes;
  final int actualMinutes;
  final double focusScore;
  final String memo;
  final SessionStatus status;
  final DateTime date;

  const StudySession({
    required this.id,
    required this.subjectId,
    required this.subjectName,
    required this.subjectColor,
    required this.material,
    this.plannedMinutes = 60,
    this.actualMinutes = 0,
    this.focusScore = 0,
    this.memo = '',
    this.status = SessionStatus.planned,
    required this.date,
  });
}

class NextAction {
  final String title;
  final String detail;
  final String statusLabel;
  final Color statusColor;
  final IconData icon;

  const NextAction({
    required this.title,
    required this.detail,
    required this.statusLabel,
    required this.statusColor,
    required this.icon,
  });
}

class FriendStudyStatus {
  final String id;
  final String name;
  final String schoolClass;
  final String? currentSubject;
  final int todayMinutes;
  final bool isLive;
  final int rank;

  const FriendStudyStatus({
    required this.id,
    required this.name,
    required this.schoolClass,
    this.currentSubject,
    this.todayMinutes = 0,
    this.isLive = false,
    this.rank = 0,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
        'schoolClass': schoolClass,
        'currentSubject': currentSubject,
        'todayMinutes': todayMinutes,
        'isLive': isLive,
        'rank': rank,
      };

  factory FriendStudyStatus.fromMap(Map<String, dynamic> m) => FriendStudyStatus(
        id: m['id'] as String,
        name: m['name'] as String,
        schoolClass: m['schoolClass'] as String,
        currentSubject: m['currentSubject'] as String?,
        todayMinutes: m['todayMinutes'] as int? ?? 0,
        isLive: m['isLive'] as bool? ?? false,
        rank: m['rank'] as int? ?? 0,
      );
}

class FriendSuggestion {
  final String id;
  final String name;
  final String schoolClass;
  final String handle;
  final int mutualCount;
  final String reason;

  const FriendSuggestion({
    required this.id,
    required this.name,
    required this.schoolClass,
    required this.handle,
    this.mutualCount = 0,
    this.reason = '',
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
        'schoolClass': schoolClass,
        'handle': handle,
        'mutualCount': mutualCount,
        'reason': reason,
      };

  factory FriendSuggestion.fromMap(Map<String, dynamic> m) => FriendSuggestion(
        id: m['id'] as String,
        name: m['name'] as String,
        schoolClass: m['schoolClass'] as String,
        handle: m['handle'] as String,
        mutualCount: m['mutualCount'] as int? ?? 0,
        reason: m['reason'] as String? ?? '',
      );
}

class LeaderboardEntry {
  final int rank;
  final String name;
  final String scopeLabel;
  final int minutes;
  final bool isMe;
  final bool isLive;
  final int delta;
  final String? subLabel; // 학교 순위의 지역(예: '서울')
  final int participants; // 학교 순위의 참여 인원

  const LeaderboardEntry({
    required this.rank,
    required this.name,
    required this.scopeLabel,
    required this.minutes,
    this.isMe = false,
    this.isLive = false,
    this.delta = 0,
    this.subLabel,
    this.participants = 0,
  });
}

class BattleMember {
  final String name;
  final int minutes;
  final bool isMe;
  final bool isMvp;

  const BattleMember({required this.name, required this.minutes, this.isMe = false, this.isMvp = false});
}

enum LeagueTier {
  bronze('브론즈', Color(0xFFCD7F32), Color(0xFFA9712E)),
  silver('실버', Color(0xFF9AA4B2), Color(0xFF6E7687)),
  gold('골드', Color(0xFFE8A93B), Color(0xFFC4842A)),
  platinum('플래티넘', Color(0xFF27C2C9), Color(0xFF1A9AA0)),
  diamond('다이아', Color(0xFF5B7CFA), Color(0xFF3D52D5));

  const LeagueTier(this.label, this.color, this.colorDeep);
  final String label;
  final Color color;
  final Color colorDeep;

  LeagueTier? get next {
    final i = index;
    return i < LeagueTier.values.length - 1 ? LeagueTier.values[i + 1] : null;
  }
}

class LeagueInfo {
  final LeagueTier tier;
  final int rank;
  final int totalMembers;
  final int weeklyMinutes;
  final int promoteCount;
  final int demoteCount;
  final int daysUntilReset;
  final int rankDelta;
  final int gapMinutesToPromote;
  final List<LeaderboardEntry> members;

  const LeagueInfo({
    required this.tier,
    required this.rank,
    required this.totalMembers,
    required this.weeklyMinutes,
    this.promoteCount = 7,
    this.demoteCount = 5,
    this.daysUntilReset = 0,
    this.rankDelta = 0,
    this.gapMinutesToPromote = 0,
    this.members = const [],
  });

  bool get inPromoteZone => rank <= promoteCount;
  bool get inDemoteZone => rank > totalMembers - demoteCount;
  int get ranksToPromote => inPromoteZone ? 0 : rank - promoteCount;
  double get progressToPromotion => rank <= 0 ? 0 : (promoteCount / rank).clamp(0.0, 1.0).toDouble();
}

class GroupBattle {
  final String id;
  final String title;
  final String myTeamName;
  final String opponentTeamName;
  final String mySubLabel; // '새벽반 · 6명'
  final String opponentSubLabel; // '질주반 · 7명'
  final int myMinutes;
  final int opponentMinutes;
  final int endsInHours;
  final String countdown; // '2일 06:14'
  final String reward; // 승리 보상 문구
  final List<BattleMember> roster;

  const GroupBattle({
    required this.id,
    required this.title,
    required this.myTeamName,
    required this.opponentTeamName,
    this.mySubLabel = '',
    this.opponentSubLabel = '',
    this.myMinutes = 0,
    this.opponentMinutes = 0,
    this.endsInHours = 0,
    this.countdown = '',
    this.reward = '',
    this.roster = const [],
  });

  double get myRatio {
    final total = myMinutes + opponentMinutes;
    if (total == 0) return 0.5;
    return myMinutes / total;
  }

  int get leadMinutes => myMinutes - opponentMinutes;
}

class SchoolBattleSummary {
  final String schoolName;
  final String region; // '경기'
  final int participants; // 412
  final int nationalRank;
  final int rankDelta;
  final int totalSchools; // 1284
  final int weeklyMinutes;
  final String nextSchoolName; // '대성고'
  final int nextRank; // 3
  final int nextSchoolGap;
  final int myContribution;
  final String myClassRankText; // '교내 12위 / 412명'

  const SchoolBattleSummary({
    required this.schoolName,
    this.region = '',
    this.participants = 0,
    required this.nationalRank,
    required this.rankDelta,
    this.totalSchools = 0,
    required this.weeklyMinutes,
    this.nextSchoolName = '',
    this.nextRank = 0,
    required this.nextSchoolGap,
    required this.myContribution,
    this.myClassRankText = '',
  });
}

class ExamUnit {
  final String name;
  final int masteryPct;
  final String statusLabel;
  final Color statusColor;
  final String evidence;

  const ExamUnit({
    required this.name,
    required this.masteryPct,
    required this.statusLabel,
    required this.statusColor,
    required this.evidence,
  });
}

class ExamSchedule {
  final String id;
  final String title;
  final String subject;
  final DateTime date;
  final String riskLabel;
  final Color riskColor;
  final List<String> weakAreas;
  final List<ExamUnit> units;
  final String ctaLabel;

  const ExamSchedule({
    required this.id,
    required this.title,
    required this.subject,
    required this.date,
    this.riskLabel = '보통',
    this.riskColor = AppColors.warning,
    this.weakAreas = const [],
    this.units = const [],
    this.ctaLabel = '약점부터 복습 시작',
  });

  int get daysLeft => date.difference(DateTime.now()).inDays;
}

class WrongAnswer {
  final String id;
  final String subjectName;
  final Color subjectColor;
  final String unit;
  final String problemLabel;
  final String cause;
  final int masteryPct;
  final String coachHint;

  const WrongAnswer({
    required this.id,
    required this.subjectName,
    required this.subjectColor,
    required this.unit,
    required this.problemLabel,
    required this.cause,
    required this.masteryPct,
    required this.coachHint,
  });
}

class ReviewTask {
  final String id;
  final String subjectName;
  final Color subjectColor;
  final String title;
  final DateTime reviewAt;
  final int confidence;
  final bool isWrongAnswer;
  final bool isCompleted;
  final String cause;
  final int masteryPct;

  const ReviewTask({
    required this.id,
    required this.subjectName,
    required this.subjectColor,
    required this.title,
    required this.reviewAt,
    this.confidence = 0,
    this.isWrongAnswer = false,
    this.isCompleted = false,
    this.cause = '개념',
    this.masteryPct = 50,
  });
}

class PortfolioSection {
  final String title;
  final int completionPercent;
  final String summary;
  final List<String> details;
  final Color color;

  const PortfolioSection({
    required this.title,
    required this.completionPercent,
    required this.summary,
    this.details = const [],
    this.color = AppColors.primary,
  });
}

class StatsSummary {
  final int todayMinutes;
  final int weekMinutes;
  final int monthMinutes;
  final double focusRate;
  final double goalRate;
  final int streakDays;
  final List<int> weeklyData;

  const StatsSummary({
    this.todayMinutes = 0,
    this.weekMinutes = 0,
    this.monthMinutes = 0,
    this.focusRate = 0,
    this.goalRate = 0,
    this.streakDays = 0,
    this.weeklyData = const [],
  });
}

class TeamStyleOption {
  final String name;
  final int price;
  final Color startColor;
  final Color endColor;
  final bool unlocked;

  const TeamStyleOption({
    required this.name,
    required this.price,
    required this.startColor,
    required this.endColor,
    this.unlocked = false,
  });
}

class TeamBadgeOption {
  final String label;
  final IconData icon;
  final int price;
  final bool unlocked;

  const TeamBadgeOption({
    required this.label,
    required this.icon,
    required this.price,
    this.unlocked = false,
  });
}

class DayFrameSummary {
  final DateTime date;
  final int totalMinutes;
  final List<String> subjects;
  final List<int> timeline;
  final String handle;

  const DayFrameSummary({
    required this.date,
    required this.totalMinutes,
    required this.subjects,
    required this.timeline,
    required this.handle,
  });
}

class NotificationPreview {
  final String title;
  final String body;
  final String actionLabel;
  final Color color;
  final IconData icon;

  const NotificationPreview({
    required this.title,
    required this.body,
    required this.actionLabel,
    required this.color,
    required this.icon,
  });
}

class AllowedApp {
  final String packageName;
  final String displayName;
  final bool isAllowed;

  const AllowedApp({
    required this.packageName,
    required this.displayName,
    this.isAllowed = false,
  });
}