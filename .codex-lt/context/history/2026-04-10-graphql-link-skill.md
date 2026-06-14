# 2026-04-10 GraphQL Link Skill

- Time: `2026-04-10 15:42:12 +0700`
- Trigger: User yêu cầu thêm skill để coder đọc GraphQL từ link và coi nó như một tài liệu GraphQL.
- Change type: `skill`, `agent`, `command`, `documentation`

## Files touched
- `.codex/skills/analysis/graphql_link_analysis.md`
- `.claude/skills/analysis/graphql_link_analysis.md`
- `.codex/skills/architecture/graphql_pattern.md`
- `.claude/skills/architecture/graphql_pattern.md`
- `.codex/agents/coder.md`
- `.claude/agents/coder.md`
- `agents/coder.md`
- `.codex/commands/implement.md`
- `.claude/commands/implement.md`
- `AGENTS.md`

## Summary
- Thêm skill `graphql_link_analysis` để đọc GraphQL docs/playground/schema links như một `GraphQL source document`.
- Nối skill này vào `Coder` agent và command `/implement`.
- Cập nhật `graphql_pattern` để ép trình tự: đọc source document trước, rồi mới chọn wrapper parse/pattern implementation.
- Cập nhật tài liệu chung `AGENTS.md` để user biết coder có thể dùng GraphQL link như một nguồn đầu vào chính thức.

## Reason
- Repo thường nhận contract GraphQL từ link docs bên ngoài; nếu không chuẩn hóa, coder dễ skip bước chốt `rootField`, `response shape` và `wrapper choice`.

## Expected effect
- Khi user cung cấp link GraphQL, coder sẽ trích xuất contract trước khi code.
- Giảm lỗi parse sai rootField, sai wrapper hoặc suy đoán shape response từ cảm tính.

## Mirror
- Thay đổi tương ứng đã được mirror sang `.claude/`.
