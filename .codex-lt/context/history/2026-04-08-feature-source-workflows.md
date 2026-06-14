# 2026-04-08 Feature Source Workflows

## Bối cảnh
Bộ agent trước đây đã biết đọc `PRD/US/HLD/Figma`, nhưng chưa có workflow rõ cho các tình huống thiếu một phần nguồn đầu vào.

## Những gì đã chốt
- Thêm workflow `feature_source_workflows`.
- Chuẩn hóa 3 scenario:
  - `docs + figma`
  - `docs only`
  - `figma only`
- Nếu có docs: dùng `feature brief`.
- Nếu chỉ có Figma: dùng `ui brief`.
- Analyst là agent đầu tiên phải phân loại scenario và tạo brief tương ứng.

## Lý do
Nếu không chốt scenario ngay đầu, coder/reviewer/test-writer rất dễ áp cùng một kỳ vọng cho mọi task, dẫn đến:
- đòi visual parity khi không có Figma
- tự bịa business rule khi chỉ có Figma
- thiếu explicit assumptions khi chỉ có docs

## Verify
- `.codex/workflows/feature_source_workflows.md` đã mô tả rõ workflow cho từng agent theo từng scenario.
- `.codex/agents/*` và `.codex/commands/*` đã biết nạp skill này khi task có docs và/hoặc Figma.
