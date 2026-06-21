# Metaprompt Design Engine

사용자의 막연한 요청을 최고 성능의 프롬프트 시스템으로 재설계하는 고해상도 프롬프트 설계 프레임워크.

It also includes a **Hermes Brief Factory** mode: rough human requests become execution-ready briefs for Hermes-style agents.

---

## 빠른 사용

### 1. 일반 메타프롬프트 엔진

Claude, ChatGPT, Gemini 등 어느 모델에서든 [`METAPROMPT.md`](./METAPROMPT.md)를 시스템 프롬프트로 넣고 사용합니다.

```text
System: [METAPROMPT.md 전체]
User: 프롬프트 만들어줘. 고객 문의를 자동 분류하고 답변 초안까지 만들고 싶어.
```

### 2. Hermes 실행 브리프 공장

Hermes 에이전트에게 일을 잘 시키는 작업지시서가 필요하면 [`prompts/hermes-brief-factory.md`](./prompts/hermes-brief-factory.md)를 사용합니다.

```text
System: [prompts/hermes-brief-factory.md 전체]
User: 고객 디엠이 너무 많아서 중요한 것만 분류하고 답장 초안 만들어주는 봇 만들고 싶어.
```

결과는 사람이 던진 거친 요청을 아래 형태로 바꿉니다.

- 진짜 목표
- 오늘 가능한 MVP
- 제외 범위
- 필요한 질문
- 채택한 기본값
- Hermes에게 바로 줄 최종 실행 프롬프트
- 검증 체크리스트

---

## 설치 방법

### A. oh-my-claudecode 사용자 (스킬 자동 트리거)

```bash
curl -fsSL https://raw.githubusercontent.com/berkshirehathaways/metaprompt-design-engine/main/install.sh | bash
```

설치 후 아래 키워드만 말하면 자동 감지:
- "프롬프트 만들어줘"
- "시스템 프롬프트 써줘"
- "프롬프트 설계해줘"

또는 명시적 호출:
```
/oh-my-claudecode:prompt-designer [작업 설명]
```

---

### B. 순정 Claude Code 사용자 (CLAUDE.md 방식)

`~/.claude/CLAUDE.md`에 추가하면 모든 프로젝트에서 자동 적용됩니다.

```bash
curl -fsSL https://raw.githubusercontent.com/berkshirehathaways/metaprompt-design-engine/main/install.sh \
  | bash -s -- --claude-md
```

또는 수동으로: [`claude-md-snippet.md`](./claude-md-snippet.md)의 내용을 `~/.claude/CLAUDE.md`에 붙여넣으세요.

---

### C. Claude Code 없이 (시스템 프롬프트 직접 사용)

Claude, ChatGPT, Gemini 등 어느 모델에서든 [`METAPROMPT.md`](./METAPROMPT.md) 전체를 시스템 프롬프트로 붙여넣으면 됩니다.

---

## Claude Code에 링크만 붙여넣어도 됩니다

Claude Code 대화창에 이 저장소 URL을 붙여넣으면:

```
https://github.com/berkshirehathaways/metaprompt-design-engine
```

Claude가 README를 읽고 본인 환경(OMC/순정/기타)에 맞는 설치 방법을 안내해줍니다.

---

## 이게 뭔가요?

평범한 AI 요청을 날카로운 작업 구조로 번역합니다.

| 막연한 요청 | 재설계 결과 |
|---|---|
| "정리해줘" | 정보 추출 규칙 + 우선순위 체계 설계 |
| "분석해줘" | 가설·반례·판단 기준이 있는 분석 프로토콜 |
| "글 써줘" | 독자 상태 전환을 목표로 한 설득 구조 |
| "자동화하고 싶어" | 입력·판별·실행·예외처리·알림 흐름 설계 |

단순히 예쁜 프롬프트를 만드는 도구가 아닙니다.  
역할 압력, 출력 계약, 실패 방지 장치까지 포함한 **작업 시스템**을 설계합니다.

### Hermes Brief Factory는 뭐가 다른가요?

일반 프롬프트 엔진이 "좋은 프롬프트"를 만든다면, Hermes Brief Factory는 **에이전트가 바로 실행할 수 있는 작업지시서**를 만듭니다.

| 사용자가 대충 쓴 말 | Hermes-ready 변환 |
|---|---|
| "고객 문의 자동화하고 싶어" | 수집 채널, 분류 기준, 승인 후 답변, 데모 범위, 테스트 케이스가 있는 실행 브리프 |
| "아이폰 통화 내용을 비서가 정리했으면 좋겠어" | 플랫폼 제약, 수동 인입, 일정 추출, 승인 후 캘린더 등록 흐름 |
| "내 콘텐츠 자동으로 만들어줘" | 입력 자료, 생성 산출물, 검수 단계, 배포 제외 범위, 실패시 복구 방식 |

---

## 핵심 설계 원칙

1. **역할 압력** — 모델이 어떤 태도로 사고해야 하는지 명시
2. **출력 계약** — 형식, 밀도, 우선순위, 구조를 사전 정의
3. **병목 우선** — 결과를 망치는 핵심 병목을 먼저 찾고 설계
4. **압박 테스트** — 프롬프트가 어디서 무너지는지 먼저 드러냄
5. **버전 관리** — 기본형 / 강화형 / 압박 테스트형을 함께 제공

---

## 파일 구조

```
metaprompt-design-engine/
├── METAPROMPT.md     # 시스템 프롬프트로 직접 사용 가능한 전체 메타프롬프트
├── prompts/
│   ├── hermes-brief-factory.md
│   ├── mvp-scope-cutter.md
│   └── risk-and-verification-pass.md
├── templates/
│   ├── hermes-execution-brief.md
│   └── clarification-gate.md
├── examples/
│   └── hermes-brief-factory/
│       ├── rough-input.md
│       └── compiled-brief.md
├── docs/
│   └── design-notes.md
├── skill/
│   └── SKILL.md      # Claude Code oh-my-claudecode 스킬 파일
├── install.sh        # 스킬 자동 설치 스크립트
├── README.md
└── LICENSE           # MIT
```

---

## 시스템 프롬프트로 직접 쓰기 (Claude Code 없이)

Claude, ChatGPT, Gemini 등 어느 모델에서든:

```
System: [METAPROMPT.md 내용 전체 붙여넣기]
User: [원하는 프롬프트 요청]
```

Hermes용 작업지시서만 만들고 싶다면:

```
System: [prompts/hermes-brief-factory.md 내용 전체 붙여넣기]
User: [Hermes에게 시키고 싶은 일을 대충 설명]
```

---

## 주의사항

이 프롬프트는 업무 효율을 높이기 위한 설계 가이드입니다.  
모델 우회나 악용을 목적으로 하지 않습니다.

---

## 라이선스

MIT — 자유롭게 사용, 수정, 공유 가능합니다.
