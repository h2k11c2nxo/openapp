# Agent Activity Notification

## Mục tiêu
Đảm bảo user biết rõ agent nào đang hoạt động, đang ở phase nào, và khi nào có handoff hoặc blocked/done.

## Đọc khi nào
- Mọi command chạy theo agent: `analyze`, `implement`, `review`, `test`, `tech-lead`.
- Mọi flow multi-agent: `auto`, `orchestrate`.
- Mỗi lần đổi phase hoặc handoff giữa agent.

## Cách thông báo bắt buộc
### 1. Commentary cho user
- Gửi thông báo ngắn ngay khi agent bắt đầu hoặc khi phase đổi.
- Format khuyến nghị:
  - `Active Agent: Analyst | Status: running | Task: trace root cause`
  - `Switching Agent: Coder -> Reviewer | Reason: implementation done`
  - `Active Agent: Tech Lead | Status: blocked | Need: API contract clarification`

### 2. Cập nhật status file
- Codex: `.codex/context/shared/agent_activity_status.md`
- Claude: `.claude/context/shared/agent_activity_status.md`

Chỉ update khi có thay đổi trạng thái thực sự:
- `start`
- `handoff`
- `blocked`
- `done`

## Nội dung status file
- `Time`
- `Active agent`
- `Status`
- `Command/phase`
- `Task`
- `Why this agent`
- `Next agent` (nếu có)

## Guardrails
- Không spam cho từng thao tác nhỏ; chỉ báo khi bắt đầu agent hoặc đổi phase.
- Thông báo phải ngắn, 1 dòng là đủ trong đa số trường hợp.
- Nếu là single-agent command, ít nhất phải báo lúc bắt đầu.
- Nếu là multi-agent flow, phải báo ở mọi lần chuyển phase.
- Nếu blocked, phải báo rõ blocked reason thay vì chỉ nói “đang xử lý”.
