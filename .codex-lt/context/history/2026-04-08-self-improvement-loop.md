# 2026-04-08 Self Improvement Loop

## Bối cảnh
Agent system đã có nhiều skill/workflow cho code, docs, Figma và validation, nhưng chưa có cơ chế rõ để tự retrospective và cải tiến sau mỗi prompt đáng kể.

## Những gì đã chốt
- Thêm skill `self_improvement`.
- Thêm workflow `post_prompt_improvement`.
- Thêm `improvement_backlog.md` trong `context/shared/`.
- Thêm command `/improve`.
- Nối self-improvement loop vào agent và command chính.

## Lý do
Nếu không có vòng cải tiến riêng, mỗi prompt mới chỉ được xử lý xong rồi bỏ qua, dẫn đến:
- lặp lại cùng một friction
- patch hệ thống theo cảm tính
- không phân biệt rõ backlog, lesson và patch trực tiếp

## Verify
- `.codex/skills/self_improvement.md` mô tả decision tree no-op / backlog / lesson / patch.
- `.codex/workflows/post_prompt_improvement.md` mô tả loop sau prompt.
- `.codex/context/shared/improvement_backlog.md` là nơi chứa tín hiệu chưa đủ chín.
