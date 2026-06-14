Viết hoặc đề xuất test cho task sau bằng `Test Writer` agent của Codex:

`$ARGUMENTS`

Thực hiện theo thứ tự:
1. Đọc `.codex/context/shared/project_analysis.md`.
2. Đọc `.codex/skills/context/agent_activity_notification.md`.
3. Ngay khi bắt đầu, thông báo `Active Agent: Test Writer` và cập nhật `.codex/context/shared/agent_activity_status.md`.
4. Đọc `.codex/agents/test-writer.md`.
5. Đọc toàn bộ skill được liệt kê trong agent đó.
6. Nếu task có docs và/hoặc Figma, đọc thêm workflow `.codex/workflows/feature_source_workflows.md` và chốt scenario.
7. Nếu cần map test vào verify tổng thể, nạp thêm `validator`.
8. Nếu task có `PRD/US/HLD`, nạp thêm `feature_business_analysis`; nếu có Figma, nạp thêm `figma_analysis`.
9. Nếu task có nhiều nguồn, nạp thêm `.codex/skills/analysis/project_docs_intelligence.md` + `.codex/workflows/auto_agent_execution.md` để map test theo `Task Board`.
10. Nếu task có `PRD/US/HLD`, đọc `feature brief`; nếu chỉ có Figma, đọc `ui brief` trong `.codex/context/history/` trước khi chọn test cases.
11. Ưu tiên test logic/cubit có giá trị cao trước widget test nặng.
12. Mirror cấu trúc `lib/` trong `test/`.
13. Nếu chưa đủ điều kiện để viết test đáng giá, nêu rõ gap và đề xuất phạm vi test tối ưu.
14. Sau khi chốt test strategy, đọc thêm skill `.codex/skills/context/self_improvement.md`, workflow `.codex/workflows/post_prompt_improvement.md`, skill `.codex/skills/context/change_logging.md`, và workflow `.codex/workflows/change_logging.md`, rồi chọn no-op / backlog / lesson / patch nếu có testability gap lặp lại và ghi log nếu có change.

Kết quả cần có:
- Test đã thêm hoặc đề xuất test nên thêm
- Scenario hiện tại
- Hành vi được cover
- AC/business rules đã được map vào test cases nào
- Phần còn lại phải manual verify theo `validator`
- Command/check đã chạy hoặc cần chạy
- Gaps còn lại
- Improvement action nếu có
- Log file nếu có thay đổi hệ thống
