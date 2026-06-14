# 2026-04-15 Root Claude MD Alias

- Time: `2026-04-15 08:40:00 +0700`
- Trigger: User yêu cầu làm bước tiếp theo để Claude tooling auto-discover tốt hơn.
- Change type: `documentation`

## Files touched
- `CLAUDE.md`
- `claude.md`
- `.codex/context/history/2026-04-15-root-claude-md-alias.md`
- `.claude/context/history/2026-04-15-root-claude-md-alias.md`

## Summary
- Thêm `CLAUDE.md` ở root repo làm uppercase alias cho tooling ưu tiên auto-discover file chuẩn.
- Giữ `CLAUDE.md` đủ nội dung để có thể được đọc trực tiếp, không phụ thuộc redirect sang `claude.md`.
- Cập nhật `claude.md` để coi `CLAUDE.md` là file bắt buộc phải log khi thay đổi.

## Reason
- Một số workflow hoặc tooling của Claude chỉ tìm `CLAUDE.md` ở root repo.
- Alias rỗng hoặc chỉ redirect bằng một dòng có thể không đủ cho tool đọc bối cảnh; vì vậy file alias giữ luôn nội dung thực.

## Expected effect
- Tăng khả năng auto-discover bộ agent Claude trong repo này.
- Giảm rủi ro tool không nạp được hướng dẫn vì khác casing tên file.

## Mirror
- Thay đổi tương ứng đã được mirror sang `.claude/`.
