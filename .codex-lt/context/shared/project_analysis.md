# Project Analysis

## Snapshot
- App Flutter theo kiểu clean-ish architecture: `presentation -> domain -> data`.
- Bootstrap qua `lib/main*.dart` -> `F.appFlavor` -> `start()`.
- Khoảng 36 `@RoutePage`, 32 `BasePage`, 33 `BaseCubit`, 122 injectable/singleton registrations.
- GraphQL documents hiện có: 9 file.
- Domain usecase files: 60.
- Test files hiện tại: 0.

## Bootstrap Flow
1. `lib/main*.dart` set `F.appFlavor`.
2. `lib/start.dart` init Firebase, Hive, DI, notification permission, internet checker.
3. `EasyLocalization` wrap app với `vi` và `en`.
4. `AppCubit` được inject ở root.
5. `App` lắng nghe `GlobalEvent`, route theo `authStatus`, render `MaterialApp.router`.

## Flavor Facts
- `F.graphQLSSOUrl` dùng cho auth/profile.
- `F.graphQLUrl` dùng cho business domain GraphQL.
- `F.apiUrl` dùng cho upload/media REST-like endpoint.
- Debug GraphQL floating button chỉ hiện ở `dev` và `sit`.

## Base UI Pattern
- Hầu hết screen route dùng `BasePage<Cubit, State>`.
- `BasePage` tự gọi `cubit.initData()` trong `initState()`.
- `BasePage` tự xử lý:
  - chuyển `pageStatus`
  - overlay loading qua `processing`
  - render error page khi `pageStatus == error`
  - show message từ `errorEntity`
- Không phải state nào cũng default `PageStatus.initial`.
  - Có feature default `initial` để dùng loading/error page.
  - Có feature default `loaded` cho root shell hoặc form screen.
  - Agent phải match theo feature gần nhất, không ép một kiểu duy nhất.

## Cubit / State Facts
- Async flow chuẩn nên đi qua `BaseCubit.launch()`.
- Nhiều feature có thêm cờ riêng như `listProcessing`, `loadingMore`, `enableLoadMore`.
- Một số cubit có `setupListeners()` để nghe `GlobalEvent`.
- Các cubit có debounce/subscription/timer phải tự cleanup ở `close()`.

## Routing / DI / Codegen
- Router nguồn: `lib/config/navigation/app_navigation.dart`.
- Generated route file: `lib/config/navigation/app_navigation.gr.dart`.
- DI entry: `lib/injection_container.dart`.
- SharedPreferences được `@preResolve` và có `@Order(-4)` trong `AppPreferences`; không đổi bừa.
- Một số page override `buildCubit()` để truyền route args hoặc gọi `configure(...)`.

## Data / Domain Facts
- Usecase interfaces ở `lib/core/usecase/base_usecase.dart`.
- Request/response model data layer dùng `EntityConvertible`.
- Repository impl map request entity -> request model -> datasource -> response model -> entity.
- Local datasource được dùng thực tế, không phải mọi thứ đều remote.
- `myProfile` được cache ở local datasource dưới dạng JSON string trong `AppPreferences`.

## GraphQL Facts
- Hai client:
  - `SsoGraphql` cho auth/profile.
  - `ApiGraphql` cho app/business domain.
- `GraphQLServiceBase` bắt buộc `rootField`.
- Unauthorized `IAM_012 + 401` sẽ refresh token và retry ở base service.
- Response success thường parse qua `BaseDataResponse<T>`.
- Paging response dùng `pageInfo` và entity riêng.

## Figma / Design Facts
- Repo đã có dấu vết Figma MCP asset URLs trong một số màn profile/edit profile.
- Một số UI mới đang mang ghi chú kiểu “UI đã được dựng theo Figma, cần đấu nối thêm API/flow thực tế”.
- Điều này có nghĩa agent cần tách rõ:
  - phân tích design
  - implement UI
  - đấu nối data/flow thật
- Với task Figma, cần map về Flutter conventions của repo thay vì copy literal từ output React/Tailwind.

## Feature Docs Facts
- Với feature lớn, nguồn sự thật không chỉ là code mà còn có thể là bộ `PRD`, `US`, `HLD`, `Figma`.
- `PRD` thường quyết định scope và FR ở mức product.
- `US` thường chứa acceptance criteria, exception, notification và business rule cụ thể hơn.
- `HLD` thường là nguồn mạnh nhất cho service boundary, event, data model, API contract.
- Figma quyết định structure UI và visual state, nhưng không đủ một mình để suy ra business logic.
- Khi feature docs hiện diện, agent đầu tiên nên gom chúng thành một feature brief tái sử dụng trong `.codex/context/history/`.
- Khi tài liệu mâu thuẫn nhau, agent phải nêu conflict thay vì âm thầm chọn một phía.
- Nếu chỉ có docs mà không có Figma, agent phải dùng UI pattern sẵn có của repo và nêu `UI assumptions`.
- Nếu chỉ có Figma mà không có docs, agent phải tạo `ui brief` và nêu missing business inputs thay vì tự suy ra feature brief đầy đủ.
- Mọi thay đổi vào `AGENTS.md`, `agents/`, `.codex/`, `.claude/`, hoặc `context/` phải có log rõ trong `context/history/` của hệ tương ứng.
- Khi task có nhiều nguồn hoặc cần end-to-end, nên tạo thêm `Source Registry`, `Traceability Matrix`, `Task Board` trước khi implement để các agent dùng cùng một scope.
- Entry point orchestration cho trường hợp trên là workflow `auto_agent_execution` và command `/orchestrate`.
- Khi task có ambiguity về thư viện/kiến trúc/build strategy, nên chạy `Tech Lead` với skill `tech_lead_decision` trước khi coder implement.
- Với task xuyên module hoặc yêu cầu chuyên sâu, nên tạo `Deep Package` gồm `Architecture Map`, `Invariant Catalog`, `Change Impact Matrix`, `Verification Matrix`.
- Entry point cho deep mode là skill `deep_project_understanding` và workflow `deep_project_bootstrap`.

## Notification / Event Facts
- `GlobalEvent` có 4 stream chính: message, logout, refresh, myProfile.
- `App` nghe `messageStream` và `logoutStream` ở root.
- Notification service abstract hóa FCM; implementation hiện tại là `FirebaseNotificationService`.
- Cross-screen refresh nhiều nơi đi qua `EventRefreshType`.

## Localization Facts
- Languages hiện tại: `vi`, `en`.
- Dùng `easy_localization`, generated keys ở `lib/generated/locale_keys.gen.dart`.
- Repo có script `tool/check_vietnamese.dart` để scan hardcoded Vietnamese trong `lib/`, trừ generated.
- Vẫn tồn tại text hardcode trong codebase; task mới không nên tiếp tục thêm debt này.

## Testing Facts
- Repo chưa có test file.
- `pubspec.yaml` có `flutter_test` nhưng chưa có `mocktail` hoặc `mockito`.
- Nếu viết test, ưu tiên:
  - usecase thuần
  - mapper/model conversion
  - cubit state transition
  - widget state quan trọng

## Validation Facts
- Vì repo chưa có test suite sẵn, verify thường là tổ hợp của:
  - `fvm flutter analyze`
  - codegen khi chạm route/DI/freezed/json/assets/localization
  - `make check-vietnamese` khi chạm text
  - manual verify path cho flow UI/API thật
- `Makefile` hiện có `gen-localization`, `gen-asset`, `check-vietnamese`, `debug-dev`, `debug-prod`.
- Không nên báo “đã verify” nếu mới chỉ static review code.

## App Validation Pattern Facts
- Shared sync validator hiện nằm ở `lib/core/utils/validators.dart`.
- `AppTextFieldCustomWidget` dùng `TextFormField` với `autovalidateMode = onUserInteraction` mặc định.
- Button enable state thường là getter trong state như `isActive` hoặc `activeButton`, không phải cờ rời.
- Picker/read-only field thường dùng `Form + GlobalKey<FormState>` rồi gọi `validate()` sau khi user chọn xong.
- Async/business validation có thật trong repo, ví dụ `validateBookingTime()` ở booking flow; không nên nhét loại rule này vào field validator sync.
- Có pattern field-specific server error flag như `isPhoneServerError`/`isPasswordServerError` trong login flow.

## Pitfalls Worth Remembering
- Sai `rootField` là lỗi phổ biến nhất ở GraphQL flow.
- Quên reset client sau login/logout sẽ làm token state lệch.
- Quên update route/DI/generated source khi thêm feature sẽ tạo lỗi runtime hoặc compile.
- Quên cleanup timer/subscription trong cubit dễ gây duplicate refresh hoặc leak.
- `buildCubit()` override là pattern có thật trong repo, nhất là khi page cần route args.
- GraphQL debug overlay hiện hữu nhưng tab “Response” đang render `variables`, không phải `data`; coi như tooling bug khi debug.
- `MyProfileLocalDatasource.getMyProfileCompleted()` không guard trường hợp source null; flow đọc cache local cần cẩn trọng.

## Commands Worth Knowing
- `make gen-asset`
- `make gen-localization`
- `make check-vietnamese`
- `make debug-dev`
- `make debug-prod`
- `fvm dart run build_runner build -d`
