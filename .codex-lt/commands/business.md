Phân tích nghiệp vụ feature từ `PRD`, `US`, `HLD`, `Figma` và map sang codebase:

`$ARGUMENTS`

Thực hiện theo thứ tự:
1. Đọc `.codex/context/shared/project_analysis.md`.
2. Đọc skill `.codex/skills/analysis/feature_business_analysis.md`.
3. Nếu có docs và/hoặc Figma, đọc thêm workflow `.codex/workflows/feature_source_workflows.md` và chốt scenario.
4. Nếu task có nhiều nguồn, nạp thêm `.codex/skills/analysis/project_docs_intelligence.md` + `.codex/workflows/auto_agent_execution.md` để tạo `Source Registry`, `Traceability Matrix`, `Task Board`.
5. Nếu có Figma, đọc thêm `.codex/skills/analysis/figma_analysis.md`.
6. Nếu có docs, tổng hợp một `feature brief`; nếu chỉ có Figma, tạo `ui brief`.
7. Ghi hoặc cập nhật brief đó vào `.codex/context/history/` nếu tài liệu đủ lớn để tái sử dụng.
8. Trace brief đó sang layer code hiện có của repo.
9. Chỉ rõ:
   - in-scope / out-of-scope
   - FR / AC / BR
   - API/data/event impact
   - UI/state impact
   - gaps và conflict giữa docs
10. Nếu prompt bộc lộ gap của agent system, đọc thêm skill `.codex/skills/context/self_improvement.md`, workflow `.codex/workflows/post_prompt_improvement.md`, skill `.codex/skills/context/change_logging.md`, và workflow `.codex/workflows/change_logging.md`, rồi chọn no-op / backlog / lesson / patch và ghi log nếu có change.

Kết quả cần có:
- Scenario hiện tại
- Business summary
- Traceability `PRD -> US -> HLD -> Figma -> Code`
- Phạm vi implement/review/test
- Risks, assumptions, open questions
- Improvement action nếu có
- Log file nếu có thay đổi hệ thống
