---
title: 디자인 목업 기준 앱 개선
created: 2026-06-21
tags:
  - feature
  - flutter
  - ux
  - ui
---

# 디자인 목업 기준 앱 개선

## 목적

REVLOG Flutter MVP를 HTML 목업의 18개 화면/상태 흐름에 맞게 재구성한다.

## 구현 범위

- 공통 디자인 토큰과 카드/히어로/칩/진행 바 컴포넌트를 목업 기준으로 정리했다.
- 홈, 시간표, 세션, 시험, 함께 주요 탭을 목업의 핵심 정보 순서로 재구성했다.
- 온보딩을 전화번호 인증, 프로필 설정, 과목·목표, 학생증 인증의 4단계로 정리했다.
- 포커스 락, 공부 인증 촬영, 오답 정리, 그룹 대항전, 팀 꾸미기, 학교 대항전, DayFrame, 잠금화면 위젯, 알림 타임라인을 데모 화면으로 확장했다.
- 시험 탭 라벨과 `/exam` 라우팅은 유지했다.

## 주요 구현 파일

- `1_Code/revlog/lib/src/core/theme/app_theme.dart`
- `1_Code/revlog/lib/src/shared/widgets/components.dart`
- `1_Code/revlog/lib/src/domain/models.dart`
- `1_Code/revlog/lib/src/data/mock_repository.dart`
- `1_Code/revlog/lib/src/core/router/app_router.dart`
- `1_Code/revlog/lib/src/features/home/home_screen.dart`
- `1_Code/revlog/lib/src/features/schedule/schedule_screen.dart`
- `1_Code/revlog/lib/src/features/session/session_screen.dart`
- `1_Code/revlog/lib/src/features/exam/exam_screen.dart`
- `1_Code/revlog/lib/src/features/together/together_screen.dart`
- `1_Code/revlog/lib/src/features/onboarding/onboarding_screen.dart`
- `1_Code/revlog/lib/src/features/review/review_screen.dart`
- `1_Code/revlog/lib/src/features/portfolio/portfolio_screen.dart`
- `1_Code/revlog/lib/src/features/stats/stats_screen.dart`
- `1_Code/revlog/lib/src/features/settings/settings_screen.dart`
- `1_Code/revlog/lib/src/features/experience/experience_screens.dart`

## 데이터 모델 확장

- `ExamUnit`으로 단원별 완성도, 상태 라벨, 근거를 표현한다.
- `WrongAnswer`, `ReviewTask`에 원인 태그와 완성도 기반 표현을 추가했다.
- `LeagueInfo`, `SchoolBattleSummary`로 리그/학교 대항전 표시 데이터를 분리했다.
- `TeamStyleOption`, `TeamBadgeOption`으로 팀 꾸미기 샘플 데이터를 표현한다.
- `DayFrameSummary`, `NotificationPreview`로 공유 카드와 알림 타임라인 데이터를 표현한다.

## 의도적 데모 상태

- SMS 인증, 학생증 심사, 카메라 촬영, 이미지 저장, OS 잠금화면 위젯, 실제 포인트 구매/저장은 실제 플랫폼 연동 없이 화면 상태만 구성했다.
- 실행 검증 없이 코드 리뷰로만 확인했기 때문에 컴파일/런타임 통과 기록은 없다.

## 연결

- [[../05_UX_UI/2026-06-21-design-mockup-app-review|REVLOG 디자인 목업 앱 반영 점검]]
- [[../07_TEST/2026-06-21-design-mockup-code-review|디자인 목업 코드 리뷰 검증]]
- [[exam-page|시험 페이지]]