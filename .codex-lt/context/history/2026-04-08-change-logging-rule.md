# 2026-04-08 Change Logging Rule

## Time
- 2026-04-08

## Trigger
- User yêu cầu: mọi thay đổi đều phải có log rõ ràng.

## Change type
- skill
- workflow
- command
- agent-system rule
- context rule

## Files touched
- `AGENTS.md`
- `agents/analyst.md`
- `agents/coder.md`
- `agents/reviewer.md`
- `agents/test-writer.md`
- `.codex/agents/analyst.md`
- `.codex/agents/coder.md`
- `.codex/agents/reviewer.md`
- `.codex/agents/test-writer.md`
- `.claude/agents/analyst.md`
- `.claude/agents/coder.md`
- `.claude/agents/reviewer.md`
- `.claude/agents/test-writer.md`
- `.codex/commands/analyze.md`
- `.codex/commands/business.md`
- `.codex/commands/figma.md`
- `.codex/commands/implement.md`
- `.codex/commands/improve.md`
- `.codex/commands/review.md`
- `.codex/commands/test.md`
- `.codex/commands/validate.md`
- `.claude/commands/analyze.md`
- `.claude/commands/business.md`
- `.claude/commands/figma.md`
- `.claude/commands/implement.md`
- `.claude/commands/improve.md`
- `.claude/commands/review.md`
- `.claude/commands/test.md`
- `.claude/commands/validate.md`
- `.codex/skills/write_context.md`
- `.claude/skills/write_context.md`
- `.codex/skills/lesson_learned.md`
- `.claude/skills/lesson_learned.md`
- `.codex/skills/self_improvement.md`
- `.claude/skills/self_improvement.md`
- `.codex/workflows/post_prompt_improvement.md`
- `.claude/workflows/post_prompt_improvement.md`
- `.codex/context/shared/project_analysis.md`
- `.claude/context/shared/project_analysis.md`
- `.codex/skills/change_logging.md`
- `.claude/skills/change_logging.md`
- `.codex/workflows/change_logging.md`
- `.claude/workflows/change_logging.md`

## Summary
- Thêm skill và workflow `change_logging`.
- Nâng self-improvement từ “nên ghi note” lên rule cứng: mọi action khác `no-op` phải có log.
- Siết `write_context`, `lesson_learned`, `project_analysis`, `AGENTS.md`, các agent, và toàn bộ command chính để logging trở thành bắt buộc thay vì tùy chọn.

## Reason
- Cần truy vết rõ mọi thay đổi của agent system và context.
- Tránh tình trạng có chỉnh sửa nhưng không có dấu vết lý do, file touched, và kỳ vọng tác động.

## Expected effect
- Các thay đổi sau này vào agent system sẽ luôn đi kèm history log rõ ràng.
- Việc review hoặc audit evolution của bộ agent sẽ dễ hơn.
