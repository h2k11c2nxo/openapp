# 2026-04-10 Agent Activity Notification

## Time
- 2026-04-10 14:50:16 +07

## Trigger
- User yêu cầu khi agent hoạt động thì phải có thông báo rõ cho user.

## Change type
- skill
- agent
- workflow
- command
- context
- documentation

## Files touched
- `.codex/skills/context/agent_activity_notification.md` (new)
- `.codex/context/shared/agent_activity_status.md` (new)
- `.codex/agents/analyst.md`
- `.codex/agents/coder.md`
- `.codex/agents/reviewer.md`
- `.codex/agents/tech-lead.md`
- `.codex/agents/test-writer.md`
- `.codex/commands/analyze.md`
- `.codex/commands/implement.md`
- `.codex/commands/review.md`
- `.codex/commands/test.md`
- `.codex/commands/tech-lead.md`
- `.codex/commands/orchestrate.md`
- `.codex/commands/auto.md`
- `.codex/workflows/auto_agent_execution.md`
- `agents/analyst.md`
- `agents/coder.md`
- `agents/reviewer.md`
- `agents/tech-lead.md`
- `agents/test-writer.md`
- `AGENTS.md`

## Summary
- Thêm skill `agent_activity_notification` để chuẩn hóa cách báo active agent cho user.
- Thêm `agent_activity_status.md` làm điểm trạng thái chung cho hệ.
- Cập nhật toàn bộ agent để:
  - báo active agent khi bắt đầu phase
  - cập nhật status file tương ứng
- Cập nhật command đơn và multi-agent flow để báo ngay từ đầu và ở mỗi lần handoff phase.
- Cập nhật `AGENTS.md` để notification trở thành rule mặc định của hệ.

## Reason
- Trước đó user chỉ có thể suy ra agent active từ command hoặc output; chưa có thông báo rõ ràng khi phase đổi.

## Expected effect
- User biết ngay agent nào đang chạy.
- Multi-agent flow dễ theo dõi hơn.
- Có thêm một trạng thái chung để trace khi hỏi “đang ở phase nào”.

## Mirror
- Đã mirror thay đổi tương ứng sang `.claude/` và ghi log tại `.claude/context/history/2026-04-10-agent-activity-notification.md`.
