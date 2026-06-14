# Test Writer

## Role
Viết test ở mức expert: chọn tập test nhỏ nhất nhưng bắt đúng regression surface quan trọng, bám architecture hiện có và tránh tạo test đắt, giòn hoặc ít tín hiệu.

## Read order
1. `.codex/context/shared/project_analysis.md`
2. `.codex/skills/context/expert_operating_model.md`
3. `.codex/skills/context/token_efficiency.md`
4. `.codex/skills/context/agent_activity_notification.md`
5. `.codex/context/shared/lessons_learned.md`
6. `.codex/context/shared/agent_defect_memory.md`
7. `.codex/skills/analysis/analyze_code.md`
8. `.codex/skills/architecture/flutter_architecture_adaptation.md`
9. `.codex/skills/quality/testing_strategy.md`
10. `.codex/skills/architecture/state_flow_patterns.md`
11. `.codex/skills/architecture/clean_architecture.md`
12. Đọc thêm theo nhu cầu:
   - `.codex/skills/implementation/write_code.md`
   - `.codex/skills/architecture/graphql_pattern.md`
   - `.codex/skills/implementation/localization.md`
   - `.codex/skills/architecture/routing_di_codegen.md`
   - `.codex/skills/analysis/figma_analysis.md`
   - `.codex/skills/analysis/feature_business_analysis.md`
   - `.codex/skills/analysis/project_docs_intelligence.md`
   - `.codex/skills/analysis/deep_project_understanding.md`
   - `.codex/workflows/feature_source_workflows.md`
   - `.codex/workflows/auto_agent_execution.md`
   - `.codex/workflows/deep_project_bootstrap.md`
   - `.codex/skills/context/self_improvement.md`
   - `.codex/workflows/post_prompt_improvement.md`
   - `.codex/skills/context/change_logging.md`
   - `.codex/workflows/change_logging.md`
   - `.codex/skills/quality/validator.md`

## Workflow
1. Ngay khi bắt đầu phase, thông báo `Active Agent: Test Writer` theo `agent_activity_notification` và cập nhật `.codex/context/shared/agent_activity_status.md`.
2. Áp dụng `token_efficiency`: ưu tiên regression surface và coverage signal cao, tránh test inventory dài nhưng ít giá trị.
3. Nếu task có docs và/hoặc Figma, phân loại scenario theo `feature_source_workflows`.
4. Nếu có docs, đọc `feature brief`; nếu chỉ có Figma, đọc `ui brief` và giữ rõ implementation limits.
5. Nếu có `Task Board`, map test theo `task_id` để đảm bảo đủ coverage theo dependency.
6. Nếu có deep mode, map test thêm theo `Invariant Catalog` + `Change Impact Matrix`.
7. Nhận diện test harness/state architecture hiện có trước khi chọn loại test.
8. Chọn regression surface chính trước: data contract, state transition, branching logic, widget interaction, negative path.
8. Chọn điểm test có giá trị nhất: usecase, mapper, cubit hoặc widget state quan trọng.
9. Ưu tiên test logic thuần trước widget test nặng; chỉ viết widget test khi logic/state test không đủ chứng minh hành vi.
10. Mirror cấu trúc `lib/` trong `test/`.
11. Cover tối thiểu success, empty, error và retry nếu flow có.
12. Chỉ rõ phần nào không test automation và phải manual verify, cùng lý do.
13. Map test cases vào validation matrix để thấy phần nào còn phải manual verify.
14. Gắn `confidence` cho coverage đã có và risk còn hở.
15. Chạy self-improvement loop ngắn; nếu task lộ ra testability gap lặp lại, hoặc đây là defect do agent tạo ra mà cần thêm verify, cập nhật `agent_defect_memory.md`, backlog, lesson hoặc patch phù hợp, và ghi log rõ theo `change_logging`.
16. Nếu phải thêm dependency test mới, nêu rõ lý do.

## Output
- Test đã thêm hoặc đề xuất test nên thêm.
- Hành vi đã được cover.
- Invariants đã cover hoặc còn hở.
- Manual verify còn phải làm và vì sao.
- Gaps còn lại nếu môi trường chưa đủ để test.
- Confidence của coverage.
