---
title: OpenAI dots 조사 MOC
created: 2026-11-30
tags:
  - research
  - moc
  - openai
  - dots
  - ai-agent
aliases:
  - GPT dots
  - ChatGPT dots
  - OpenAI dots
---

# OpenAI dots 조사 MOC

> "gpt dots" = OpenAI가 ChatGPT 안에 넣은 **상시 작동형(always-on) AI 에이전트 기능 "dots"**.
> 별도 앱이 아니라 ChatGPT(웹·데스크톱·모바일) 안의 기능이다.
> 조사 기준일: **2026-11-30**

## 한 줄 요약

자기 전용 **클라우드 컴퓨터와 브라우저**를 가진 개인 에이전트("dot")다. ChatGPT를 닫아도 24시간 계속 일한다. 4,000개 이상의 앱(플러그인)과 사용자 PC(선택)에 연결되고, **Custom Rules**로 "자동 실행 / 승인 후 실행 / 사용자에게 넘김"을 사용자가 정한다. GPT‑6 Astra로 시작했고 2026-11-03부터 GPT‑6.1 Terra가 추가됐다. [공식]

## 노트 지도

| # | 노트 | 내용 |
|---|---|---|
| 01 | [[01_dots-overview-timeline\|개요와 타임라인]] | 정의, 발표(2026-09-29 DevDay)부터 현재까지의 출시·확장 일지 |
| 02 | [[02_dots-architecture\|구조(아키텍처)]] | 모델, 클라우드 컴퓨터, 백그라운드 에이전트, 로컬 PC, Work/Codex, 플러그인·스킬, 채널 |
| 03 | [[03_dots-features\|기능 상세]] | 생성·정체성, 대화 채널, 활동 탭·Take over, 예약 작업·메모리, 앱 연결, 위젯·단축어 |
| 04 | [[04_dots-permissions-safety\|권한과 안전]] | Custom Rules 4가지 동작, 내장 안전장치, 모니터링, Auto-review, 프롬프트 인젝션 |
| 05 | [[05_dots-plans-pricing-availability\|요금제·사용량·제공 지역]] | 요금제별 자격, 사용량 계산 방식, 지역 제한 |
| 06 | [[06_dots-enterprise-admin\|기업용·관리자]] | Admin Console, 권한 4종, 역할 규칙, Slack/Teams, Enterprise 과금 |
| 07 | [[07_dots-limitations-reviews\|한계와 리뷰]] | OpenAI 공식 경고, 실사용 리뷰의 문제점, 비판 |
| 99 | [[99_dots-sources\|출처와 미해결 충돌]] | 출처 목록·등급, 서로 맞지 않는 정보 정리 |

## 전체 구조 한눈에

```mermaid
flowchart TB
    U[사용자] -->|메시지·전화·위젯| CH
    subgraph CH[대화 채널]
        W[ChatGPT 웹/데스크톱/모바일]
        S[Slack DM·멘션]
        T[Microsoft Teams<br/>초대제 알파·3자 보고]
    end
    CH --> D((dot<br/>개인 에이전트 1개))
    D --> M[모델<br/>GPT-6 Astra<br/>+ GPT-6.1 Terra]
    D --> BG[백그라운드 에이전트<br/>병렬 실행]
    D --> CC[전용 클라우드 컴퓨터<br/>+ 클라우드 브라우저]
    D -.옵트인.-> LC[사용자 로컬 PC<br/>데스크톱 앱 필요]
    D --> AP[플러그인/앱 4,000+]
    D --> WK[ChatGPT Work 작업]
    D --> CX[Codex 작업]
    D --> SC[예약 작업·메모리]
    R{{Custom Rules<br/>+ 내장 안전장치<br/>+ 모니터링/Auto-review}} -. 통제 .-> D
    D -->|진행 상황·승인 요청| ACT[Activity 탭 / 선제 메시지]
    ACT --> U
```

## 핵심 숫자·사실 (빠른 참조)

- 발표: **2026-09-29**, OpenAI DevDay 2026 (샌프란시스코 Fort Mason) [보도]
- 출시 모델: **GPT‑6 Astra** → 2026-11-03에 **GPT‑6.1 Terra** 추가 [공식]
- 연결 가능 앱: **4,000개 이상** (OpenAI 플러그인 생태계) [공식]
- 사용자당 개인 dot: **1개** [공식]
- 기본 핸들: `@yourname-dot` → 이름을 붙이면 `@yourname-agentname` [공식]
- Custom Rules 동작: **4가지** (묻지 않고 실행 / 사전 승인 시 실행 / 실행 전 확인 / 사용자에게 넘김) [공식+3자]
- Enterprise 정식 제공: **2026-11-18**(관리자가 끄지 않으면 기본 켜짐), **2027-01-13까지 무료**, 2027-01-14부터 과금 [공식]
- 지역 제한: Pro·Plus는 **EEA·스위스·영국 제외** [공식]

## 조사 방법과 한계

- 이 세션에서는 openai.com, chatgpt.com, learn.chatgpt.com, help.openai.com을 **직접 열 수 없었다**(네트워크 정책상 페이지 열기 차단). 그래서 모든 내용은 **웹 검색 결과가 보여준 공식 문서 발췌와 언론·블로그 요약**을 근거로 했다.
- 따라서 원문 표현과 조금 다를 수 있다. 중요한 의사결정 전에는 [[99_dots-sources|출처 노트]]의 공식 링크를 직접 확인할 것.
- 결정 기록: [[../../03_DECISION/2026-11-30-dots-research-sourcing|dots 조사 출처 정책 결정]]

## 연결

- 작업 로그: [[../../01_DAILY/2026-11-30|2026-11-30 작업 로그]]
- 상위 인덱스: [[../../00_INDEX/RESEARCH_INDEX|Research Index]]
