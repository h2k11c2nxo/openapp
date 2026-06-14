# 2026-04-14 Codebase Bootstrap Skill

## Time
- 2026-04-14 17:14:33 +07

## Trigger
- User yêu cầu tạo một skill dựa trên dự án hiện tại để có thể dựng codebase dùng lại cho các dự án sau này.

## Change type
- skill
- documentation
- context
- Time: `2026-04-14 17:13:22 +0700`
- Trigger: User yêu cầu thêm skill tạo codebase cho các dự án sau này.
- Change type: `skill`, `agent`, `command`, `documentation`

## Files touched
- `.codex/skills/architecture/codebase_bootstrap.md` (new)
- `.codex/skills/architecture/codebase_bootstrap.md`
- `.claude/skills/architecture/codebase_bootstrap.md`
- `.codex/agents/tech-lead.md`
- `.claude/agents/tech-lead.md`
- `agents/tech-lead.md`
- `.codex/agents/coder.md`
- `.claude/agents/coder.md`
- `agents/coder.md`
- `.codex/commands/tech-lead.md`
- `.claude/commands/tech-lead.md`
- `.codex/commands/implement.md`
- `.claude/commands/implement.md`
- `AGENTS.md`
- `.codex/context/shared/agent_activity_status.md`
- `.codex/context/history/2026-04-14-codebase-bootstrap-skill.md` (new)

## Summary
- Thêm skill `codebase_bootstrap` để chuẩn hóa cách tách repo hiện tại thành starter dùng lại.
- Skill mới định nghĩa:
  - nguồn evidence trong repo
  - quy tắc `keep / adapt / drop`
  - build order bootstrap
  - decision checklist cho flavor/auth/GraphQL/cache
  - verify path tối thiểu
- Cập nhật `AGENTS.md` để skill có thể được discover trực tiếp khi user yêu cầu dựng starter hoặc bootstrap codebase mới.

## Reason
- Repo hiện có nhiều pattern nền tảng tốt để tái sử dụng, nhưng nếu không có guideline riêng thì agent dễ copy nguyên product cũ thay vì tách đúng reusable surface.

## Expected effect
- Giảm rủi ro mang domain debt, config nhạy cảm, hoặc generated surface sai sang dự án mới.
- Tăng tính nhất quán khi dùng repo này làm base cho app Flutter tiếp theo.

## Verify
- Đọc lại skill mới để kiểm tra trigger, workflow, guardrail và output template có bám đúng architecture hiện tại.

## Follow-up
- Nếu sau này muốn bootstrap tự động mạnh hơn, có thể bổ sung command hoặc script scaffold đi kèm skill này.
## Mirror
- Thay đổi tương ứng đã được mirror sang `.claude/`.
