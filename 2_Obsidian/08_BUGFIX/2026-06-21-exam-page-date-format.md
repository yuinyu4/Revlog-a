---
title: 시험 페이지 날짜 포맷 오류 방지
created: 2026-06-21
tags:
  - bugfix
  - flutter
  - exam
---

# 시험 페이지 날짜 포맷 오류 방지

## 증상

- 시험 페이지 점검 중 `dart analyze`가 60초 제한을 초과해 결과를 얻지 못했다.
- 실행 검증 없이 코드 리뷰 기반으로 시험 페이지에서 확실히 위험한 런타임 경로를 점검했다.

## 원인 후보

- `exam_screen.dart`가 `DateFormat('yyyy년 M월 d일 (E)', 'ko')`를 직접 호출하고 있었다.
- `intl`의 한국어 로케일 데이터가 앱 시작 시 초기화되지 않으면 시험 페이지 진입 시 날짜 포맷에서 런타임 오류가 발생할 수 있다.
- `exams.first`는 시험 데이터가 비어 있을 경우 즉시 예외를 낼 수 있다.

## 수정

- `intl` import와 `DateFormat` 사용을 제거했다.
- `_formatKoreanFullDate`, `_formatKoreanShortDate` 헬퍼로 연/월/일/요일 문자열을 직접 구성했다.
- 시험 목록이 비어 있으면 `등록된 시험 일정이 없습니다.` 빈 상태를 렌더링하도록 방어했다.

## 관련 파일

- `1_Code/revlog/lib/src/features/exam/exam_screen.dart`
- `1_Code/revlog/lib/src/core/router/app_router.dart`
- `1_Code/revlog/lib/src/features/shell/shell_screen.dart`

## 검증 상태

- [[../07_TEST/2026-06-21-exam-code-review|시험 페이지 코드 리뷰 검증]]에 기록했다.
- 사용자 지시에 따라 `flutter analyze`, `dart analyze`, `flutter test`, `flutter run`은 실행하지 않았다.