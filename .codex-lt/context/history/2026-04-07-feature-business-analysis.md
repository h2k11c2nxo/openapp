# 2026-04-07 Feature Business Analysis Skill

## Bối cảnh
Repo đã có skill phân tích code, Figma và architecture, nhưng chưa có contract rõ cho việc phối hợp giữa `PRD`, `US`, `HLD`, `Figma` và nhiều agent cùng làm trên một feature.

## Những gì đã chốt
- Thêm skill `feature_business_analysis`.
- Xác định thứ tự đọc chuẩn: `PRD -> US -> HLD -> Figma -> code`.
- Chốt rule ưu tiên tài liệu:
  - scope/product: `PRD`
  - behavior cụ thể và AC: `US`
  - service/data/API/event: `HLD`
  - structure UI/visual state: `Figma`
- Yêu cầu agent đầu tiên phải tổng hợp một feature brief trong `context/history/` để các agent sau reuse.
- Yêu cầu reviewer và test-writer đối chiếu với business rules, không chỉ với code hiện tại.

## Lý do
Nếu không có feature brief dùng chung, analyst, coder, reviewer và test-writer rất dễ đọc cùng một bộ tài liệu nhưng suy ra scope khác nhau, nhất là khi Figma và business docs không hoàn toàn khớp.

## Verify
- `.codex/agents/*` đã biết đọc hoặc cập nhật feature brief khi có `PRD/US/HLD/Figma`.
- `.codex/commands/*` đã hướng dẫn nạp skill này và reuse feature brief.
- `figma_analysis` đã biết phối hợp với business docs thay vì đứng riêng.
