# Analyze Code

## Mục tiêu
Phân tích theo flow thật của Flutter project trước khi sửa code hoặc viết guidance. Ưu tiên detect architecture hiện tại và trace runtime thật, không suy đoán từ tên file.

## Đọc đầu tiên
1. `.codex/context/shared/project_analysis.md`
2. `.codex/skills/architecture/flutter_architecture_adaptation.md`
3. `pubspec.yaml`
4. File entrypoint hoặc feature entry của task
5. Router/navigation/provider/DI setup nếu có
6. State holder gần feature: Bloc/Cubit/Notifier/ViewModel/Controller/StatefulWidget

## Cách trace chuẩn
1. Xác định architecture: feature-first, layer-first, clean, MVVM, Bloc/Cubit, Riverpod, Provider, GetX, package-first hoặc mix.
2. Xác định task nằm ở bootstrap, route, app shell, package, feature screen, widget, service hay data flow.
3. Nếu flow là toàn cục, trace `main*.dart` -> app root -> router/provider/DI/theme/localization/config.
4. Nếu flow là feature, trace bằng vai trò trung lập: UI -> state holder -> business orchestration -> data access -> response/state update.
5. Nếu có API, trace tiếp client/document/request/response/model mapping theo stack hiện có.
6. Nếu có sync chéo màn hình, kiểm tra event bus, provider invalidation, stream, cache refresh hoặc route result.
7. Xác định command/codegen/generated source có bị ảnh hưởng không.

## Flutter facts cần nhớ khi phân tích
- Không phải mọi project dùng Clean Architecture hoặc state management library.
- Không phải mọi state có page-level loading; nhiều app dùng FutureBuilder, hooks, provider hoặc controller flags.
- Generated files có thể đến từ `build_runner`, Riverpod, freezed, json_serializable, auto_route, go_router builder, assets hoặc localization.
- Nếu test infra chưa rõ, manual verify path vẫn là một output quan trọng.

## Checklist phân tích
- Feature dùng architecture/state holder nào.
- State transition nào quyết định UI: async value, page status, notifier state, controller flag, local widget state.
- Có route, DI, generated source nào liên quan không.
- Có local datasource/cache nào chen vào flow không.
- Có flavor-specific behavior hoặc debug-only behavior không.
- Có hardcoded text, asset, localization, permission, notification, network dependency nào không.

## Repo tuning: DriverPlus
- Bắt đầu từ `project_analysis.md`, nhưng luôn xác minh lại bằng source thật khi task chạm bootstrap hoặc feature lớn.
- Với flow toàn app, trace theo thứ tự:
  - `lib/main*.dart`
  - `lib/config/flavors/flavors.dart`
  - `lib/start.dart`
  - `lib/presentation/ui/app/app.dart`
  - `lib/presentation/ui/app/app_cubit.dart`
- Với flow feature, trace mặc định theo:
  - `page`
  - `cubit/state`
  - `usecase`
  - `repository interface`
  - `repository impl`
  - `datasource`
  - `GraphQL document/rootField/model mapping` nếu có API
- Đừng bỏ qua cache local:
  - `myProfile` và `fullProfile` có local datasource thật trong `lib/data/datasources/my_profile/`
  - nhiều màn `home/account_setting/my_profile/edit_profile` đọc cache trước khi refresh remote
- Đừng assume page nào cũng đi `initial -> loading -> loaded`:
  - login/form screen thường default `PageStatus.loaded`
  - screen fetch dữ liệu page-level thường đi qua `BaseCubit.launch()`
- Nếu page có route args hoặc cần state seed ban đầu, kiểm tra `buildCubit()` + `configure(...)` trước khi kết luận cách inject.
- Khi gặp UI lớn, xem feature có đang dùng `BlocSelector` + record type để cô lập rebuild không; repo có pattern này ở edit profile business flow.

## Output bổ sung nên có cho repo này
- `Bootstrap path` nếu task chạm startup/auth/env.
- `Generated impact` nếu task chạm route/DI/freezed/json/assets/localization.
- `Cache/event impact` nếu flow có `GlobalEvent`, `myProfile/fullProfile`, hoặc local preference.
- `Flavor-sensitive behavior` nếu task chỉ tái hiện ở `dev/sit/uat/prod/preprod`.

## Deep mode
- Dùng deep mode khi:
  - task chạm nhiều module/layer
  - cần hiểu sâu toàn dự án
  - root cause chưa rõ sau trace chuẩn
  - feature có regression surface lớn
- Artifact deep mode bắt buộc:
  1. `Architecture Map`
  2. `Domain & Boundary Map`
  3. `Runtime Flow Map`
  4. `Invariant Catalog`
  5. `Change Impact Matrix`
  6. `Verification Matrix`
- Deep mode không phải là “đọc thêm nhiều file”; nó chỉ hoàn tất khi đã tạo được invariant + impact map.
- Nếu deep mode tạo ra tri thức tái sử dụng, phải ghi vào `context/history/`.

## Kết quả mong muốn
- Tóm tắt hành vi hiện tại.
- Danh sách file thực sự tham gia vào flow.
- Root cause hoặc giả thuyết mạnh nhất.
- Phạm vi sửa nhỏ nhất có thể.
- Risk/regression và verify path nên chạy.
- Nếu dùng deep mode:
  - `Architecture Map`
  - `Invariant Catalog`
  - `Change Impact Matrix`
  - `Verification Matrix`

## Guardrails
- Không kết luận chỉ từ tên file hoặc tên class.
- Không ép feature theo một pattern state duy nhất nếu project hoặc feature gần đó dùng pattern khác.
- Không đề xuất đổi kiến trúc nếu bug chỉ nằm ở implementation.
- Nếu generated file bị ảnh hưởng, truy ngược về file nguồn thay vì sửa generated file.
