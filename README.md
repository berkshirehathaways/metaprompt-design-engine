# Metaprompt Design Engine

사용자의 막연한 요청을 최고 성능의 프롬프트 시스템으로 재설계하는 고해상도 프롬프트 설계 프레임워크.

---

## Claude Code 스킬로 설치하기

터미널에서 한 줄로 설치:

```bash
curl -fsSL https://raw.githubusercontent.com/berkshirehathaways/metaprompt-design-engine/main/install.sh | bash
```

설치 후 Claude Code에서 바로 사용 가능:

```
/oh-my-claudecode:prompt-designer [작업 설명]
```

또는 아래 키워드를 포함해 말하면 자동 트리거:
- "프롬프트 만들어줘"
- "시스템 프롬프트 써줘"
- "프롬프트 설계해줘"

---

## Claude Code에 링크만 붙여넣어도 됩니다

Claude Code 대화창에 이 저장소 URL을 붙여넣으면:

```
https://github.com/berkshirehathaways/metaprompt-design-engine
```

Claude가 이 README를 읽고 설치 방법을 안내해줍니다.
`skill/SKILL.md`의 raw URL을 직접 임포트해도 됩니다:

```
https://raw.githubusercontent.com/berkshirehathaways/metaprompt-design-engine/main/skill/SKILL.md
```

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

---

## 주의사항

이 프롬프트는 업무 효율을 높이기 위한 설계 가이드입니다.  
모델 우회나 악용을 목적으로 하지 않습니다.

---

## 라이선스

MIT — 자유롭게 사용, 수정, 공유 가능합니다.
