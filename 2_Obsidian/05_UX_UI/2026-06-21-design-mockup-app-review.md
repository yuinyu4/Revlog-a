---
title: REVLOG 디자인 목업 앱 반영 점검
created: 2026-06-21
tags:
  - ux
  - ui
  - mockup
  - flutter
---

# REVLOG 디자인 목업 앱 반영 점검

## 기준

- 기준 원천: `REVLOG Screens (오프라인).html`, `REVLOG 설계 사양서 (오프라인).html`
- Figma UI kit은 이번 작업 기준으로 사용하지 않았다.
- 검증 방식은 사용자 지시에 따라 코드 리뷰 기반으로만 수행했다.

## 공통 디자인 규칙 반영

- 앱 배경은 `AppColors.surface #F6F7FA`로 정리했다.
- 카드 표면은 `AppColors.white`, `AppColors.border #E7EAF0`, 그림자 없음 규칙을 `RevCard`와 테마에 반영했다.
- 히어로/다크 표면은 `AppColors.darkHero #13171F`, `AppColors.darkBg #0E1117`, `AppColors.darkCard`로 분리했다.
- 의미 색상은 파랑, 빨강, 주황, 초록 계열 토큰으로 정리했다.
- 숫자/순위/시간 강조는 굵은 weight와 `MetricPill`, `RevProgressBar`, `RevHeroCard` 패턴으로 통일했다.

## 18개 화면/상태 점검표

| # | 화면/상태 | 주요 구현 파일 | 목업 요구 요소 | 확인 상태 | 비고 |
|---:|---|---|---|---|---|
| 1 | 홈 | `1_Code/revlog/lib/src/features/home/home_screen.dart` | D-day strip, 지금 이 시간 카드, 다음 행동 3개, 목표 링, 14일 히트맵 | 있음 | `/notifications`, `/settings`, `/session`, `/review` 진입 포함 |
| 2 | 시간표 | `1_Code/revlog/lib/src/features/schedule/schedule_screen.dart` | 일/주 토글, 잠금화면 위젯 힌트, 시간 레일 타임라인 | 있음 | `intl` 없이 수동 시간 표기 |
| 3 | 세션 | `1_Code/revlog/lib/src/features/session/session_screen.dart` | 다크 타이머, 집중 모드 칩, 종료 평가 바텀시트 | 있음 | 이해도/집중도/오답 스텝퍼 포함 |
| 4 | 시험 | `1_Code/revlog/lib/src/features/exam/exam_screen.dart` | D-day 히어로, 단원 약점 카드, 위험/주의/관리 라벨, % 막대, 근거, 복습 CTA | 있음 | 빈 시험 일정 상태 방어 포함 |
| 5 | 함께 | `1_Code/revlog/lib/src/features/together/together_screen.dart` | 리그 히어로, 라이브 strip, 그룹/학교 대항전 entry, 랭킹 강조 | 있음 | 본인/승급/강등권 색상 분리 |
| 6 | 온보딩 1 전화번호 인증 | `1_Code/revlog/lib/src/features/onboarding/onboarding_screen.dart` | 전화번호 입력, 인증번호 입력, 단계 CTA | 있음 | 실제 SMS 연동은 데모 상태 |
| 7 | 온보딩 2 프로필 설정 | `1_Code/revlog/lib/src/features/onboarding/onboarding_screen.dart` | 이름, 학교, 학년, 반 설정 | 있음 | 목표 대학은 설정/프로필 표시 정보로 유지 |
| 8 | 온보딩 3 과목·목표 | `1_Code/revlog/lib/src/features/onboarding/onboarding_screen.dart` | 과목 선택, 주간 목표 슬라이더 | 있음 | 추천 기준 데이터의 데모 입력 |
| 9 | 온보딩 4 학생증 인증 | `1_Code/revlog/lib/src/features/onboarding/onboarding_screen.dart` | 학생증 촬영/검토 상태 | 있음 | 실제 OCR/심사 연동은 데모 상태 |
| 10 | 포커스 락 | `1_Code/revlog/lib/src/features/experience/experience_screens.dart` | 차단 화면, 허용 앱 안내, 집중 보호 톤 | 있음 | `/focus-lock` route |
| 11 | 공부 인증 촬영 | `1_Code/revlog/lib/src/features/experience/experience_screens.dart` | 카메라 프레임, 촬영 CTA, 오답 정리 이동 | 있음 | 실제 카메라 연동은 데모 상태 |
| 12 | 오답 정리 | `1_Code/revlog/lib/src/features/review/review_screen.dart` | 원인 태그, 완성도, 코치 힌트, 복습 큐 | 있음 | `/review` route |
| 13 | 그룹 대항전 | `1_Code/revlog/lib/src/features/experience/experience_screens.dart` | VS 히어로, 격차, 보상, 팀 로스터 | 있음 | `/battle` route |
| 14 | 팀 꾸미기 | `1_Code/revlog/lib/src/features/experience/experience_screens.dart` | 포인트, 컬러 샘플, 배지 선택 | 있음 | 실제 구매/저장은 데모 상태 |
| 15 | 학교 대항전 | `1_Code/revlog/lib/src/features/experience/experience_screens.dart` | 학교 순위, 본교 강조, 내 기여 | 있음 | `/school-battle` route |
| 16 | DayFrame | `1_Code/revlog/lib/src/features/experience/experience_screens.dart` | 하루 요약 공유 카드, 시간/과목/타임라인 | 있음 | 실제 이미지 저장은 데모 상태 |
| 17 | 잠금화면 위젯 | `1_Code/revlog/lib/src/features/experience/experience_screens.dart` | 잠금화면 시간, 진행 중 학습 위젯 | 있음 | OS 위젯 연동은 의도적 미구현 |
| 18 | 알림 타임라인 | `1_Code/revlog/lib/src/features/experience/experience_screens.dart` | Dynamic Island strip, 알림 리스트, CTA 칩 | 있음 | `/notifications` route |

## 코드 리뷰 확인 항목

- 한국어 문자열은 UTF-8 출력으로 직접 확인했다.
- 새 보조 route는 `app_router.dart`에 연결되어 있다.
- 시험 탭 라벨은 `shell_screen.dart`에서 `시험`, 경로는 `/exam`으로 유지되어 있다.
- 새 코드에는 `intl` 한국어 로케일 의존 날짜 포맷을 추가하지 않았다.
- 실제 렌더링, 정적 분석, 테스트, 빌드 검증은 수행하지 않았다.

## 연결

- [[../02_FEATURE/design-mockup-app-refresh|디자인 목업 기준 앱 개선]]
- [[../07_TEST/2026-06-21-design-mockup-code-review|디자인 목업 코드 리뷰 검증]]
- [[../01_DAILY/2026-06-21|2026-06-21 작업 로그]]