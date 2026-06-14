# 2026-04-10 Skill Grouping Refactor

## Time
- 2026-04-10 13:41:45 +07

## Trigger
- User yêu cầu chia toàn bộ skill thành nhóm và tạo folder phù hợp trong `skills`.

## Change type
- skill-structure
- documentation
- ref-link-update

## Files touched
- `.codex/skills/analysis/*.md` (mới)
- `.codex/skills/architecture/*.md` (mới)
- `.codex/skills/implementation/*.md` (mới)
- `.codex/skills/quality/*.md` (mới)
- `.codex/skills/context/*.md` (mới)
- `.codex/skills/*.md` (xóa file skill ở root cũ)
- `.codex/agents/*.md` (cập nhật đường dẫn skill)
- `.codex/commands/*.md` (cập nhật đường dẫn skill)
- `.codex/workflows/feature_source_workflows.md` (cập nhật đường dẫn skill)
- `.codex/context/shared/project_analysis.md` (cập nhật đường dẫn skill)
- `agents/*.md` (cập nhật đường dẫn skill tới `.codex`)
- `AGENTS.md` (cập nhật mô tả cấu trúc skill mới)

## Summary
- Chuẩn hóa skill theo 5 nhóm:
  - `analysis`
  - `architecture`
  - `implementation`
  - `quality`
  - `context`
- Di chuyển toàn bộ skill `.codex` vào các nhóm tương ứng, loại bỏ skill file phẳng tại root `.codex/skills/`.
- Cập nhật toàn bộ tham chiếu từ đường dẫn cũ sang đường dẫn mới trong agent/command/workflow/docs liên quan.
- Đồng bộ wording còn sót từ `skills/*.md` sang `skills/<group>/*.md`.

## Reason
- Cấu trúc phẳng khó mở rộng khi số skill tăng; nhóm theo domain giúp nạp skill đúng ngữ cảnh và giảm lỗi tham chiếu.

## Expected effect
- Dễ tra cứu và bảo trì skill.
- Agent/command đọc đúng skill theo domain.
- Giảm chi phí cập nhật khi thêm skill mới.

## Mirror
- Đã mirror thay đổi tương ứng sang `.claude/` và ghi log tại `.claude/context/history/2026-04-10-skill-grouping-refactor.md`.
