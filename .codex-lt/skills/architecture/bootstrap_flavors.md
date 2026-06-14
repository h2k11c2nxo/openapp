# Bootstrap Flavors

## Mục tiêu
Hiểu đúng bootstrap toàn app Flutter, environment/flavor, app shell, auth switch và environment-only tooling trước khi sửa flow toàn cục.

## Đọc khi nào
- Task chạm `main*.dart`, `start.dart`, `App`, `AppCubit`, flavor, Firebase, GraphQL endpoint.
- Bug xảy ra từ lúc app mở, login/logout, splash, onboarding, hoặc khác nhau giữa các môi trường.

## File lõi
Detect theo project trước:
- Entry points: `main.dart`, `main_dev.dart`, `main_prod.dart`, hoặc `--dart-define`.
- Bootstrap/root: app root, provider/DI setup, router, theme, localization, env config.
- Platform services: Firebase, notification, storage, analytics, crash reporting, deep link.

Với repo này, file lõi là:
- `lib/main.dart`
- `lib/main_dev.dart`
- `lib/main_sit.dart`
- `lib/main_uat.dart`
- `lib/main_prod.dart`
- `lib/main_pre_prod.dart`
- `lib/start.dart`
- `lib/config/flavors/flavors.dart`
- `lib/presentation/ui/app/app.dart`
- `lib/presentation/ui/app/app_cubit.dart`

## Facts quan trọng
- `F.appFlavor` được set từ từng entrypoint.
- `start()` init Firebase, Hive, DI, notification permission, internet checker, Bloc observer.
- `EasyLocalization` luôn wrap root app; supported locales hiện là `vi`, `en`.
- `AppCubit.openApp()` quyết định `authenticated`, `unauthenticated`, `onboarding`.
- `App` lắng nghe `GlobalEvent.messageStream` và `logoutStream`.
- GraphQL debug floating button chỉ hiển thị ở `Flavor.dev` và `Flavor.sit`.

## Repo tuning: DriverPlus
- Entry points thực tế:
  - `lib/main.dart` hiện đang set `Flavor.dev`
  - `lib/main_dev.dart`
  - `lib/main_sit.dart`
  - `lib/main_uat.dart`
  - `lib/main_prod.dart`
  - `lib/main_pre_prod.dart`
- Flavor enum là `prod/dev/uat/sit/preprod`; file preprod lại tên `main_pre_prod.dart`, nên khi sửa bootstrap phải kiểm cả tên file và enum mapping.
- `F` giữ nhiều endpoint khác nhau:
  - `graphQLSSOUrl`: auth/profile
  - `graphQLUrl`: business GraphQL
  - `apiUrl`: media upload
  - `imagePrefix`: public media path
- Sau login/logout hoặc refresh token, GraphQL client có reset path riêng. Nếu bug là "đăng nhập xong vẫn dùng token cũ", trace `resetClient()` thay vì chỉ nhìn vào token save.
- `start()` cố định portrait orientation; nếu task chạm shell/platform behavior, coi đây là bootstrap invariant cho đến khi user yêu cầu đổi.
- `EasyLocalization` dùng `defaultLanguage = vi`; task mới không nên mặc định `en` là locale chính.

## Startup hardening mode
- Dùng mode này khi user báo:
  - app mở chậm
  - splash đứng lâu
  - crash lúc khởi động
  - chỉ lỗi ở một flavor
- Checklist startup hardening:
  1. xác định critical startup path
  2. liệt kê init nào đang block first frame
  3. phân biệt init bắt buộc và init có thể defer
  4. kiểm tra dependency order giữa Firebase, Hive, DI, localization, auth bootstrap, notification
  5. kiểm tra debug-only behavior có lọt sai môi trường không
- Output nên thêm:
  - `Critical startup path`
  - `Blocking work`
  - `Risky init order`
  - `Hardening plan`
  - `Manual verify path`

Các facts trên là ví dụ repo này. Ở project khác, tìm equivalent thay vì áp tên file/class cụ thể.

## Guardrails
- Không đổi endpoint, Firebase config, hoặc flavor mapping nếu user không yêu cầu rõ.
- Không thêm logic bootstrap mới vào feature layer.
- Nếu bug là auth routing, trace auth state holder, route guard, local token/session và navigation replace logic hiện có.
- Nếu bug chỉ xảy ra ở `dev/sit`, kiểm tra cả debug tooling như GraphQL overlay thay vì quy lỗi cho feature ngay.
