---
title: dots 개요와 타임라인
created: 2026-11-30
tags:
  - research
  - dots
  - timeline
---

# dots 개요와 타임라인

← [[00_dots-MOC|dots MOC]]

## 1. dots란 무엇인가

- OpenAI의 표현: "remarkably capable, always-on agents built to handle everything" — 무엇이든 처리하도록 만든, 매우 유능한 상시 작동 에이전트. [공식·보도]
- **ChatGPT 안의 기능**이다. 별도 앱이 아니다. [3자 다수]
- OpenAI 소개 페이지(한국어판 요약)의 설명: [공식]
  - 여러 업무를 처리하는 **상시 작동 에이전트**
  - **GPT‑6 Astra** 기반
  - **자체 클라우드 컴퓨터** 보유
  - 시간이 지나며 **피드백으로 학습**
  - **24시간** 작동
  - OpenAI 플러그인 생태계로 **4,000개 이상의 앱**에 연결
- 기존 챗봇과의 차이: 사용자가 대화하지 않을 때도 일을 계속한다. 진행 상황이나 판단이 필요한 일이 생기면 **먼저 메시지를 보낸다**. [공식]
- OpenAI가 든 사용 예: [공식]
  - Slack에 버그가 올라오면 조사를 시작한다.
  - 새 디자인이 들어오면 실제로 작동하는 앱으로 구현한다.
  - 앱 고객 피드백을 지켜보다가 수정을 만들고 테스트한 뒤, 변경 영상을 붙인 Pull Request를 돌려준다.

### 이름과 캐릭터

- 각 dot은 **캐릭터(마스코트)** 를 가진다. 봉제인형 같은 여러 색의 캐릭터에 베레모·나비넥타이·안경 같은 소품이 붙는다. OpenAI 예시로 분홍색 "Iggy", 초록색 "Todd"가 있다. [보도]
- OpenAI의 설명: 이름과 겉모습이 다르면, 특히 한 워크스페이스에 여러 dot이 있을 때 서로 구분하기 쉽다. [보도]
- 비전: "we envision teams of dots working together on your behalf" — 여러 dot이 팀으로 함께 일하는 모습을 그린다. [보도]
- 경쟁 제품: Meta의 에이전트 **Muse**도 비슷한 마스코트 방식을 쓴다. Semafor는 dots를 "Muse 경쟁작"으로 소개했다. [보도]

## 2. 타임라인

| 날짜 | 사건 | 등급 |
|---|---|---|
| 2026-04-09 경 | ChatGPT Pro **$100/월** 티어 신설 (훗날 dots 자격의 기준 요금) | [보도] |
| 2026-09-03 (단일 출처) | GPT‑6 Astra 출시 | [3자, 미확인] |
| **2026-09-29** | **DevDay 2026**(SF Fort Mason)에서 dots 발표·출시. GPT‑6 Astra 기반. 첫 대상: Pro, Business Premium, Enterprise 일부 | [보도] |
| 2026-10 초 | 출시 첫 달 dots 사용량을 요금제 한도에 넣지 않는 기간 시작 (~10-29 종료 보도) | [공식 릴리스 노트 인용·3자] |
| 2026-10-09 | ChatGPT "What's new"에 dots 릴리스 노트 항목 (`dots-october-9-2026`) — **본문은 직접 확인 못함** | [공식, 내용 미확인] |
| 2026-10 | iOS 앱 **1.2026.279**부터 "Your dot" 홈 화면 위젯과 Apple 단축어 동작 순차 배포 | [3자] |
| 2026-10-26 | GPT‑6.1 Terra 출시 (`gpt-6.1-terra`, 화면을 읽고 조작하는 컴퓨터 사용용 중간 가격 모델) | [3자] |
| **2026-11-03** | "Introducing dots" 페이지 업데이트: dots를 구동하는 모델에 **GPT‑6.1 Terra** 추가 | [공식] |
| 2026-11-02~06 주 | 릴리스 노트: Terra 추가, **Windows 로컬 작업 안정성 개선** | [공식, 검색 요약] |
| 2026-11-09 | 로컬 컴퓨터 **여러 대** 연결, 작업마다 실행할 컴퓨터 선택 기능 | [보도·3자] |
| **2026-11-18** | Enterprise·Edu·Healthcare 워크스페이스에 **정식 제공(GA)**. 관리자가 끄지 않으면 기본 켜짐. 관리자 미리보기 종료 | [공식] |
| **2026-11-19** | **Plus 소수 사용자 테스트** 시작(OpenAI Thibault "Tibo" Sottiaux 발표). **Business Standard** 미국 대상 배포 시작 | [보도·3자] |
| 2026-11-24 | 공식 자격 기준: Pro와 일부 Plus(18세 이상, EEA·스위스·영국 외), Business Standard·Premium(지원 지역) | [3자가 공식 인용] |
| 2027-01-13 | Enterprise dots **무료 기간 종료** | [공식] |
| 2027-01-14 | Enterprise dots **과금 시작** | [공식] |

### 바뀐 내용 (시점에 따라 달라진 것)

- **생성 가능한 기기**: 출시 초기 가이드들은 "데스크톱에서만 dot 생성 가능, 모바일은 생성 후 접근만"이라고 썼다. 현재 공식 도움말은 **iOS·Android 모바일 앱, 데스크톱 앱, 데스크톱 웹 모두에서 생성 가능**하다고 한다. → 최신 공식 문서를 따른다. [공식 vs 이전 3자]
- **대상 요금제**: Pro·Business Premium·Enterprise로 시작해서 → Enterprise GA(11-18) → Plus 테스트·Business Standard(11-19)로 넓어지는 중이다. 자세한 내용은 [[05_dots-plans-pricing-availability|요금제 노트]].

## 연결

- 다음: [[02_dots-architecture|구조(아키텍처)]]
- 출처: [[99_dots-sources|출처와 충돌]]
