# Tech Lead Decision

## Mục tiêu
Giúp agent tech lead đề xuất và chốt quyết định kỹ thuật có căn cứ cho coder: chọn thư viện, hướng build codebase, kiến trúc, và phương án công nghệ để triển khai.

## Đọc khi nào
- Coder/analyst bị kẹt ở nhiều phương án kỹ thuật.
- Cần thêm thư viện mới hoặc thay thư viện hiện có.
- Task chạm kiến trúc, boundary giữa module, hoặc cần refactor lớn hơn scope fix thường.
- Cần chọn strategy build/rollout/migration trước khi coder implement.

Nếu task cần capability chưa có dependency/pattern trong project, đọc thêm `technology_library_selection.md` trước khi chốt library.

## Input tối thiểu
- Mục tiêu business hoặc acceptance criteria.
- Bối cảnh codebase hiện tại (stack, pattern, constraints).
- Các lựa chọn kỹ thuật khả thi (ít nhất 2 phương án nếu có thể).
- Ràng buộc: deadline, rủi ro, backward compatibility, performance, size, maintainability.

## Khung quyết định
1. Xác định vấn đề kỹ thuật cần chốt.
2. Chốt ràng buộc cứng và tiêu chí đánh giá.
3. Liệt kê phương án:
   - `Option A`: tận dụng pattern/lib sẵn có trong repo.
   - `Option B`: thêm hoặc đổi thư viện.
   - `Option C`: custom implementation.
4. Đánh giá từng phương án theo tiêu chí:
   - fit với clean architecture và layer boundary
   - độ phức tạp triển khai và chi phí maintain
   - testability/observability
   - performance và footprint
   - rủi ro migration/regression
   - rủi ro vendor lock-in
5. Chọn phương án cuối cùng và nêu lý do loại các option còn lại.

## Checklist chọn thư viện
- Đã inspect `pubspec.yaml`, `pubspec.lock`, imports và wrapper hiện có chưa.
- Có phù hợp phiên bản Flutter/Dart hiện tại không.
- Có xung đột dependency hoặc tăng risk cho codegen/build không.
- License có phù hợp chính sách sản phẩm không.
- Maintenance health:
  - tần suất release
  - issue backlog
  - signal community
- API có ổn định và dễ bọc qua adapter để giảm lock-in không.
- Có lộ trình fallback nếu cần rollback không.

## Guardrail kiến trúc và build
- Ưu tiên reuse pattern hiện có trước khi thêm framework mới.
- Không phá dependency direction của architecture hiện tại.
- Không đưa thư viện UI-level vào domain layer.
- Không đổi build/flavor/config nền tảng nếu chưa có reason rõ trong quyết định.
- Nếu cần đổi build pipeline hoặc codegen flow, phải nêu tác động và verify path.

## Handoff cho coder (bắt buộc)
- `Decision`: chọn gì và phạm vi áp dụng.
- `Rationale`: vì sao chọn.
- `Implementation plan`: lát cắt implement theo file/layer.
- `Non-goals`: phần không làm trong scope hiện tại.
- `Verify path`: command/check/manual path cần chạy.
- `Rollback plan`: cách quay lại nếu fail.

## Output template
```md
## Tech Decision Note
### Problem
...
### Constraints
...
### Options
| Option | Pros | Cons | Risk |
|---|---|---|---|
### Decision
...
### Impact
- files/layers:
- architecture:
- build/codegen:
### Coder Handoff
- implementation plan:
- verify path:
- rollback:
### Open questions
...
```

## Không được làm
- Không quyết định theo cảm tính hoặc theo thư viện “đang hot”.
- Không đề xuất thêm thư viện khi repo đã có capability tương đương.
- Không chốt quyết định nếu chưa chỉ rõ trade-off.
- Không đẩy rủi ro sang coder mà không nêu guardrail rõ ràng.
