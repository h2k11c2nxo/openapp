# 2026-04-15 Root Claude MD

- Time: `2026-04-15 08:37:12 +0700`
- Trigger: User yêu cầu tạo thêm `claude.md`.
- Change type: `documentation`

## Files touched
- `claude.md`
- `.codex/context/history/2026-04-15-root-claude-md.md`
- `.claude/context/history/2026-04-15-root-claude-md.md`

## Summary
- Thêm file root `claude.md` làm entrypoint riêng cho workflow Claude trong repo.
- Mirror cấu trúc và rule chính từ `AGENTS.md` nhưng đổi toàn bộ đường dẫn điều hướng sang `.claude/`.
- Giữ rõ phân vai agent, context cần đọc, workflow theo nguồn đầu vào, và rule log thay đổi cho hệ `.claude/`.

## Reason
- Repo đã có hệ `.claude/` đầy đủ nhưng thiếu một tài liệu entrypoint ở root để Claude hoặc người dùng biết nên đọc gì và dùng agent nào.

## Expected effect
- Giảm ambiguity khi chạy workflow theo Claude.
- Giúp user có một điểm vào rõ ràng thay cho việc mở rải rác các file trong `.claude/`.

## Mirror
- Thay đổi tương ứng đã được mirror sang `.claude/`.
