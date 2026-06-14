Phân tích task sau bằng `Analyst` agent của Codex:

`$ARGUMENTS`

Thực hiện theo thứ tự:
1. Đọc `.codex/context/shared/project_analysis.md`.
2. Đọc `.codex/skills/context/agent_activity_notification.md`.
3. Ngay khi bắt đầu, thông báo `Active Agent: Analyst` và cập nhật `.codex/context/shared/agent_activity_status.md`.
4. Đọc `.codex/agents/analyst.md`.
5. Đọc toàn bộ skill được liệt kê trong agent đó.
6. Trace đúng file và layer liên quan trước khi kết luận.
7. Nếu task có docs và/hoặc Figma, đọc thêm workflow `.codex/workflows/feature_source_workflows.md` và chốt scenario hiện tại.
8. Nếu task có nhiều nguồn tài liệu hoặc user yêu cầu tự chia task, nạp thêm `.codex/skills/analysis/project_docs_intelligence.md` + `.codex/workflows/auto_agent_execution.md` để tạo `Source Registry` và `Task Board`.
9. Nếu task có Figma URL/node/screenshot, nạp thêm skill `figma_analysis`.
10. Nếu task có PRD/US/HLD, nạp thêm skill `feature_business_analysis`.
11. Nếu task có `PRD/US/HLD`, tổng hợp hoặc refresh `feature brief`; nếu chỉ có Figma, tổng hợp hoặc refresh `ui brief` trong `.codex/context/history/`.
12. Nếu có ambiguity kỹ thuật (library/architecture/build), đề xuất hoặc chuyển sang `.codex/commands/tech-lead.md` để chốt `Tech Decision Note` trước khi implement.
13. Nếu prompt bộc lộ gap của agent system, đọc thêm skill `.codex/skills/context/self_improvement.md`, workflow `.codex/workflows/post_prompt_improvement.md`, skill `.codex/skills/context/change_logging.md`, và workflow `.codex/workflows/change_logging.md`, rồi chọn no-op / backlog / lesson / patch và ghi log nếu có change.
14. Nếu có giá trị lâu dài, cập nhật `.codex/context/history/` hoặc lessons theo skill tương ứng.

Trả kết quả gồm:
- Tóm tắt vấn đề hoặc mục tiêu
- Scenario hiện tại và nguồn đầu vào đang có
- Trace theo file/layer
- Root cause hoặc giả thuyết mạnh nhất
- File cần sửa và kế hoạch implement ngắn
- Rủi ro, verify path, hoặc câu hỏi còn mở
- Improvement action nếu có
- Log file nếu có thay đổi hệ thống
