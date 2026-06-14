# 2026-04-14 Edit Profile Taxonomy GraphQL Learnings

- Date: 2026-04-14
- Trigger: nhiều vòng sửa `edit_profile` liên quan GraphQL profile/taxonomy, location picker, activity tabs, và bug iOS context menu.
- Change type: promote lessons + patch agent/skill guidance.
- Files touched:
  - `.codex/context/shared/lessons_learned.md`
  - `.codex/skills/architecture/graphql_pattern.md`
  - `.codex/skills/architecture/state_flow_patterns.md`
  - `.codex/agents/coder.md`

## Summary
- Ghi rõ taxonomy convention:
  - `taxonomyByRoot` lấy root.
  - `taxonomyChildren` lấy option con.
  - `taxonomyNode(code)` dùng để resolve name khi BE chỉ trả code.
- Ghi rõ pattern cho activity tabs của profile:
  - tab `Tất cả` không truyền `taxonomyCode`
  - tab activity cụ thể phải gọi lại `getProfileTags` có paging.
- Ghi rõ pitfall UI:
  - picker field ở mode không cho chỉnh sửa phải dùng `enabled: false` để tránh lỗi `SystemContextMenu` trên iOS.
- Bổ sung agent guidance:
  - khi user yêu cầu scope hẹp, coder nên vá taxonomy label theo đúng feature thay vì mở rộng refactor toàn cục.

## Reason
- Đây là các pitfall repo-specific đã lặp lại nhiều lần trong cùng ngày và có giá trị cho các task profile/taxonomy/GraphQL sau.

## Expected impact
- Giảm lỗi chọn sai taxonomy API.
- Giảm blast radius khi hydrate label từ code.
- Giảm lỗi iOS context menu trên field read-only.
- Giúp agent sau bám đúng scope user yêu cầu nhanh hơn.

## Verify
- No codegen needed.
- Nội dung đã được deduplicate và thêm vào shared/skill/agent theo đúng guideline `lesson_learned` và `write_context`.
