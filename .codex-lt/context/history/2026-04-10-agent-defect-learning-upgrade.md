# 2026-04-10 Agent Defect Learning Upgrade

- Time: `2026-04-10 15:20:30 +0700`
- Trigger: User yêu cầu nâng cấp để agent tự học sau mỗi lần user bắt sửa lỗi do chính agent tạo ra.
- Change type: `workflow`, `skill`, `agent`, `command`, `documentation`, `context`

## Files touched
- `.codex/context/shared/agent_defect_memory.md`
- `.codex/skills/context/self_improvement.md`
- `.codex/workflows/post_prompt_improvement.md`
- `.codex/commands/improve.md`
- `.codex/commands/implement.md`
- `.codex/agents/analyst.md`
- `.codex/agents/coder.md`
- `.codex/agents/reviewer.md`
- `.codex/agents/test-writer.md`
- `.codex/agents/tech-lead.md`
- `.claude/context/shared/agent_defect_memory.md`
- `.claude/skills/context/self_improvement.md`
- `.claude/workflows/post_prompt_improvement.md`
- `.claude/commands/improve.md`
- `.claude/commands/implement.md`
- `.claude/agents/analyst.md`
- `.claude/agents/coder.md`
- `.claude/agents/reviewer.md`
- `.claude/agents/test-writer.md`
- `.claude/agents/tech-lead.md`
- `agents/analyst.md`
- `agents/coder.md`
- `agents/reviewer.md`
- `agents/test-writer.md`
- `agents/tech-lead.md`
- `AGENTS.md`

## Summary
- Thêm `agent_defect_memory.md` làm bộ nhớ lỗi chung để giữ `root cause`, `wrong assumption`, `missed signal`, `prevention rule`, `verify to add`.
- Nâng cấp `self_improvement` và `post_prompt_improvement` để có nhánh `agent-caused defect`.
- Siết rule: case user đang bắt sửa lỗi do agent tạo ra thì không được kết thúc bằng `no-op`.
- Wire rule này vào `Coder`, `Analyst`, `Reviewer`, `Test Writer`, `Tech Lead`, cùng command `/implement` và `/improve`.
- Đồng bộ tài liệu root `AGENTS.md` và `agents/*.md` để người dùng nhìn thấy cùng một hành vi.

## Reason
- Fix bug thôi chưa đủ; cần để lại prevention artifact để tránh lặp lại cùng loại sai ở các prompt sau.
- Repo đã có self-improvement loop, nhưng trước đây chưa bắt buộc học từ lỗi do chính agent gây ra.

## Expected effect
- Khi user chỉ ra lỗi do agent tạo ra, hệ sẽ vừa fix code vừa lưu trí nhớ phòng ngừa tái phạm.
- Agent có một chỗ chung để tích lũy lỗi hệ thống và thêm verify path tương ứng.
- Self-improvement trở nên thực dụng hơn, bám vào defect thực tế thay vì chỉ retrospective chung chung.

## Mirror
- Thay đổi tương ứng đã được mirror sang `.claude/`.
