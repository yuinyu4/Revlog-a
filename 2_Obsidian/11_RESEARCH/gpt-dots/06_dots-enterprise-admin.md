---
title: dots 기업용·관리자
created: 2026-11-30
tags:
  - research
  - dots
  - enterprise
  - admin
---

# dots 기업용·관리자

← [[00_dots-MOC|dots MOC]] · 이전: [[05_dots-plans-pricing-availability|요금제]]

## 1. 제공 일정

- 2026-11-18까지: 관리자 미리보기(admin preview)
- **2026-11-18**: Enterprise·Edu·Healthcare 적격 워크스페이스에 **정식 제공**. 관리자가 끄지(opt-out) 않으면 **기본으로 켜진다**. [공식]
- 2027-01-13까지 무료, 2027-01-14부터 과금 → [[05_dots-plans-pricing-availability#4. Enterprise 과금|과금 상세]]

## 2. 관리 화면 위치

| 위치 | 하는 일 | 근거 |
|---|---|---|
| **Admin Console → Dots** | dot을 누가 만들었는지, 활성·일시정지 상태, Slack/Teams 연결 여부 확인. 일시정지·삭제 | [공식·3자] |
| **Admin Console → Permissions → Workspace default / Workspace capabilities** | dots 관련 권한 켜고 끄기 | [3자, 공식 가이드 인용] |

## 3. 권한 4종

| 권한 | 설명 | 기본값 |
|---|---|---|
| **Use dots** (일부 화면에서 *Use dots (Beta)*) | dot 사용 허용 | 충돌: "11-18부터 기본 켜짐" vs 이전 자료 "Enterprise 기본 꺼짐" → 최신(11-18) 자료가 더 맞을 가능성이 높다 |
| **Add dots to Slack and Microsoft Teams** | 메신저 연결 허용 | 미확인 |
| **Allow local computer access** | 로컬 PC 접근 허용. 데스크톱 앱 26.929 이상 필요 | **꺼짐** [공식] |
| **Use custom rules for dots** | 멤버가 Custom Rules를 쓰게 허용 | 미확인. 3자 하드닝 가이드는 "좁은 역할에서만 켜라"고 권함 |

- dots를 켜도 **컴퓨터가 연결되지는 않는다**. 로컬 접근은 따로 허용해야 한다. [3자, 공식 인용]
- 3자 가이드: dots, **Work Cloud**, 팀 자동화가 이 권한들을 함께 쓴다. ("Work Cloud"라는 이름은 공식 문서 제목 "Local computer access for Work Cloud and dots"에도 나온다.) [공식 제목 + 3자]

### 역할(Role) 규칙

- 여러 역할 중 **하나라도 허용하면 허용**된다. 다른 역할이 끄고 있어도 마찬가지다. 그래서 워크스페이스 기본값뿐 아니라 **모든 사용자 정의 역할을 확인**해야 한다. [3자 여러 곳]
- 권한을 줬다고 모든 앱·파일에 접근하게 되지는 않는다. 연결된 계정의 권한이 그대로 적용된다. [3자]

## 4. Slack 연결 절차

1. 워크스페이스 소유자가 **Use dots**와 **Slack 연결 권한**을 켠다. [공식]
2. 멤버가 **자기 dot 프로필에서** Slack을 연결한다. [공식]
3. dot은 그 멤버의 Slack 연결을 쓴다. **자기 Slack 계정은 따로 없다**. [공식]
   - 충돌: 한 3자 출처는 "Slack/Teams에 자기 정체성으로 게시한다"고 썼다. [3자]
4. 쓰는 법: DM 보내기, 또는 dot을 추가한 채널에서 멘션. 지켜볼 채널과 이벤트를 정해 준다. [공식]

- Microsoft Teams: "초대제 알파"(3자가 관리자 FAQ를 인용). [3자, 미확인]

## 5. 일시정지·삭제 규칙

- 관리자는 사용자의 dot을 **일시정지하거나 삭제**할 수 있다. [공식]
- 일시정지된 dot은 **예약 실행을 포함해 새 작업을 시작하지 못한다**. dot이 따로 만든 예약도 확인할 것. [공식]
- **관리자가 일시정지한 dot은 관리자만** 다시 켤 수 있다. [공식]

## 6. 전문(Specialist) dot

- OpenAI 설명: 조직용 전문 dot은 **자기 정체성, 자격 증명, IT가 지급한 하드웨어, 회사 기록 시스템 연결**을 가진다. [보도, OpenAI 인용]
- 처음 검색 요약에서는 "조직 내 고유 ID를 가진 전문 dots가 **제한된 미리보기**로 나왔다"고 했다. 이후 검색에서는 "limited preview"라는 말을 다시 확인하지 못했다. [공식 요약, 일부 미확인]

## 7. 도입 전 체크리스트 (위 사실에서 정리)

- [ ] Use dots를 켤 역할 정하기 (11-18 이후 기본 켜짐인지 확인)
- [ ] 모든 사용자 정의 역할의 dots 권한 확인 (허용이 하나라도 있으면 허용)
- [ ] Allow local computer access 정책 정하기 (기본 꺼짐)
- [ ] Custom Rules 허용 범위 정하기
- [ ] Slack/Teams 연결 허용 여부 정하기
- [ ] 2027-01-14 과금 전에 예산·크레딧 확인하기
- [ ] Work·Codex 스레드 사용량은 무료 기간에도 청구된다는 점 공유하기

## 연결

- 다음: [[07_dots-limitations-reviews|한계와 리뷰]]
