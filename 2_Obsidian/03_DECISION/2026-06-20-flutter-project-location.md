---
title: 2026-06-20 Flutter 프로젝트 위치 결정
created: 2026-06-20
tags:
  - decision
  - flutter
  - environment
---

# Flutter 프로젝트 위치 결정

## 배경

OneDrive Desktop 경로에서 `flutter create`가 장시간 멈추고 발열이 심해졌다.

## 결정

- Flutter 프로젝트는 `C:\dev\revlog` 아래에 둔다.
- Windows 환경에서는 `android,web` 플랫폼만 생성한다.
- iOS 구현은 문서에 남기고 실제 scaffold는 macOS 환경에서 별도 생성한다.
- Flutter 명령은 60초 제한으로만 실행한다.

## 결과

- `C:\dev\revlog\app` scaffold 생성 완료.
- `flutter pub get`, `flutter analyze`, `flutter test`, `flutter build web` 완료.

## 관련 노트

- [[../01_DAILY/2026-06-20|2026-06-20 작업 로그]]
- [[../07_TEST/2026-06-20-flutter-validation|Flutter MVP 검증]]
