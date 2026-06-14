Phân tích hoặc triển khai task Figma sau theo conventions của repo:

`$ARGUMENTS`

Thực hiện theo thứ tự:
1. Đọc `.codex/context/shared/project_analysis.md`.
2. Đọc skill `.codex/skills/analysis/figma_analysis.md`.
3. Nếu task có docs và/hoặc Figma, đọc thêm workflow `.codex/workflows/feature_source_workflows.md` và chốt scenario.
4. Nếu task có `PRD/US/HLD`, nạp thêm `.codex/skills/analysis/feature_business_analysis.md`.
5. Nếu task có nhiều nguồn hoặc cần end-to-end, nạp thêm `.codex/skills/analysis/project_docs_intelligence.md` + `.codex/workflows/auto_agent_execution.md`.
6. Nếu task dẫn tới code, nạp thêm `.codex/skills/implementation/write_code.md`, `.codex/skills/architecture/state_flow_patterns.md`, `.codex/skills/architecture/routing_di_codegen.md`, `.codex/skills/implementation/localization.md` khi cần.
7. Nếu có Figma MCP, lấy design context và screenshot trước khi kết luận.
8. Map design sang Flutter conventions hiện có của repo, không copy literal từ output React/Tailwind.
9. Tách rõ phần:
   - phân tích design
   - mapping sang code hiện có
   - phần còn thiếu API/flow/routing/localization
10. Nếu prompt bộc lộ gap của agent system, đọc thêm skill `.codex/skills/context/self_improvement.md`, workflow `.codex/workflows/post_prompt_improvement.md`, skill `.codex/skills/context/change_logging.md`, và workflow `.codex/workflows/change_logging.md`, rồi chọn no-op / backlog / lesson / patch và ghi log nếu có change.

Kết quả cần có:
- Scenario hiện tại
- Phân tích cấu trúc screen/component
- Mapping sang widget/style/asset/state flow trong repo
- Mapping giữa Figma và `PRD/US/HLD` nếu task có business docs
- File hoặc layer sẽ bị ảnh hưởng nếu implement
- Rủi ro, mismatch, hoặc phần design chưa có data flow thật
- Improvement action nếu có
- Log file nếu có thay đổi hệ thống
