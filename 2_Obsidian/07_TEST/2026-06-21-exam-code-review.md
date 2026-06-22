---
title: 시험 페이지 코드 리뷰 검증
created: 2026-06-21
tags:
  - test
  - code-review
  - flutter
  - exam
---

# 시험 페이지 코드 리뷰 검증

## 범위

- `1_Code/revlog/lib/src/features/exam/exam_screen.dart`
- `1_Code/revlog/lib/src/core/router/app_router.dart`
- `1_Code/revlog/lib/src/features/shell/shell_screen.dart`

## 실행하지 않은 명령

- `flutter analyze`
- `dart analyze`
- `flutter test`
- `flutter run`
- 전체 프로젝트 스캔/빌드 명령

## 중단된 검증

- `dart analyze lib/src/features/exam lib/src/core/router lib/src/features/shell`는 60초 제한을 초과해 중단 대상으로 처리했다.
- 해당 명령의 정상 결과는 확보하지 못했다.

## 코드 리뷰 확인

- `exam_screen.dart`의 시험 제목, 취약 영역, 다가오는 시험, 빈 상태 문자열은 UTF-8 기준 정상이다.
- `/exam` 라우트는 `ExamScreen`으로 연결되어 있다.
- 하단 탭의 시험 라벨은 `시험`, 경로는 `/exam`이다.
- 한국어 로케일 초기화에 의존하던 날짜 포맷을 제거했다.
- 시험 데이터가 비어 있을 때 `exams.first`로 즉시 예외가 나는 경로를 방어했다.

## 한계

- 정적 분석, 위젯 테스트, 실제 렌더링 검증은 수행하지 않았다.
- 따라서 컴파일러/런타임으로 확인된 통과 기록은 아니다.