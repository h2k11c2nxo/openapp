# Flutter Architecture Adaptation

## Mục tiêu
Giúp agent dùng được cho mọi dự án Flutter bằng cách nhận diện kiến trúc hiện tại trước, rồi adapt theo convention của dự án thay vì áp một pattern cố định.

## Đọc khi nào
- Mặc định cho mọi task Flutter khi chưa chắc dự án dùng kiến trúc gì.
- Khi chuyển agent/skill sang một Flutter project khác.
- Khi task chạm architecture, state management, routing, DI, data layer, generated files hoặc testing.
- Khi skill khác nhắc tới pattern cụ thể như Clean Architecture, Cubit, Riverpod, Provider, GetX, MVVM hoặc feature-first.

## Rule cốt lõi
- Project convention thắng skill default.
- Không áp Clean Architecture, BasePage, BaseCubit, Repository, UseCase nếu project hiện tại không dùng hoặc user không yêu cầu.
- Không refactor kiến trúc chỉ để làm task nhỏ.
- Nếu project có nhiều pattern song song, follow pattern gần feature đang sửa nhất.
- Nếu phải thêm pattern mới, cần Tech Lead decision và nêu trade-off.

## Cách nhận diện kiến trúc
1. Đọc `pubspec.yaml` để xác định state/router/DI/test/codegen stack.
2. Xem `lib/` tree:
   - `features/**`: thường feature-first hoặc vertical slice.
   - `presentation/domain/data`: thường clean/layered architecture.
   - `screens/viewmodels/services`: thường MVVM/service-layer.
   - `controllers/bindings`: có thể là GetX hoặc MVC-like.
   - `packages/apps`: có thể là monorepo hoặc package-first.
3. Trace bootstrap:
   - `main.dart`
   - app root
   - router/navigation
   - provider/DI setup
   - localization/theme/config/flavor.
4. Trace feature gần nhất:
   - view/screen/page
   - state holder: Bloc/Cubit/Notifier/ViewModel/Controller/ChangeNotifier/StatefulWidget.
   - side effects: service/usecase/repository/api/local storage.
   - generated surfaces: freezed/json_serializable/riverpod/auto_route/assets/localization.
5. Kiểm tra tests hiện có để follow harness thay vì dựng framework riêng.

## Mapping trung lập theo vai trò
- UI: `Page`, `Screen`, `View`, `Widget`.
- State holder: `Cubit`, `Bloc`, `Notifier`, `ViewModel`, `Controller`, `ChangeNotifier`, `StatefulWidget`.
- Business orchestration: `UseCase`, `Service`, `Interactor`, `Controller method`, `Repository method`.
- Data access: `Repository`, `ApiClient`, `Datasource`, `Gateway`, `Service`.
- Model: `Entity`, `DTO`, `Model`, `State`, `ViewData`.

## Adapt theo architecture phổ biến
- Clean/layered: giữ dependency direction, map qua entity/model/usecase/repository.
- Feature-first: đặt code trong feature slice, không kéo logic sang global nếu không cần.
- MVVM: giữ UI mỏng, logic ở ViewModel, service/repository làm side effect.
- Bloc/Cubit: state immutable, effect async qua bloc/cubit, UI rebuild có selector/builder phù hợp.
- Riverpod: dùng provider/notifier hiện có, không thêm service locator nếu project không dùng.
- Provider/ChangeNotifier: update notifier/service theo pattern hiện có, tránh state duplication trong widget.
- GetX: follow binding/controller/route pattern hiện có, tránh trộn Bloc/Riverpod mới.
- StatefulWidget nhỏ: giữ fix cục bộ nếu feature chưa có state layer riêng và scope nhỏ.
- Modular/monorepo/package-first: tôn trọng package boundary, public API, dependency graph và build scripts.

## Khi implement
1. Nêu kiến trúc đã detect và evidence ngắn.
2. Chọn lát cắt nhỏ nhất nằm trong pattern hiện có.
3. Chỉ tạo layer/file mới nếu pattern hiện tại cần.
4. Nếu thay đổi chạm generated files, sửa source annotation/config và chạy generator tương ứng.
5. Nếu có user-facing text, follow localization system của project, dù đó không phải `easy_localization`.
6. Nếu có assets/flavor/env, follow config hiện tại, không hardcode path/endpoint.

## Khi review/test
- Review theo invariant của architecture đã detect, không theo checklist của architecture khác.
- Test theo harness hiện có: unit, widget, bloc, riverpod provider test, integration hoặc manual verify.
- Nếu project chưa có test infra, đề xuất verify path thực dụng trước khi thêm dependency mới.

## Output nên có
- `Detected architecture`
- `Evidence`
- `Chosen pattern`
- `Files/layers to touch`
- `Generated/codegen impact`
- `Verify path`
- `Architecture risk`
