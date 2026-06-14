# Change Logging

## Mục tiêu
Đảm bảo mọi thay đổi thực tế vào agent system hoặc context đều có log rõ, dễ truy vết, ngay trong cùng turn tạo thay đổi.

## Đọc khi nào
- Khi sửa `AGENTS.md`.
- Khi sửa `agents/`, `.codex/`, `.claude/`.
- Khi sửa `context/shared/`, `context/history/`, `lessons`, `backlog`.
- Khi self-improvement loop chọn `backlog`, `lesson`, hoặc `patch`.

## Rule cứng
- Không có change thực tế mà không có log.
- `No-op` không cần log.
- `Backlog`, `lesson`, `patch`, thêm command, đổi workflow, đổi agent, đổi skill đều phải có log.
- Nếu thay đổi mirror giữa `.codex/` và `.claude/`, một log có thể ghi chung nhưng phải nêu rõ cả hai phía.

## Nơi log
- Ưu tiên `.codex/context/history/YYYY-MM-DD-short-topic.md`.
- Có thể append vào note cùng ngày nếu cùng một chủ đề.
- Nếu thay đổi ảnh hưởng cả `.codex` và `.claude`, cập nhật cả history note tương ứng của hai hệ.

## Nội dung log bắt buộc
- `Time` hoặc `Date`
- `Trigger`: prompt, correction, hoặc friction dẫn tới thay đổi
- `Change type`: backlog / lesson / patch / command / workflow / agent / skill / context
- `Files touched`
- `Summary`
- `Reason`
- `Expected effect` hoặc `Follow-up`

## Cách log tốt
- Nêu đúng file path, không ghi chung chung kiểu “update some docs”.
- Tóm tắt delta thật sự, không copy nguyên prompt.
- Nếu có verify, ghi ngắn command hoặc cách kiểm tra.
- Nếu còn residual risk hoặc follow-up, ghi rõ.

## Không đạt yêu cầu
- Chỉ ghi “updated agents”.
- Chỉ ghi một câu rất ngắn mà không có file touched.
- Chỉ log patch mà bỏ qua backlog hoặc lesson update.
- Ghi log ở turn sau thay vì cùng turn đã đổi file.

## Output ngắn khuyến nghị
- `Decision`
- `Change`
- `Log file`
- `Files touched`
