# 2026-04-10 Deep Agent Upgrade

## Time
- 2026-04-10 11:45:00 +07

## Trigger
- User yêu cầu nâng cấp toàn bộ agent để làm việc chuyên sâu hơn và hiểu sâu hơn mọi dự án.

## Change type
- skill
- workflow
- agent
- documentation

## Files touched
- `.codex/skills/deep_project_understanding.md`
- `.codex/workflows/deep_project_bootstrap.md`
- `.codex/agents/analyst.md`
- `.codex/agents/coder.md`
- `.codex/agents/reviewer.md`
- `.codex/agents/test-writer.md`
- `.codex/context/shared/project_analysis.md`
- `agents/analyst.md`
- `agents/coder.md`
- `agents/reviewer.md`
- `agents/test-writer.md`
- `AGENTS.md`

## Summary
- Thêm skill mới `deep_project_understanding` để chuẩn hóa phân tích chuyên sâu theo artifact bắt buộc: `Architecture Map`, `Invariant Catalog`, `Change Impact Matrix`, `Verification Matrix`.
- Thêm workflow `deep_project_bootstrap` để kích hoạt deep mode theo trigger và chia package theo mức rủi ro (P0/P1/P2).
- Nâng cấp cả 4 agent (analyst/coder/reviewer/test-writer):
  - thêm read-order cho deep skill/workflow
  - thêm bước deep mode trong workflow
  - ép map invariant/impact trước handoff hoặc verify
  - mở rộng output contract để phản ánh invariant risk/coverage.
- Cập nhật hướng dẫn dùng ở `AGENTS.md` để bật deep mode khi task chạm nhiều module.

## Reason
- Flow cũ đã có orchestration nhưng chưa đủ chiều sâu cho task xuyên module; thiếu cơ chế bắt buộc để kiểm soát invariant và regression surface.

## Expected effect
- Agent giảm kết luận nông từ trace cục bộ.
- Tăng khả năng nhận diện regression xuyên feature.
- Tăng chất lượng handoff do có package + invariant + verification rõ ràng.

## Mirror
- Đã mirror thay đổi tương ứng sang `.claude/` và ghi log tại `.claude/context/history/2026-04-10-deep-agent-upgrade.md`.
