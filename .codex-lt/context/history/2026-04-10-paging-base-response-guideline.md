# 2026-04-10 Paging + Base Response Guideline

## Time
- 2026-04-10 14:00:45 +07

## Trigger
- User yêu cầu thêm skill cho coder về xử lý paging và base response.

## Change type
- skill
- agent
- documentation

## Files touched
- `.codex/skills/architecture/graphql_pattern.md`
- `.codex/agents/coder.md`
- `agents/coder.md`

## Summary
- Mở rộng skill `graphql_pattern` với guideline cụ thể cho:
  - chọn đúng wrapper `BaseDataResponse<T>` vs `BaseListResponse<R, E>`
  - parse pattern ở datasource
  - mapping pattern ở repository
  - paging end-to-end (`content + pageInfo`) và guardrails
  - verify checklist cho list/load-more
- Cập nhật workflow coder để bắt buộc áp dụng section mới khi task chạm GraphQL response/list API.

## Reason
- Tránh lỗi phổ biến: parse sai wrapper, bỏ `pageInfo`, hoặc map không đúng flow data -> domain -> presentation.

## Expected effect
- Coder xử lý API single/list nhất quán hơn.
- Giảm regression ở load-more và điều kiện dừng phân trang.

## Mirror
- Đã mirror thay đổi tương ứng sang `.claude/` và ghi log tại `.claude/context/history/2026-04-10-paging-base-response-guideline.md`.
