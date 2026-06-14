# Feature Business Analysis

## Mục tiêu
Phân tích nghiệp vụ feature dựa trên bộ tài liệu `PRD`, `US`, `HLD`, `Figma`, rồi chuyển chúng thành nguồn sự thật chung để analyst, coder, reviewer và test-writer làm việc cùng nhau.

## Đọc khi nào
- User cung cấp một hoặc nhiều tài liệu feature như PRD, US, HLD, Figma.
- Task là phân tích feature, ước lượng impact, lập kế hoạch implement, review theo acceptance criteria, hoặc viết test theo business behavior.
- Task chạm vào một feature mới hoặc refactor lớn cần bám theo business docs thay vì chỉ đọc code.
- Tài liệu có thể nằm ngoài repo; cần tóm tắt chúng vào context nội bộ để agent khác tái sử dụng.
- Cần phối hợp với scenario `docs + figma`, `docs only`, hoặc `figma only`.

## Vai trò của từng tài liệu
- `PRD`: bối cảnh sản phẩm, goal, scope, FR, actors, metrics, in-scope/out-of-scope.
- `US`: story cụ thể, acceptance criteria, notifications, dependencies, impact analysis, business rules inline.
- `HLD`: service boundary, domain model, API contract, event/data model, downstream impact, implementation constraints.
- `Figma`: structure UI, layout, state hiển thị, component hierarchy, interaction và visual priority.

## Thứ tự đọc khuyến nghị
1. `PRD` để hiểu feature ở mức product.
2. `US` để chốt hành vi chi tiết, AC, edge cases.
3. `HLD` để hiểu service/API/data/event contract.
4. `Figma` để map business flow sang UI thật.
5. Cuối cùng mới đối chiếu code hiện tại của repo.

## Cách hợp nhất tài liệu
1. Trích xuất:
   - feature goal
   - actor
   - in-scope / out-of-scope
   - FR / AC / business rules
   - dependencies
   - service impact
   - UI states
2. Tạo một “nguồn sự thật” hợp nhất cho feature:
   - business intent
   - user flow
   - validation rules
   - API/data requirements
   - UI expectations
3. Đánh dấu mâu thuẫn giữa tài liệu:
   - PRD vs US
   - US vs HLD
   - docs vs Figma
   - docs vs code hiện tại
4. Nếu tài liệu mâu thuẫn, ưu tiên:
   - behavior cụ thể: `US`
   - service/data contract: `HLD`
   - product scope: `PRD`
   - layout/state hiển thị: `Figma`
   Nhưng luôn nêu rõ conflict thay vì tự âm thầm chọn.

## Contract phối hợp giữa các agent
1. Agent đầu tiên chạm vào `PRD/US/HLD/Figma` phải tạo hoặc cập nhật một feature brief dùng chung trong `context/history/`.
2. Feature brief phải giữ tối thiểu:
   - `Feature`
   - `Sources`
   - `Business Summary`
   - `In Scope / Out of Scope`
   - `Traceability`
   - `Implementation Scope`
   - `Risks / Open Questions`
3. Các agent sau phải đọc feature brief trước khi đi vào code, review hoặc test; chỉ quay lại raw docs khi brief thiếu dữ kiện hoặc phát hiện conflict.
4. Khi phát hiện hiểu mới hoặc conflict mới, cập nhật lại feature brief thay vì giữ hiểu ngầm riêng giữa các agent.

## Output chung mà mọi agent nên dùng
- Tóm tắt feature và business value.
- Danh sách actor và user flow chính.
- Bảng traceability:
  - `PRD FR` -> `US AC` -> `HLD API/Data` -> `Figma/UI` -> `Code areas`
- Danh sách business rules có thể kiểm thử.
- Danh sách dependencies/downstream impact.
- Gaps, assumptions, conflict và câu hỏi mở.

## Multi-source orchestration mode
- Dùng mode này khi prompt không chỉ cần hiểu business mà còn cần chia task và handoff package giữa nhiều agent.
- Artifact mở rộng:
  1. `Source Registry`
  2. `Traceability Matrix`
  3. `Task Board`
  4. `Handoff Package`
- `Source Registry` nên có:
  - source
  - type
  - scope
  - authority
  - key decisions
  - conflicts/gaps
- `Task Board` nên có:
  - `task_id`
  - `objective`
  - `inputs`
  - `owner`
  - `depends_on`
  - `deliverable`
  - `verify_path`
- Nếu task có nhiều nguồn và nhiều agent, dùng feature brief làm layer trên cùng, rồi gắn `Source Registry` và `Task Board` bên dưới thay vì tạo hai nguồn sự thật tách rời.

## Cách dùng theo agent

### Analyst
- Tạo feature brief hợp nhất.
- Xác định scope implement trong repo hiện tại.
- Chỉ rõ phần nào docs yêu cầu nhưng code chưa có.

### Coder
- Convert feature brief thành thay đổi theo layer.
- Dùng docs để biết:
  - field nào bắt buộc
  - validation nào phải có
  - state nào phải xử lý
  - API/event nào phải gọi
- Không implement ngoài scope docs nếu chưa có xác nhận.

### Reviewer
- Review theo AC/business rule trước style.
- Check docs-to-code parity:
  - field
  - validation
  - visibility/privacy
  - toast/error/empty/loading state
  - service/event side effects

### Test Writer
- Dùng business rules và acceptance criteria làm nguồn test case.
- Ưu tiên test các rule có:
  - validation
  - branching
  - permission/visibility
  - side effect / event / sync

## Bản đồ câu hỏi nên trả lời khi phân tích một feature
- User nào thực hiện hành động này.
- Mục tiêu business là gì.
- Thành công được định nghĩa như thế nào.
- In-scope, out-of-scope là gì.
- Dữ liệu nào bắt buộc, dữ liệu nào optional.
- Validation rule nào đến từ business chứ không chỉ từ UI.
- API/service/event nào bị ảnh hưởng.
- State UI nào phải có: initial, loading, success, error, empty, disabled, readonly, permission denied.
- Docs có mâu thuẫn nhau không.
- Code hiện tại đã có bao nhiêu phần của feature.

## Định dạng note khuyến nghị
Nếu feature đủ lớn, tạo note trong context/history với các mục:
- `Feature`
- `Sources`
- `Business Summary`
- `In Scope / Out of Scope`
- `Traceability`
- `Implementation Scope`
- `Risks / Open Questions`

Tên file nên theo mẫu:
- `YYYY-MM-DD-<feature>-business-brief.md`

## Mẫu traceability ngắn
- `PRD FR-002` -> `US AC-01..11` -> `HLD BR-006..011 + PUT /v1/profiles/:userId` -> `Figma edit-profile screen` -> `presentation/ui/profile/**`, `domain/usecases/**`, `data/datasources/**`

## Guardrails
- Không dùng mỗi Figma để suy ra business logic.
- Không dùng mỗi HLD để bỏ qua trải nghiệm người dùng trong US/Figma.
- Không dùng mỗi code hiện tại để phản biện docs nếu code đang thiếu feature.
- Nếu docs là mẫu tham khảo, dùng chúng để suy ra framework phân tích, không sao chép domain cụ thể sang feature khác.
- Nếu task chỉ có Figma mà không có docs, chuyển sang `ui brief` theo workflow `.codex/workflows/feature_source_workflows.md` thay vì cố ép tạo `feature brief`.
