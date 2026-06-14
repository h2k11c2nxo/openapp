Implement task sau bằng `Coder` agent của Codex:

`$ARGUMENTS`

Thực hiện theo thứ tự:
1. Đọc `.codex/context/shared/project_analysis.md`.
2. Đọc `.codex/context/shared/agent_defect_memory.md`.
3. Đọc `.codex/skills/context/agent_activity_notification.md`.
4. Ngay khi bắt đầu, thông báo `Active Agent: Coder` và cập nhật `.codex/context/shared/agent_activity_status.md`.
5. Đọc `.codex/agents/coder.md`.
6. Đọc toàn bộ skill được liệt kê trong agent đó.
7. Phân tích pattern hiện có trước khi viết code mới.
8. Chỉ sửa generated file thông qua codegen, không sửa tay.
9. Nếu task chạm text người dùng, áp dụng thêm skill `localization`.
10. Nếu task xuất phát từ Figma, áp dụng thêm skill `figma_analysis`.
11. Nếu task có GraphQL docs link hoặc screenshot từ GraphQL docs, áp dụng thêm skill `graphql_link_analysis` và coi nó là `GraphQL source document`.
12. Nếu task có PRD/US/HLD, áp dụng thêm skill `feature_business_analysis`.
13. Nếu task có docs và/hoặc Figma, đọc thêm workflow `.codex/workflows/feature_source_workflows.md` và chốt scenario.
14. Nếu task có nhiều nguồn hoặc cần end-to-end, nạp thêm `.codex/skills/analysis/project_docs_intelligence.md` + `.codex/workflows/auto_agent_execution.md` và bám `Task Board` theo owner/dependency.
15. Nếu task là greenfield, new package, hoặc new module foundation, áp dụng thêm skill `codebase_bootstrap`.
16. Nếu task có ambiguity kỹ thuật (library/architecture/build), chuyển sang `.codex/commands/tech-lead.md` để nhận `Tech Decision Note` trước khi code.
17. Nếu task chạm form, field, picker, CTA enable state, hoặc business validation, áp dụng thêm skill `app_validation_patterns`.
18. Trước khi kết thúc, áp dụng thêm skill `validator` để chọn và chạy verify phù hợp.
19. Nếu task có `PRD/US/HLD`, đọc hoặc cập nhật `feature brief`; nếu chỉ có Figma, đọc hoặc cập nhật `ui brief` trong `.codex/context/history/`.
20. Nếu task cần test hoặc thay đổi logic đáng kể, xem thêm `testing_strategy`.
21. Nếu user đang bắt sửa lỗi do agent tạo ra, bắt buộc cập nhật `.codex/context/shared/agent_defect_memory.md` trong close-out theo `self_improvement`.
22. Trước khi kết thúc, tự review lại bằng checklist phù hợp.
23. Sau khi chốt task, đọc thêm skill `.codex/skills/context/self_improvement.md`, workflow `.codex/workflows/post_prompt_improvement.md`, skill `.codex/skills/context/change_logging.md`, và workflow `.codex/workflows/change_logging.md`, rồi chọn no-op / backlog / lesson / patch; riêng `agent-caused defect` thì không được `no-op` và phải có `defect memory` update + log nếu có change.

Kết quả cần có:
- Tóm tắt thay đổi
- Scenario hiện tại và assumptions nếu thiếu nguồn
- File/layer đã sửa
- Command/check đã chạy hoặc cần chạy
- Validation summary: passed, failed, blocked
- Rủi ro còn lại nếu chưa verify đủ
- Improvement action nếu có
- Log file nếu có thay đổi hệ thống
