# 2026-04-10 Auto Command Alias

## Time
- 2026-04-10 11:30:00 +07

## Trigger
- User xác nhận thêm cách dùng auto không cần gọi `/implement`, yêu cầu alias ngắn.

## Change type
- command
- documentation

## Files touched
- `.codex/commands/auto.md`
- `.codex/commands/orchestrate.md`
- `AGENTS.md`

## Summary
- Thêm command alias `/auto` với cùng workflow như `/orchestrate`.
- Cập nhật command `/orchestrate` để ghi rõ alias tương đương.
- Cập nhật `AGENTS.md` để hướng dẫn dùng `/orchestrate` hoặc `/auto`.

## Reason
- Rút ngắn thao tác gọi command khi user muốn chạy orchestration end-to-end.

## Expected effect
- User có thể khởi chạy auto orchestration nhanh hơn, không cần nhớ command dài.

## Mirror
- Đã mirror alias tương ứng sang `.claude/commands/auto.md` và cập nhật log tại `.claude/context/history/2026-04-10-auto-command-alias.md`.
