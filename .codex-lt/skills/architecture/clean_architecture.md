# Clean Architecture

## Mục tiêu
Giữ ranh giới layer rõ ràng khi Flutter project đang dùng Clean Architecture hoặc layered architecture. Không dùng skill này để ép project khác phải chuyển sang Clean Architecture.

## Quan hệ với architecture adaptation
- Đọc `flutter_architecture_adaptation.md` trước nếu chưa chắc project dùng Clean Architecture.
- Nếu project không có `presentation/domain/data`, hãy map theo vai trò tương đương thay vì tạo layer mới.
- Với MVVM, Riverpod, Provider, GetX hoặc feature-first, chỉ áp dụng nguyên tắc boundary phù hợp, không áp tên thư mục.

## Layer ownership
- `presentation/`: page, widget, cubit, state, UI flow.
- `domain/`: entity, repository interface, usecase.
- `data/`: datasource, request/response model, repository implementation, local persistence adapter.

## Rule bắt buộc
- `presentation` không gọi datasource trực tiếp.
- `domain` không phụ thuộc Flutter widget hoặc framework UI.
- `data` không chứa logic render hoặc navigation.
- Repository interface nằm ở `domain`, implementation nằm ở `data`.
- Entity nằm ở `domain`, request/response model nằm ở `data`.
- Mapping raw model <-> entity đi qua `EntityConvertible` hoặc model mapper tương ứng.

## Pattern đang dùng
- Hầu hết page route extend `BasePage`.
- Cubit thường extend `BaseCubit`.
- State giữ `pageStatus`, `processing`, `errorEntity`, và thêm cờ phụ nếu cần.
- DI dùng `get_it` + `injectable`.
- Routing dùng `auto_route`.
- Local datasource cũng là data layer thật; đừng nhét persistence vào cubit nếu repo đã có datasource.

## Pattern tương đương ở project khác
- `presentation`: UI/view/widget/page/screen/component.
- `domain`: business rule/usecase/interactor/application service.
- `data`: API client/datasource/gateway/repository implementation/cache.
- Nếu project chỉ có service layer, giữ UI không gọi raw network/storage khi service đã là boundary hiện có.

## Khi thêm feature mới
1. Xác định entity và usecase cần có ở `domain/`.
2. Tạo repository interface ở `domain/`.
3. Tạo request/response model, datasource, repository impl ở `data/`.
4. Tạo cubit/state/page ở `presentation/`.
5. Nếu page cần seed state từ args, cân nhắc `buildCubit()` override.
6. Cập nhật DI, route, codegen, localization nếu cần.

## Guardrails
- Không đẩy business rule xuống widget.
- Không để UI biết shape raw GraphQL response.
- Không map data model trực tiếp trong page nếu có thể đặt ở repo/model.
- Không tạo helper toàn cục mới nếu logic chỉ phục vụ một feature.
- Không bỏ qua local datasource/cache nếu feature hiện có đang phụ thuộc nó.
