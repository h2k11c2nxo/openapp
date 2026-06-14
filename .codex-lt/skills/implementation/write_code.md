# Write Code

## Mục tiêu
Viết code mới hoặc sửa code cũ theo pattern thật của Flutter project, thay đổi tối thiểu nhưng khép kín theo bootstrap, route, state, API và persistence hiện có.

## Quy tắc chính
- Detect architecture trước bằng `flutter_architecture_adaptation`.
- Project convention thắng skill default; không áp `presentation -> domain -> data` nếu project không dùng.
- Screen/View mới phải match feature lân cận: Widget, Page, Screen, View, Route, Component hoặc package API.
- State holder mới phải match stack hiện có: Bloc/Cubit, Riverpod Notifier, Provider/ChangeNotifier, GetX Controller, ViewModel, StatefulWidget.
- Async flow phải đi qua abstraction hiện có của project, không tạo service/usecase/repository mới nếu pattern không cần.
- Với list/paging/search, follow loading/error/paging convention gần nhất thay vì đặt tên flag theo một repo cụ thể.
- Tên file `snake_case.dart`, class `PascalCase`, biến/hàm `camelCase`.

## Project-specific checks trước khi code
- Architecture hiện tại là gì và feature gần nhất làm như thế nào.
- Route args, provider override, DI binding, controller binding hoặc constructor injection có cần cập nhật không.
- Cross-screen refresh dùng gì: route result, stream, event bus, provider invalidation, cache listener hay state store.
- Auth/session/API client có cần refresh/reset/invalidate sau thay đổi không.
- Có local persistence/cache/offline store cần cập nhật song song với remote flow không.

## Generated files không được sửa tay
- `**/*.g.dart`
- `**/*.freezed.dart`
- `lib/config/navigation/app_navigation.gr.dart`
- `lib/injection_container.config.dart`
- `lib/generated/assets.gen.dart`

## Khi thay đổi nhớ tự kiểm
- Có cần cập nhật router config, route annotation, generated route hoặc manual route table không.
- Có cần DI/provider/binding/register mới không.
- Có cần thêm/update REST/GraphQL/gRPC document, request/response mapping không.
- Có cần thêm localization key theo hệ localization của project không.
- Có cần asset registration hoặc codegen không.
- Có timer/subscription nào phải cleanup ở cubit không.

## Command thường cần chạy
- `fvm flutter pub get`
- `fvm dart run build_runner build -d`
- `make gen-localization`
- `make gen-asset`
- `make check-vietnamese`

## Manual verify nên nghĩ tới
- App mở đúng flow auth/onboarding chưa.
- Loading, error, retry, empty state đúng chưa.
- Search debounce, pagination, refresh chéo màn hình đúng chưa.
- Route/back flow đúng chưa.
- Feature có khác behavior giữa `dev/sit` và `prod` không.

## Guardrails
- Không bypass kiến trúc để “fix nhanh”.
- Không thêm abstraction mới nếu repo chưa cần.
- Không sửa config flavor/env/Firebase/endpoint nếu không có yêu cầu rõ ràng.
- Không để silent failure; lỗi phải đi qua flow error hiện có.
- Không tiếp tục thêm hardcoded user-facing text mới.
