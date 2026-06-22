---
title: 디자인 목업 코드 리뷰 검증
created: 2026-06-21
tags:
  - test
  - code-review
  - flutter
  - ux
---

# 디자인 목업 코드 리뷰 검증

## 범위

- HTML 목업 기준 18개 화면/상태를 Flutter 코드에 반영했는지 정적으로 확인했다.
- 주요 route, 화면 진입 카드/버튼, 공통 디자인 토큰, 한국어 문자열, 빈 데이터 방어를 파일 직접 읽기로 확인했다.

## 실행하지 않은 명령

사용자 지시에 따라 아래 명령은 실행하지 않았다.

- `flutter analyze`
- `dart analyze`
- `flutter test`
- `flutter run`
- 전체 프로젝트 스캔/빌드 명령

## 중단/미확보 검증

- 이전 `dart analyze lib/src/features/exam lib/src/core/router lib/src/features/shell` 시도는 60초 제한을 초과해 중단 대상으로 처리되었다.
- 이번 디자인 목업 반영 단계에서는 분석/테스트/런타임 검증 명령을 추가 실행하지 않았다.
- 따라서 컴파일러, 위젯 테스트, 실제 렌더링 스크린샷 기반 통과 기록은 없다.

## 코드 리뷰 확인

- `/home`, `/schedule`, `/session`, `/exam`, `/together` 기본 탭 route는 유지했다.
- 보조 route `/focus-lock`, `/study-proof`, `/battle`, `/team-style`, `/school-battle`, `/dayframe`, `/lock-widget`, `/notifications`를 `app_router.dart`에 추가했다.
- 하단 탭의 시험 라벨은 `시험`, 경로는 `/exam`으로 유지했다.
- `intl` 한국어 날짜 포맷 의존 코드는 새 코드에 추가하지 않았고, 시험/시간표 날짜 표시는 수동 포맷 방식으로 유지했다.
- `exam_screen.dart`에는 빈 시험 일정 상태를 추가했다.
- `session_screen.dart`의 오답 스텝퍼 감소 로직은 `int` 타입을 유지하도록 수정했다.
- `onboarding_screen.dart`의 학교 입력 위젯 구조를 줄바꿈 정리하고 border 호환성 위험을 낮췄다.

## 한계

- 코드 리뷰 기반 확인이므로 Dart 파서/Flutter 렌더러로 검증한 결과가 아니다.
- 실제 실행 시 의존성 버전 차이에 따른 API 호환성 문제는 남을 수 있다.

## 연결

- [[../05_UX_UI/2026-06-21-design-mockup-app-review|REVLOG 디자인 목업 앱 반영 점검]]
- [[../02_FEATURE/design-mockup-app-refresh|디자인 목업 기준 앱 개선]]
- [[../01_DAILY/2026-06-21|2026-06-21 작업 로그]]