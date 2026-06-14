# Write Context

## Mục tiêu
Giữ lại ngữ cảnh hữu ích cho Codex mà không biến `.codex/context/` thành bản sao của source code.

## Cấu trúc dùng trong repo này
- `.codex/context/shared/`: tri thức bền vững của repo.
- `.codex/context/history/`: ghi chú theo task hoặc theo ngày.

## File shared nên đọc trước
- `.codex/context/shared/project_analysis.md`
- `.codex/context/shared/lessons_learned.md`
- `.codex/context/shared/improvement_backlog.md`

## Khi nào nên ghi
- Có quyết định kỹ thuật ảnh hưởng nhiều file.
- Có trace quan trọng giúp người sau không phải đọc lại từ đầu.
- Có pitfall/repo-specific rule mới được xác minh.
- Có manual verify path hoặc command đặc biệt cho một flow khó.
- Có tín hiệu cải tiến agent system sau prompt nhưng chưa đủ chín để thành lesson.
- Có `Source Registry`, `Traceability Matrix`, `Task Board` cần tái sử dụng giữa nhiều agent.
- Có bất kỳ thay đổi thực tế nào vào `AGENTS.md`, `agents/`, `.codex/`, `.claude/`, `shared/`, `lessons`, `backlog`, `skills`, `commands`, hoặc `workflows`.

## Cách ghi
- `shared/`: chỉ giữ kiến thức bền vững, ví dụ pattern, bẫy kiến trúc, command chuẩn.
- `shared/improvement_backlog.md`: giữ các cải tiến hợp lý nhưng chưa đủ chắc để patch hoặc promote thành lesson.
- `history/`: tên file theo dạng `YYYY-MM-DD-short-topic.md`.
- Mọi thay đổi thực tế vào agent system hoặc context phải tạo mới hoặc cập nhật một log trong `history/` ngay trong cùng turn.
- Mỗi note nên có:
  - thời điểm hoặc ngày
  - trigger hoặc prompt
  - loại thay đổi
  - file liên quan
  - tóm tắt thay đổi
  - lý do
  - tác động mong đợi hoặc follow-up
  - verify hoặc command nếu hữu ích

## Không nên ghi
- Log dài dòng theo kiểu từng bước shell.
- Nội dung có thể đọc lại trực tiếp từ source code.
- Nhận xét tạm thời chưa được xác minh.

## Nguyên tắc
- Ngắn, cụ thể, có đường dẫn file nếu cần.
- Không trùng lặp giữa `shared/` và `history/`.
- Nếu phát hiện lesson bền vững, cập nhật `shared/lessons_learned.md`.
- Nếu mới chỉ là tín hiệu cải tiến, cập nhật `shared/improvement_backlog.md`.
- Không có change thực tế mà không có log rõ.
