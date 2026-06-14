# 2026-04-10 Auto Agent Orchestration

## Time
- 2026-04-10 11:22:00 +07

## Trigger
- User yêu cầu cập nhật agent để đọc hiểu toàn bộ tài liệu dự án, tự phân chia task, và để các agent tự thực hiện theo tài liệu đầu vào.

## Change type
- skill
- workflow
- command
- agent
- context

## Files touched
- `.codex/skills/project_docs_intelligence.md`
- `.codex/workflows/auto_agent_execution.md`
- `.codex/commands/orchestrate.md`
- `.codex/agents/analyst.md`
- `.codex/agents/coder.md`
- `.codex/agents/reviewer.md`
- `.codex/agents/test-writer.md`
- `.codex/commands/analyze.md`
- `.codex/commands/business.md`
- `.codex/commands/figma.md`
- `.codex/commands/implement.md`
- `.codex/commands/review.md`
- `.codex/commands/test.md`
- `.codex/commands/validate.md`
- `.codex/workflows/feature_source_workflows.md`
- `.codex/skills/self_improvement.md`
- `.codex/skills/write_context.md`
- `.codex/context/shared/project_analysis.md`
- `AGENTS.md`
- `agents/analyst.md`
- `agents/coder.md`
- `agents/reviewer.md`
- `agents/test-writer.md`

## Summary
- Thêm skill mới để chuẩn hóa bước đọc hiểu toàn bộ nguồn (`Source Registry`, `Traceability Matrix`, `Task Board`).
- Thêm workflow orchestration đa agent theo dependency và handoff contract.
- Thêm command `/orchestrate` làm entry point end-to-end.
- Nối skill/workflow mới vào read-order + workflow của analyst/coder/reviewer/test-writer.
- Nối logic orchestration vào các command hiện có (`analyze/business/figma/implement/review/test/validate`).
- Cập nhật hướng dẫn dùng chung trong `AGENTS.md` và bộ `agents/`.

## Reason
- Bộ agent trước đó đã có phân vai nhưng chưa có lớp orchestration để tự chia task khi đầu vào là nhiều tài liệu, dễ gây lệch scope và handoff không đồng nhất.

## Expected effect
- Các agent dùng cùng một source map và task board trước khi triển khai.
- Giảm xung đột giữa business scope, UI scope và implementation scope.
- Dễ theo dõi trạng thái task (`done/in-progress/blocked`) và verify path theo từng task.

## Mirror
- Đã mirror thay đổi tương ứng sang `.claude/` và ghi log tại `.claude/context/history/2026-04-10-auto-agent-orchestration.md`.
