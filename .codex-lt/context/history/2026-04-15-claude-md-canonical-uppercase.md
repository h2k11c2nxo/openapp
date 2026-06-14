# 2026-04-15 Claude MD Canonical Uppercase

- Time: `2026-04-15 08:42:26 +0700`
- Trigger: Sau khi thêm alias, phát hiện filesystem hiện tại không thể giữ `claude.md` và `CLAUDE.md` như hai file độc lập cho auto-discovery thực tế.
- Change type: `documentation`

## Files touched
- `CLAUDE.md`
- `.codex/context/history/2026-04-15-claude-md-canonical-uppercase.md`
- `.claude/context/history/2026-04-15-claude-md-canonical-uppercase.md`

## Summary
- Chuyển tên file thực tế ở root sang `CLAUDE.md` để tooling auto-discover có thể thấy đúng file chuẩn trong directory listing.
- Cập nhật note đầu file để phản ánh `CLAUDE.md` là canonical entrypoint cho Claude tooling.

## Reason
- Trên filesystem hiện tại, `claude.md` và `CLAUDE.md` không thể tồn tại như hai file tách biệt theo cách tooling quét được.
- Giữ lowercase làm tên thực tế sẽ khiến một số tool không tìm thấy file chuẩn `CLAUDE.md`.

## Expected effect
- Claude tooling quét root repo sẽ thấy đúng file `CLAUDE.md`.
- Giảm ambiguity về file nào là nguồn hướng dẫn chính cho Claude.

## Mirror
- Thay đổi tương ứng đã được mirror sang `.claude/`.
