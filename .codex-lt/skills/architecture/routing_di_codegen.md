# Routing DI Codegen

## Mục tiêu
Giữ mọi thay đổi về route, DI và generated source đúng với cách Flutter project hiện tại đang build app.

## Đọc khi nào
- Thêm page mới.
- Thêm cubit/usecase/repository/datasource mới.
- Sửa injectable annotation, route annotation, freezed/json_serializable, assets, localization.

## File lõi
Trước tiên detect stack hiện có:
- Router: Navigator 1.0/2.0, go_router, auto_route, Beamer, GetX routing hoặc custom router.
- DI/provider: get_it, injectable, Riverpod, Provider, GetX bindings, manual constructors.
- Codegen: build_runner, freezed, json_serializable, riverpod_generator, auto_route, assets/localization generators.

Với repo này, file lõi là:
- `lib/config/navigation/app_navigation.dart`
- `lib/config/navigation/app_navigation.gr.dart`
- `lib/config/navigation/guards/auth_guard.dart`
- `lib/injection_container.dart`
- `lib/injection_container.config.dart`
- `lib/core/storage/app_preferences.dart`

## Quy tắc route
- Sửa route source/config, không sửa generated route bằng tay.
- Follow guard/auth pattern hiện có.
- Không assume mọi screen là tab route; kiểm tra shell/nested route hiện tại.

## Quy tắc DI
- Dùng DI/provider/binding pattern lân cận, không thêm service locator nếu project đang dùng provider/Riverpod thuần.
- Nếu dùng injectable/get_it, dùng annotation/module/order đúng pattern hiện có.
- Nếu dùng provider/Riverpod/GetX, update provider/binding/family/override tương ứng.
- Route args phải được inject theo pattern project: constructor, extra, provider family, binding hoặc configure method.

## Repo tuning: DriverPlus
- Router source tập trung ở `lib/config/navigation/app_navigation.dart`; không thêm route rải rác ở feature.
- Route list hiện là flat `RootStackRouter`; trước khi thêm nested shell hay guard mới, kiểm xem có thật sự cần thay đổi structure router không.
- `MainRoute` hiện là route có `AuthGuard()`. Nếu task là auth redirect hoặc splash-to-main, trace guard + `AppCubit` + navigation replace flow cùng lúc.
- DI entry rất mỏng:
  - `lib/injection_container.dart`
  - generated ở `lib/injection_container.config.dart`
- `SharedPreferences` được `@preResolve` với `@Order(-4)` ở `AppPreferences`; đây là repo invariant, không đổi bừa thứ tự hoặc kiểu registration.
- Pattern inject page có args trong repo:
  - constructor route args bình thường nếu page chỉ cần data render
  - `buildCubit()` override + `getIt<Cubit>().configure(...)` nếu cubit cần seed state hoặc phải map route arg vào state trước `initData()`
- Với repo này, chạm các bề mặt sau thì gần như chắc chắn phải regen:
  - `@RoutePage`
  - `@injectable` / `@LazySingleton` / `@module`
  - `@freezed`
  - `@JsonSerializable`
  - asset/localization key mới

## Generated files không sửa tay
- `**/*.g.dart`
- `**/*.freezed.dart`
- `lib/config/navigation/app_navigation.gr.dart`
- `lib/injection_container.config.dart`
- `lib/generated/assets.gen.dart`

## Command hay dùng
- `fvm dart run build_runner build -d`
- `make gen-localization`
- `make gen-asset`

## Checklist trước khi kết thúc task
- Route nguồn đã update chưa.
- DI annotation đã đủ chưa.
- Page mới có cần override `buildCubit()` không.
- Generated file có cần regen không.
- Nếu page nhận args và cubit cần state seed, đã chọn đúng giữa constructor param với `configure(...)` chưa.
- Nếu change chạm bootstrap dependency như `AppPreferences`, đã kiểm impact order/preResolve chưa.
