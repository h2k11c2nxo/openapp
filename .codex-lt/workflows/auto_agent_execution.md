# Auto Agent Execution

## Mục tiêu
Chuẩn hóa cách hệ agent tự phân chia task và tự thực hiện theo nguồn tài liệu đầu vào, thay vì xử lý rời rạc theo từng prompt con.

## Trigger
- User yêu cầu end-to-end.
- Task có nhiều nguồn (`PRD/US/HLD/Figma/code`).
- Task đủ lớn để cần tách ownership giữa analyst/tech-lead/coder/reviewer/test-writer.

## Bước 1: Intake và đồng bộ nguồn
1. Đọc `project_analysis`.
2. Đọc skill `agent_activity_notification` và ngay khi flow bắt đầu, thông báo `Active Agent Flow: Orchestrator` đồng thời cập nhật `.codex/context/shared/agent_activity_status.md`.
3. Chạy skill `project_docs_intelligence` để tạo:
   - `Source Registry`
   - `Traceability Matrix`
   - `Task Board`
4. Chốt scenario theo `feature_source_workflows`:
   - `docs + figma`
   - `docs only`
   - `figma only`

## Bước 2: Tạo Task Board có dependency
1. Mỗi task phải có:
   - mục tiêu đo được
   - input source rõ
   - owner agent
   - dependency
   - deliverable
   - verify path
   - expected confidence target nếu task có rủi ro cao
2. Ưu tiên tách task theo write scope để giảm conflict merge.
3. Nếu không thể tách độc lập, giữ tuần tự theo critical path.

## Bước 3: Orchestrate theo vai trò
1. `Analyst`
   - khóa scope và conflict/gap
   - tạo/cập nhật brief dùng chung
2. `Tech Lead` (khi task có ambiguity kỹ thuật)
   - chốt library/architecture/build decision bằng `Tech Decision Note`
   - tạo handoff rõ cho coder: implementation + verify + rollback
3. `Coder`
   - implement theo task board
   - update trạng thái task sau mỗi lát cắt
4. `Test Writer / Validator`
   - map test/verify matrix từ AC + state + data flow
   - viết test nếu phù hợp hoặc chạy verify path đã chốt
   - ghi rõ passed/failed/blocked checks và residual verification risk
5. `Reviewer`
   - review theo source parity + regression risk
   - review cả code, test/verify artifacts, validation result và residual risk
6. `Self-Learning`
   - chạy retrospective cuối flow theo `.codex/agents/self-learning.md`
   - cập nhật `lessons_learned`, `agent_defect_memory`, `improvement_backlog`, hoặc patch nhỏ agent system nếu cần
   - nếu action khác `no-op`, ghi log theo `change_logging`
7. Mọi role phải bám `expert_operating_model`: evidence trước kết luận, confidence trước bàn giao.
8. Mỗi lần đổi phase phải gửi commentary ngắn cho user theo `agent_activity_notification` và update status file.

## Bước 4: Handoff contract bắt buộc
Mỗi lần giao việc giữa agent phải nêu:
- `Scenario`
- `Task ID`
- `Sources used`
- `Evidence`
- `Assumptions`
- `Tech Decision Note ref` (nếu có phase Tech Lead)
- `Invariants at risk`
- `Expected output`
- `Verify path`
- `Confidence`

## Bước 5: Chốt vòng thực thi
1. Tổng hợp:
   - done/in-progress/blocked
   - passed/failed/blocked checks
   - residual risks
2. Handoff sang `Self-Learning` với đủ context:
   - task summary
   - user corrections
   - defects/regressions observed
   - verify gaps
   - reusable lessons candidate
3. `Self-Learning` phân loại decision: `no-op`, `backlog`, `lesson`, `defect-memory`, hoặc `patch`.
4. Nếu decision khác `no-op` hoặc case là `agent-caused defect`, cập nhật artifact và ghi log thay đổi theo `change_logging`.

## Guardrails
- Không để coder tự mở rộng business scope ngoài source.
- Không review khi chưa có trace nguồn.
- Không chạy reviewer cuối khi chưa có validation/test result hoặc blocked reason từ `Test Writer / Validator`.
- Không handoff khi thiếu evidence hoặc confidence.
- Không đóng task khi chưa có verify path hoặc chưa khai báo blocked reason.
- Không bỏ qua phase `Self-Learning`; phase này có thể kết thúc `no-op` nhưng phải được cân nhắc.
- Không có thay đổi vào `agents/skills/commands/workflows/context` mà không có log.
