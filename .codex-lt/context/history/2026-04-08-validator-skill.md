# 2026-04-08 Validator Skill

## Bối cảnh
Repo đã có analyst/coder/reviewer/test-writer nhưng chưa có một skill riêng để chuẩn hóa việc verify sau thay đổi. Điều này dễ làm câu “đã kiểm rồi” bị mơ hồ giữa static review, analyze, codegen và manual flow.

## Những gì đã chốt
- Thêm skill `validator`.
- Thêm command `/validate`.
- Coder phải dùng validator trước khi bàn giao.
- Reviewer phải đánh giá thêm validation gaps, không chỉ bug trong diff.
- Test-writer phải map test vào validation matrix để biết phần nào còn cần manual verify.

## Lý do
Repo hiện gần như chưa có test suite sẵn, nên verification thực tế phải là tổ hợp của analyze, codegen, localization checks và manual flow verification. Nếu không chuẩn hóa, mỗi agent sẽ báo mức độ verify khác nhau.

## Verify
- `.codex/skills/validator.md` đã có validation matrix theo repo này.
- `.codex/commands/validate.md` đã sẵn sàng làm entry point.
- `implement`, `review`, `test` đã biết nối thêm `validator`.
