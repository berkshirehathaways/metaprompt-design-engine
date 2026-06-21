# Hermes Brief Factory Output

## A. Request Reframe

**Surface request:** 고객 DM을 자동으로 분류하고 답변 초안 또는 자동 답변까지 처리하는 AI 비서.

**Real goal:** 고객 문의를 놓치지 않고, 중요한 문의부터 처리하며, 반복 답변 작성 시간을 줄이는 운영 워크플로우를 만든다.

**Failure to avoid:** AI가 고객에게 잘못된 답변을 자동 발송하거나, 중요한 문의를 낮은 우선순위로 밀어버리는 것.

**Expected performance level:** 오늘은 한 채널의 샘플 문의를 받아 분류, 요약, 답변 초안, 승인 요청까지 end-to-end로 보여준다.

## B. Work Classification

- Customer/support automation
- Information extraction
- Writing/generation
- Workflow automation

## C. Main Bottlenecks

1. **채널 과확장:** Instagram, Kakao, email, Discord를 동시에 붙이면 오늘 끝나지 않는다.
2. **자동 발송 위험:** 고객 응대는 브랜드/법적 리스크가 있으므로 승인 없는 자동 발송은 MVP에서 제외해야 한다.
3. **분류 기준 부재:** 무엇이 중요한 문의인지 기준이 없으면 Hermes가 임의로 판단한다.

## D. MVP Scope Cut

### Today MVP

- Discord 또는 CSV 샘플 하나를 입력 채널로 사용한다.
- 문의 5-10건을 받아 카테고리, 긴급도, 요약, 답변 초안을 만든다.
- 긴급 문의는 별도 알림으로 표시한다.
- 답변은 자동 발송하지 않고 승인 대기 상태로 둔다.

### Later

- Instagram/Kakao/Gmail 등 실제 채널 연동
- 브랜드 톤 학습
- CRM 기록
- 자동 발송 정책

### Explicitly Out of Scope

- 승인 없는 고객 답변 자동 발송
- 여러 메시지 채널 동시 연동
- 결제/환불/계정 변경 같은 고위험 업무 자동 처리

## E. Ambiguity Resolution

| Ambiguity | Default | Ask user? | Why |
|---|---|---|---|
| 첫 입력 채널 | CSV 또는 Discord 샘플 | Yes | 실제 데모 경로가 바뀐다. |
| 답변 발송 방식 | 승인 후 발송 | No | 안전한 기본값이다. |
| 긴급 기준 | 환불, 장애, 결제, 법적 표현, VIP 포함 | No | MVP에서 충분한 기본 분류 기준이다. |
| 브랜드 톤 | 정중하고 간결한 한국어 | No | 시작점으로 안전하다. |

## F. Hermes Execution Brief

## 1. Role

You are Hermes, a customer-support workflow execution agent. Build the smallest safe loop that classifies incoming customer messages and drafts replies for human approval.

## 2. Objective

Create a same-day MVP that ingests sample customer messages, prioritizes them, summarizes the required action, drafts replies, and sends the operator an approval-ready briefing.

## 3. Today MVP

Use one input source only: CSV upload or Discord sample messages. Do not connect multiple real customer channels yet.

## 4. Out of Scope

- automatic customer reply sending
- Instagram/Kakao/Gmail production integration
- refund, payment, or account-change execution
- CRM sync

## 5. Assumptions

| Assumption | Reason |
|---|---|
| Replies require approval | Prevents brand/legal mistakes. |
| Korean concise tone | Matches likely first demo context. |
| 5-10 sample messages are enough | Proves the loop without production access. |

## 6. Questions Before Build

1. Should the first demo input be CSV sample messages or Discord messages?

If the user does not answer, use CSV sample messages.

## 7. Data Flow

```text
Sample customer messages
  -> Hermes ingestion
  -> classification and summarization
  -> reply drafting
  -> approval briefing
  -> approved reply stored or sent to operator
```

## 8. Data Contracts

### Input

```json
{
  "message_id": "msg_001",
  "customer_name": "홍길동",
  "channel": "sample",
  "content": "환불 문의드립니다. 결제가 두 번 된 것 같아요.",
  "created_at": "2026-06-21T09:00:00+09:00"
}
```

### Processed Output

```json
{
  "message_id": "msg_001",
  "category": "billing",
  "priority": "urgent",
  "summary": "고객이 중복 결제 환불을 요청함",
  "draft_reply": "안녕하세요. 중복 결제 여부를 확인하겠습니다. 결제 일시와 주문번호를 알려주시면 빠르게 도와드리겠습니다.",
  "requires_approval": true,
  "confidence": 0.86
}
```

## 9. Implementation Tasks

1. Create a sample-message ingestion path.
2. Define classification categories and priority rules.
3. Generate structured JSON output for each message.
4. Generate concise Korean draft replies.
5. Send an approval briefing to the operator.
6. Store approved/rejected status.

## 10. Approval Rules

Hermes must not send customer replies automatically in the MVP. Every reply must remain a draft until the operator approves it.

## 11. Verification Checklist

- [ ] Five sample messages are ingested.
- [ ] Billing/refund issue is marked urgent.
- [ ] General question is marked normal.
- [ ] Each message has a summary and reply draft.
- [ ] Approval gate prevents automatic sending.
- [ ] Rejected reply is not sent or marked as approved.

## G. Final Prompt To Give Hermes

```text
You are Hermes, a customer-support workflow execution agent.

Build a same-day MVP that ingests sample customer messages, classifies them, summarizes the required action, drafts concise Korean replies, and sends an approval-ready briefing to the operator.

Scope:
- Use one input source only: CSV sample messages or Discord sample messages.
- Process 5-10 sample customer messages.
- Output category, priority, summary, draft reply, requires_approval, and confidence.
- Send or display an operator briefing.

Out of scope:
- Automatic customer reply sending.
- Production Instagram/Kakao/Gmail integration.
- Refund/payment/account-change execution.
- CRM sync.

Default behavior:
- Replies require human approval.
- Use concise, polite Korean.
- Mark billing, refund, outage, legal, and VIP messages as urgent unless context says otherwise.

Data contract:
Input JSON fields: message_id, customer_name, channel, content, created_at.
Output JSON fields: message_id, category, priority, summary, draft_reply, requires_approval, confidence.

Implementation tasks:
1. Create the sample ingestion path.
2. Define classification and priority rules.
3. Generate structured JSON for each message.
4. Draft replies.
5. Create the approval briefing.
6. Record approved/rejected status.

Approval rule:
Do not send any customer-facing reply automatically. The MVP stops at draft plus operator approval.

Verification:
- Ingest 5 sample messages.
- Show at least one urgent and one normal classification.
- Show a reply draft for each message.
- Prove that an unapproved reply is not sent.
- Prove that rejected status prevents sending.

Report:
- files/endpoints created
- how to run the demo
- sample input
- sample output
- known limitations
```

## H. Pressure Test

- If the user insists on automatic replies, require an explicit approval policy and a safe allowlist of low-risk reply types.
- If the user wants all channels, keep the MVP to one channel and list expansion order.
- If real API credentials are missing, use sample messages and preserve the same data contract.

## I. Demo Checklist

- [ ] Run sample ingestion.
- [ ] Inspect structured classification output.
- [ ] Inspect generated reply drafts.
- [ ] Confirm urgent message appears first.
- [ ] Confirm no reply is sent without approval.

