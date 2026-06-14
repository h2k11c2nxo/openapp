Alias nhanh của `/orchestrate` cho flow auto end-to-end.

Tự điều phối multi-agent cho task end-to-end theo toàn bộ tài liệu đầu vào:

`$ARGUMENTS`

Thực hiện theo thứ tự:
1. Đọc `.codex/context/shared/project_analysis.md`.
2. Đọc `.codex/skills/context/agent_activity_notification.md`.
3. Ngay khi bắt đầu, thông báo cho user flow active hiện tại và cập nhật `.codex/context/shared/agent_activity_status.md`.
4. Đọc `.codex/skills/analysis/project_docs_intelligence.md`.
5. Đọc `.codex/workflows/auto_agent_execution.md`.
6. Đọc `.codex/agents/self-learning.md` để biết phase closeout bắt buộc.
7. Nếu task có docs/Figma, đọc thêm `.codex/workflows/feature_source_workflows.md`.
8. Tạo `Source Registry`, `Traceability Matrix`, `Task Board`.
9. Tự phân task cho `Analyst -> Tech Lead (nếu cần) -> Coder -> Test Writer/Validator -> Reviewer -> Self-Learning` theo dependency.
10. Mỗi handoff phải có: scenario, task id, source, assumptions, output kỳ vọng, verify path.
11. Ghi/cập nhật `feature brief` hoặc `ui brief` trong `.codex/context/history/` để các agent dùng chung.
12. Tổng hợp kết quả triển khai: done/in-progress/blocked, validation status, residual risk.
13. Chạy phase `Self-Learning` theo `.codex/agents/self-learning.md` + `.codex/workflows/post_prompt_improvement.md`.
14. Nếu `Self-Learning` chọn action khác `no-op` hoặc case là `agent-caused defect`, cập nhật artifact tương ứng và ghi log theo `.codex/workflows/change_logging.md`.

Kết quả cần có:
- Scenario và nguồn đầu vào đã dùng
- Source Registry (rút gọn)
- Task Board theo owner
- Output theo từng agent
- Tech Decision Note nếu có phase Tech Lead
- Validation summary
- Review summary sau validation
- Residual risks / open questions
- Self-Learning decision
- Log file nếu có thay đổi hệ thống
