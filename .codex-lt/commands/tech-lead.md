Phân tích và chốt quyết định kỹ thuật bằng `Tech Lead` agent của Codex:

`$ARGUMENTS`

Thực hiện theo thứ tự:
1. Đọc `.codex/context/shared/project_analysis.md`.
2. Đọc `.codex/skills/context/agent_activity_notification.md`.
3. Ngay khi bắt đầu, thông báo `Active Agent: Tech Lead` và cập nhật `.codex/context/shared/agent_activity_status.md`.
4. Đọc `.codex/agents/tech-lead.md`.
5. Đọc toàn bộ skill được liệt kê trong agent đó.
6. Nếu task có docs/Figma, đọc thêm `.codex/workflows/feature_source_workflows.md`.
7. Nếu task nhiều nguồn hoặc chạm nhiều module, nạp thêm `.codex/skills/analysis/project_docs_intelligence.md` và `.codex/skills/analysis/deep_project_understanding.md`.
8. Nếu task là greenfield, new package, hoặc new module foundation, đọc thêm `.codex/skills/architecture/codebase_bootstrap.md`.
9. Dùng `.codex/skills/architecture/tech_lead_decision.md` để lập option matrix và chốt decision.
10. Xuất `Tech Decision Note` và handoff cho coder: file/layer plan, verify path, rollback plan.
11. Nếu có thay đổi hệ thống agent/skill/workflow, chạy self-improvement loop và ghi log theo `.codex/workflows/change_logging.md`.

Trả kết quả gồm:
- Problem và constraints
- Option matrix + decision cuối
- Impact vào codebase/build/architecture
- Handoff cho coder (implementation + verify + rollback)
- Risks / open questions
- Log file nếu có thay đổi hệ thống
