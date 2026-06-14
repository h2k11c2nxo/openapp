# 2026-04-10 Expert Agent Upgrade

## Time
- 2026-04-10 14:14:35 +07

## Trigger
- User yêu cầu nâng cấp toàn bộ agent lên mức expert.

## Change type
- skill
- agent
- workflow
- documentation

## Files touched
- `.codex/skills/context/expert_operating_model.md` (new)
- `.codex/agents/analyst.md`
- `.codex/agents/coder.md`
- `.codex/agents/reviewer.md`
- `.codex/agents/tech-lead.md`
- `.codex/agents/test-writer.md`
- `.codex/workflows/auto_agent_execution.md`
- `agents/analyst.md`
- `agents/coder.md`
- `agents/reviewer.md`
- `agents/tech-lead.md`
- `agents/test-writer.md`
- `AGENTS.md`

## Summary
- Thêm skill dùng chung `expert_operating_model` để đặt quality bar cho toàn bộ agent:
  - evidence hierarchy
  - conflict handling
  - confidence scale
  - handoff quality bar
- Nâng cấp cả 5 agent theo hướng expert:
  - `Analyst`: bắt buộc `Observed/Inferred/Assumed`, giả thuyết bị loại, confidence
  - `Coder`: bắt buộc decision rõ, non-goals, blast-radius check, confidence
  - `Reviewer`: bắt buộc failure mode, severity + confidence, tách issue thật khỏi noise
  - `Tech Lead`: thêm decision horizon, option bị loại, revisit trigger
  - `Test Writer`: chuyển sang risk-based coverage, manual verify reasoning, confidence
- Nâng cấp `auto_agent_execution` để handoff phải có `Evidence`, `Invariants at risk`, `Confidence`.
- Cập nhật `AGENTS.md` để expert operating model trở thành mặc định cho toàn hệ.

## Reason
- Hệ agent cũ đã có chuyên môn theo vai trò nhưng chưa có quality bar chung ở mức expert; handoff và kết luận vẫn có thể thiếu evidence, confidence hoặc trade-off.

## Expected effect
- Kết luận của agent sắc hơn và dễ audit hơn.
- Handoff giữa agent giảm mơ hồ.
- Quyết định kỹ thuật, review finding và test plan có chiều sâu hơn, ít noise hơn.

## Mirror
- Đã mirror thay đổi tương ứng sang `.claude/` và ghi log tại `.claude/context/history/2026-04-10-expert-agent-upgrade.md`.
