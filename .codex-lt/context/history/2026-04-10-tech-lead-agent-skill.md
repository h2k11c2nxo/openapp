# 2026-04-10 Tech Lead Agent + Skill

## Time
- 2026-04-10 13:51:35 +07

## Trigger
- User yêu cầu thêm agent và skill `tech lead` để gợi ý/chốt library, build codebase, architecture, và hỗ trợ tìm giải pháp công nghệ cho coder.

## Change type
- skill
- agent
- command
- workflow
- documentation

## Files touched
- `.codex/skills/architecture/tech_lead_decision.md` (new)
- `.codex/agents/tech-lead.md` (new)
- `.codex/commands/tech-lead.md` (new)
- `.codex/agents/coder.md`
- `.codex/agents/analyst.md`
- `.codex/commands/analyze.md`
- `.codex/commands/implement.md`
- `.codex/commands/orchestrate.md`
- `.codex/commands/auto.md`
- `.codex/workflows/auto_agent_execution.md`
- `.codex/context/shared/project_analysis.md`
- `AGENTS.md`
- `agents/tech-lead.md` (new)
- `agents/analyst.md`
- `agents/coder.md`

## Summary
- Thêm role mới `Tech Lead` để xử lý phase quyết định kỹ thuật trước khi coder implement.
- Thêm skill `tech_lead_decision` chuẩn hóa decision framework:
  - option matrix
  - checklist chọn thư viện
  - guardrail kiến trúc/build
  - handoff contract cho coder
- Thêm command `/tech-lead` cho entry point rõ ràng.
- Tích hợp `Tech Lead` vào orchestration:
  - `Analyst -> Tech Lead (nếu cần) -> Coder -> Reviewer -> Test Writer`
- Cập nhật luồng analyze/implement để chuyển sang tech-lead khi có ambiguity kỹ thuật.

## Reason
- Coder cần một quyết định kỹ thuật có cấu trúc trước khi code ở các task có nhiều lựa chọn library/architecture/build.

## Expected effect
- Giảm quyết định ad-hoc ở coder.
- Tăng tính nhất quán kiến trúc và chất lượng trade-off.
- Tăng khả năng truy vết quyết định qua `Tech Decision Note`.

## Mirror
- Đã mirror thay đổi tương ứng sang `.claude/` và ghi log tại `.claude/context/history/2026-04-10-tech-lead-agent-skill.md`.
