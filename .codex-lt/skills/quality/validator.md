# Validator

## Mục tiêu
Chọn đúng mức verify cho một thay đổi trong Flutter project, chạy các check khả thi nhất, và chốt rõ cái gì đã được xác minh, cái gì chưa.

## Đọc khi nào
- Sau khi implement feature hoặc fix bug.
- Trước khi bàn giao code hoặc trước khi review.
- Khi cần trả lời “đã verify những gì”.
- Khi task bám theo `PRD/US/HLD/Figma` và cần đối chiếu implementation với business docs.

## Nguyên tắc
- Verify theo đúng bề mặt thay đổi, không chạy checklist hình thức.
- Ưu tiên check rẻ nhưng tín hiệu cao trước.
- Phân biệt rõ:
  - `passed`
  - `failed`
  - `not run`
  - `cannot verify here`
- Nếu không chạy được check quan trọng, phải nêu residual risk tương ứng.

## Phân loại bề mặt thay đổi
1. Dart logic hoặc wiring chung.
2. Route / DI / annotation / generated source.
3. Localization / assets.
4. API/data access: REST, GraphQL, datasource, repository, service, local persistence.
5. State flow: Bloc/Cubit, Riverpod, Provider, GetX, ViewModel, StatefulWidget, refresh/paging/retry.
6. UI theo `Figma`.
7. Feature bám `PRD/US/HLD/Figma`.

## Validation matrix khuyến nghị

### 1. Dart logic hoặc wiring chung
- Ưu tiên `fvm flutter analyze`.
- Nếu có test phù hợp, chạy test hẹp theo file hoặc feature.

### 2. Route / DI / annotation / generated source
- Nếu chạm `@RoutePage`, `injectable`, `freezed`, `json_serializable`, assets, localization key:
  - chạy codegen tương ứng
  - không xác nhận task hoàn tất nếu generated output chưa được regen khi cần
- Command thường dùng:
  - `fvm dart run build_runner build -d`
  - `make gen-localization`
  - `make gen-asset`

### 3. Localization / assets
- Nếu chạm text người dùng:
  - confirm cả `vi.json` và `en.json` đã update
  - chạy `make gen-localization` nếu có key mới
  - chạy `make check-vietnamese` nếu cần rà text hardcode
- Nếu chạm asset:
  - confirm asset path nằm trong `pubspec.yaml`
  - chạy `make gen-asset` nếu task cần update generated asset accessors

### 4. GraphQL / datasource / repository / API contract
- Confirm:
  - chọn đúng API client/context
  - với GraphQL, `rootField` đúng
  - request/response model khớp document
  - auth-related change có cần reset client không
- Nếu không có backend thật để gọi, phải nêu rõ validation bị giới hạn ở static review.

### 5. Cubit / state flow / refresh / paging / retry
- Kiểm:
  - loading/error/empty state theo convention project
  - state holder transition
  - list loading / load-more state
  - cleanup timer/subscription
  - refresh mechanism: event bus, provider invalidation, stream, route result, cache listener
- Nếu không chạy app được, ít nhất phải có manual verify path cụ thể.

### 6. UI theo `Figma`
- Đối chiếu:
  - layout chính
  - typography / spacing / màu
  - state hiển thị
  - asset/icon thật
- Không coi việc “giống mockup” là đủ nếu flow thật, loading, error, disabled state chưa được kiểm.

### 7. Feature bám `PRD/US/HLD/Figma`
- Đọc feature brief trước.
- Map lại:
  - AC nào đã được cover
  - business rule nào mới chỉ được code nhưng chưa verify
  - dependencies / side effects nào chưa kiểm

## Thứ tự verify gợi ý
1. Static sanity:
   - diff scan
   - generated surface
   - localization/assets
2. `fvm flutter analyze`
3. test hẹp nếu có
4. manual verify path theo feature
5. docs-to-code parity với `PRD/US/HLD/Figma`

## Repo tuning: DriverPlus
- Vì repo hiện chưa có test suite sẵn, `analyze + codegen + manual path` là baseline trung thực nhất cho đa số task.
- Command ưu tiên:
  - `fvm flutter analyze`
  - `fvm dart run build_runner build -d`
  - `make gen-localization`
  - `make gen-asset`
  - `make check-vietnamese`
- Khi task chạm GraphQL:
  - verify reasoning phải cover `client`, `rootField`, `wrapper`, `pageInfo`, `auth reset`
  - nếu không có backend/app run, ghi rõ chỉ mới static validate
- Khi task chạm state flow:
  - manual path phải nêu đủ `initial/loading/loaded/error`
  - nếu có refresh/listener/timer, phải có bước kiểm duplicate refresh hoặc leak behavior
- Khi task chạm shared text field/picker:
  - manual path phải bao gồm editable text, read-only picker, và nhập tiếng Việt nếu thay đổi liên quan IME/focus/controller sync
- Khi task chạm profile/fullProfile:
  - nhớ verify local cache + `GlobalEvent` propagation chứ không chỉ nhìn một page đơn lẻ

## Crash-prevention lens
- Trước khi close task runtime, rà thêm các crash surface sau:
  1. async UI sau `await`
  2. timer/subscription/debounce chưa cleanup
  3. GraphQL `client/rootField/wrapper/pageInfo` sai
  4. auth refresh/reset client không đồng bộ
  5. image picker/upload file lớn
  6. decode local cache `myProfile/fullProfile`
  7. shared text field/picker behavior trên iOS/Vietnamese IME
  8. route/DI/codegen source đổi nhưng chưa regen
- Đây là checklist verify theo bề mặt crash, không phải skill review riêng.
- Nếu một crash surface không áp dụng, ghi rõ vì sao.
- Nếu không chạy được check quan trọng, nêu residual crash risk tương ứng.

## Output bắt buộc
- `Validation Scope`
- `Checks Run`
- `Passed`
- `Failed`
- `Not Run / Blocked`
- `Manual Verify Path`
- `Residual Risks`

## Mẫu output ngắn
- `Validation Scope`: edit profile UI + cubit + localization
- `Checks Run`: `make gen-localization`, `fvm flutter analyze`
- `Passed`: localization keys generate thành công, analyze sạch
- `Not Run / Blocked`: chưa chạy app ở `dev` để kiểm save flow thật
- `Manual Verify Path`: mở Edit Profile, sửa field bắt buộc, save success, kiểm toast/error/loading
- `Residual Risks`: chưa xác nhận API update profile với backend thật

## Guardrails
- Không ghi “đã verify” nếu mới chỉ đọc code.
- Không mặc định chạy full suite nặng nếu task nhỏ và repo chưa có test suite ổn định.
- Không bỏ qua verify docs-to-code parity khi task đến từ business docs.
- Nếu validation chỉ là static reasoning, phải nói thẳng điều đó.
