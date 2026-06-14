# Technology Library Selection

## Mục tiêu
Giúp Tech Lead đề xuất công nghệ hoặc library cho Flutter project khi task cần capability chưa có sẵn trong dependency hiện tại.

## Đọc khi nào
- Task yêu cầu chức năng mà codebase chưa có dependency hoặc abstraction tương ứng.
- Coder/Analyst không tìm thấy pattern/library đã import trong `pubspec.yaml`.
- Cần chọn giữa tự implement, dùng package mới, dùng platform API, hoặc gọi service/backend.
- Cần đánh giá rủi ro thêm dependency mới: build, license, maintenance, performance, security, codegen.

## Rule cốt lõi
- Không đề xuất library mới trước khi kiểm tra capability hiện có trong project.
- Không chọn library theo popularity hoặc thói quen cá nhân nếu chưa có tiêu chí đánh giá.
- Không thêm dependency chỉ để giảm vài dòng code nếu blast radius build/maintain lớn hơn lợi ích.
- Nếu thông tin version/maintenance/license có thể thay đổi, phải verify bằng nguồn hiện tại trước khi chốt.
- Với Open Source package, ưu tiên nguồn chính thức: `pub.dev`, repo chính thức, docs chính thức, changelog.

## Quy trình chọn công nghệ
1. Xác định capability thật sự cần:
   - UI component
   - state management
   - routing
   - networking/API
   - local database/cache
   - media/image/file
   - map/location
   - push notification/deeplink
   - analytics/crash
   - payment/auth/security
   - codegen/dev tooling
2. Inspect project hiện tại:
   - `pubspec.yaml`
   - `pubspec.lock` nếu cần version thật đang dùng
   - imports hiện có bằng `rg`
   - wrappers/adapters/service abstractions hiện có
   - platform config nếu library cần Android/iOS setup
3. Xác định option:
   - `Reuse existing`: tận dụng dependency/pattern đã có.
   - `Native/platform API`: dùng API Flutter/platform có sẵn.
   - `Add library`: thêm package mới.
   - `Custom implementation`: tự viết lớp nhỏ đủ dùng.
   - `Backend/service change`: đẩy capability về backend hoặc service ngoài nếu hợp lý.
4. Đánh giá mỗi option theo tiêu chí:
   - fit với architecture hiện tại
   - compatibility Flutter/Dart/platform
   - maintenance health
   - license
   - API stability
   - build/codegen impact
   - app size/performance
   - testability
   - migration/rollback cost
   - security/privacy risk
5. Chốt decision:
   - chọn option
   - nêu lý do chọn
   - nêu option bị loại và lý do
   - nêu exact package/version range nếu thêm library
   - nêu setup/codegen/platform steps
   - nêu rollback plan

## Khi cần browse
- Nếu phải chọn package mới, kiểm tra thông tin mới nhất từ `pub.dev` hoặc docs/repo chính thức.
- Nếu license, maintenance, version compatibility, issue health hoặc API mới có thể thay đổi, không dựa vào trí nhớ.
- Ghi rõ nguồn đã dùng trong decision note nếu có browse.

## Red flags cần tránh
- Package lâu không maintain nhưng chạm core flow.
- Package chưa hỗ trợ Flutter/Dart version hiện tại.
- Package yêu cầu native setup phức tạp nhưng task nhỏ.
- Package kéo transitive dependencies nặng hoặc xung đột codegen.
- Package xử lý dữ liệu nhạy cảm nhưng thiếu uy tín/security posture.
- Package không có migration path hoặc lock-in cao.

## Output bắt buộc
```md
## Technology Selection Note
### Capability Needed
...
### Existing Stack Evidence
- pubspec:
- imports/wrappers:
- gaps:
### Options
| Option | Pros | Cons | Risks |
|---|---|---|---|
### Decision
...
### Library If Added
- package:
- version/range:
- source checked:
- license:
- setup/codegen:
### Coder Handoff
- files/layers:
- implementation steps:
- verify path:
- rollback:
### Confidence
...
```

## Guardrails
- Nếu không browse được nhưng cần thông tin hiện tại, decision phải ghi `blocked/needs verification`.
- Nếu project đã có library tương đương, ưu tiên adapter/reuse trước khi thêm package cạnh tranh.
- Nếu thêm library mới, reviewer phải kiểm `pubspec`, imports, platform setup và verify command.
