# Feature Source Workflows

## Mục tiêu
Chuẩn hóa trình tự làm việc của analyst, coder, reviewer và test-writer theo tổ hợp nguồn đầu vào của feature:
- `docs + figma`
- `docs only`
- `figma only`

## Đọc khi nào
- Task có `PRD/US/HLD` và/hoặc Figma.
- Feature mới chưa có source of truth rõ ràng.
- Cần tránh việc mỗi agent tự suy luận scope khác nhau khi thiếu một nguồn.
- Cần tự chia task cho nhiều agent: dùng kèm `.codex/workflows/auto_agent_execution.md`.

## Bước đầu tiên luôn phải làm
1. Phân loại task vào một trong ba scenario:
   - `docs + figma`
   - `docs only`
   - `figma only`
2. Chốt loại brief dùng chung:
   - `feature brief` nếu có docs
   - `ui brief` nếu chỉ có Figma
3. Với task lớn hoặc end-to-end, tạo thêm `Task Board` theo `project_docs_intelligence`.
4. Ghi brief vào `context/history/` để agent sau reuse.
5. Trong mọi handoff, phải nêu rõ:
   - scenario hiện tại
   - nguồn đã có
   - nguồn còn thiếu
   - assumptions đang dùng

## Scenario 1: Docs + Figma

### Mục tiêu
- Dùng docs để chốt business, API, validation, scope.
- Dùng Figma để chốt layout, component hierarchy, visual state.

### Trình tự làm việc
1. `Analyst`
   - Đọc `PRD -> US -> HLD -> Figma -> code`.
   - Tạo `feature brief`.
   - Chỉ rõ conflict `docs vs figma` nếu có.
2. `Coder`
   - Đọc `feature brief` trước.
   - Implement business flow theo docs.
   - Implement UI/state hiển thị theo Figma.
   - Không tự đổi scope business chỉ vì mockup không thể hiện hết.
3. `Reviewer`
   - Review cả `docs-to-code parity` và `figma-to-code parity`.
   - Ưu tiên bug về behavior trước sai khác visual nhỏ.
4. `Test Writer`
   - Derive test từ AC/business rules.
   - Dùng Figma để bổ sung manual verify cho loading/empty/error/disabled state.

### Output bắt buộc
- `Scenario: docs + figma`
- `feature brief`
- `docs vs figma gaps`
- `implementation scope`

## Scenario 2: Docs Only

### Mục tiêu
- Ưu tiên business correctness dù chưa có design chi tiết.
- UI phải bám visual language hiện có của repo, không tự phát minh design system mới.

### Trình tự làm việc
1. `Analyst`
   - Đọc `PRD -> US -> HLD -> code`.
   - Tạo `feature brief`.
   - Chỉ rõ các chỗ thiếu design/state hiển thị.
2. `Coder`
   - Đọc `feature brief` trước.
   - Implement behavior, validation, API/event theo docs.
   - Reuse widget/pattern hiện có của repo cho UI.
   - Nêu rõ `UI assumptions` khi docs chưa chốt layout/state.
3. `Reviewer`
   - Review theo docs và consistency với UI pattern sẵn có.
   - Không đánh giá visual parity với một Figma không tồn tại.
4. `Test Writer`
   - Tập trung vào business rule, validation, branching, side effect.
   - Tách phần nào phải manual verify thêm khi có design sau này.

### Output bắt buộc
- `Scenario: docs only`
- `feature brief`
- `UI assumptions`
- `open design questions`

## Scenario 3: Figma Only

### Mục tiêu
- Xem Figma là nguồn cho UI brief, không phải nguồn đầy đủ cho business logic.
- Tránh việc agent tự bịa API, validation business, permission hay side effect từ mockup.

### Trình tự làm việc
1. `Analyst`
   - Đọc `Figma -> code`.
   - Tạo `ui brief` thay vì `feature brief`.
   - Chỉ rõ phần thiếu:
     - business rules
     - API/data contract
     - event/side effects
     - validation không thể suy ra chắc chắn
2. `Coder`
   - Đọc `ui brief` trước.
   - Implement UI shell, component structure, visual state nào Figma thể hiện rõ.
   - Chỉ nối data/flow nếu đã có pattern sẵn rất rõ trong code hoặc user yêu cầu.
   - Nếu thiếu docs, phải nêu assumptions thay vì tự âm thầm quyết định business behavior.
3. `Reviewer`
   - Review visual/code parity và mức độ kiểm soát assumptions.
   - Bắt lỗi nếu code đã tự bịa rule business không có nguồn.
4. `Test Writer`
   - Tập trung widget state, input behavior, manual verify path.
   - Không tạo business test case chỉ dựa trên Figma.

### Output bắt buộc
- `Scenario: figma only`
- `ui brief`
- `missing business inputs`
- `implementation limits`

## Rule ưu tiên theo nguồn
- Có docs: docs sở hữu business scope, validation rule, API/event.
- Có Figma: Figma sở hữu layout, hierarchy, visual state.
- Không có Figma: repo hiện tại sở hữu UI pattern mặc định.
- Không có docs: mọi business assumption phải được nêu rõ.

## Guardrails
- Không dùng Figma-only để chốt API contract hoặc permission rule.
- Không dùng docs-only để tự phát minh visual language mới nếu repo đã có pattern gần đó.
- Reviewer không được fail visual parity khi scenario là `docs only`.
- Test-writer không được viết business test case từ `figma only`.
