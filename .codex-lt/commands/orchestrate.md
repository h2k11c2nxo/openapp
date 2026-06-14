Tự điều phối multi-agent cho task end-to-end theo toàn bộ tài liệu đầu vào.
Alias tương đương: `/auto`.

`$ARGUMENTS`

Thực hiện theo thứ tự:
1. Đọc `.codex/context/shared/project_analysis.md`.
2. Đọc `.codex/skills/context/agent_activity_notification.md`.
3. Ngay khi bắt đầu, thông báo cho user flow active hiện tại và cập nhật `.codex/context/shared/agent_activity_status.md`.
4. Đọc `.codex/skills/analysis/project_docs_intelligence.md`.
5. Đọc `.codex/workflows/auto_agent_execution.md`.
6. Nếu task có docs/Figma, đọc thêm `.codex/workflows/feature_source_workflows.md`.
7. Tạo `Source Registry`, `Traceability Matrix`, `Task Board`.
8. Tự phân task cho `Analyst -> Tech Lead (nếu cần) -> Coder -> Reviewer -> Test Writer` theo dependency.
9. Mỗi handoff phải có: scenario, task id, source, assumptions, output kỳ vọng, verify path.
10. Ghi/cập nhật `feature brief` hoặc `ui brief` trong `.codex/context/history/` để các agent dùng chung.
11. Tổng hợp kết quả cuối: done/in-progress/blocked, validation status, residual risk.
12. Nếu có thay đổi hệ thống agent, chạy `.codex/skills/context/self_improvement.md` + `.codex/workflows/post_prompt_improvement.md` và ghi log theo `.codex/workflows/change_logging.md`.

Kết quả cần có:
- Scenario và nguồn đầu vào đã dùng
- Source Registry (rút gọn)
- Task Board theo owner
- Output theo từng agent
- Tech Decision Note nếu có phase Tech Lead
- Validation summary
- Residual risks / open questions
- Log file nếu có thay đổi hệ thống
