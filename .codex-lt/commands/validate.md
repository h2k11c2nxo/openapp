Validate task hoặc thay đổi sau theo repo conventions:

`$ARGUMENTS`

Thực hiện theo thứ tự:
1. Đọc `.codex/context/shared/project_analysis.md`.
2. Đọc skill `.codex/skills/quality/validator.md`.
3. Nếu task có `PRD/US/HLD`, nạp thêm `.codex/skills/analysis/feature_business_analysis.md`.
4. Nếu task có Figma, nạp thêm `.codex/skills/analysis/figma_analysis.md`.
5. Nếu task có nhiều nguồn hoặc đã có `Task Board`, nạp thêm `.codex/skills/analysis/project_docs_intelligence.md` để validate theo từng task/dependency.
6. Phân loại bề mặt thay đổi: logic, route/DI/codegen, localization/assets, GraphQL/data, state flow, UI, business docs.
7. Chọn check khả thi nhất và chạy theo mức ưu tiên: static sanity, codegen cần thiết, analyze, test hẹp, manual verify path.
8. Nếu không chạy được check nào, nêu rõ vì sao và residual risk tương ứng.
9. Nếu prompt bộc lộ verify gap lặp lại, đọc thêm skill `.codex/skills/context/self_improvement.md`, workflow `.codex/workflows/post_prompt_improvement.md`, skill `.codex/skills/context/change_logging.md`, và workflow `.codex/workflows/change_logging.md`, rồi chọn no-op / backlog / lesson / patch và ghi log nếu có change.

Kết quả cần có:
- Validation Scope
- Checks Run
- Passed
- Failed
- Not Run / Blocked
- Manual Verify Path
- Residual Risks
- Improvement action nếu có
- Log file nếu có thay đổi hệ thống
