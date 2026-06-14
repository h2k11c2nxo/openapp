# Change Logging Workflow

## Mục tiêu
Biến logging thành bước bắt buộc mỗi khi agent system hoặc context có thay đổi thực tế.

## Trigger
- Có file nào trong `AGENTS.md`, `agents/`, `.codex/`, `.claude/`, `context/` vừa được thêm, sửa hoặc xóa.
- Self-improvement loop chọn `backlog`, `lesson`, hoặc `patch`.

## Bước thực hiện
1. Xác định loại thay đổi: skill / agent / workflow / command / context / backlog / lesson / patch.
2. Gom các file liên quan của cùng một thay đổi thành một entry log rõ ràng.
3. Tạo mới hoặc cập nhật note trong `.codex/context/history/`.
4. Ghi đủ: trigger, change type, files touched, summary, reason, expected effect.
5. Nếu thay đổi mirror sang `.claude/`, tạo hoặc cập nhật log tương ứng ở `.claude/context/history/`.
6. Trả lại `Log file` trong output nếu có thay đổi.

## Guardrails
- Không đổi file xong mới “để đó”, phải log ngay.
- Không ghi log mơ hồ.
- Một thay đổi lớn có thể có một log gộp, nhưng phải liệt kê đủ file chạm.
