Review task sau bằng `Reviewer` agent của Codex:

`$ARGUMENTS`

Thực hiện theo thứ tự:
1. Đọc `.codex/context/shared/project_analysis.md`.
2. Đọc `.codex/skills/context/agent_activity_notification.md`.
3. Ngay khi bắt đầu, thông báo `Active Agent: Reviewer` và cập nhật `.codex/context/shared/agent_activity_status.md`.
4. Đọc `.codex/agents/reviewer.md`.
5. Đọc toàn bộ skill được liệt kê trong agent đó.
6. Review theo flow thực tế của feature, không chỉ theo diff từng file.
7. Nếu review một thay đổi theo Figma, nạp thêm skill `figma_analysis`.
8. Nếu có PRD/US/HLD, nạp thêm skill `feature_business_analysis`.
9. Nếu task có docs và/hoặc Figma, đọc thêm workflow `.codex/workflows/feature_source_workflows.md` và chốt scenario.
10. Nếu task có nhiều nguồn, nạp thêm `.codex/skills/analysis/project_docs_intelligence.md` + `.codex/workflows/auto_agent_execution.md` để review theo `Task Board`.
11. Nếu cần đánh giá mức verify đã đủ chưa, nạp thêm skill `validator`.
12. Nếu task có `PRD/US/HLD`, đọc `feature brief`; nếu chỉ có Figma, đọc `ui brief` trong `.codex/context/history/` trước khi kết luận.
13. Ưu tiên bug, regression, missing test và vi phạm convention trước style comment.
14. Nếu không có finding rõ ràng, nêu testing gap hoặc assumption còn lại.
15. Sau khi review xong, đọc thêm skill `.codex/skills/context/self_improvement.md`, workflow `.codex/workflows/post_prompt_improvement.md`, skill `.codex/skills/context/change_logging.md`, và workflow `.codex/workflows/change_logging.md`, rồi chọn no-op / backlog / lesson / patch nếu phát hiện review gap lặp lại và ghi log nếu có change.

Kết quả cần có:
- Findings theo mức độ nghiêm trọng
- File/khu vực ảnh hưởng
- Scenario hiện tại
- Validation gaps hoặc verify còn thiếu
- Open questions hoặc assumptions
- Tóm tắt rất ngắn sau cùng nếu cần
- Improvement action nếu có
- Log file nếu có thay đổi hệ thống
