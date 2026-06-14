# App Validation Patterns

## Mục tiêu
Implement validation logic của Flutter app đúng layer và đúng pattern project hiện tại: field validator, input formatter, CTA state, server field error, và business/API validation.

## Đọc khi nào
- Task chạm form, input, picker, CTA enable/disable, hoặc validation rule.
- Feature có field bắt buộc, format rule, password rule, confirm password, license plate, phone.
- Task có business rule cần validate trước khi chuyển step hoặc submit.
- Task đến từ `PRD/US/HLD/Figma` có validation rule rõ ràng.

## Phân lớp validation universal
1. `Widget field validator`
   - Dạng sync `String?`.
   - Gắn qua `TextFormField.validator`, shared input widget, form library hoặc validation package hiện có.
   - Dùng cho required, format, confirm password, license plate, phone.
2. `Input formatter`
   - Dùng để chặn input không hợp lệ ngay từ bàn phím.
   - Ví dụ phone dùng `FilteringTextInputFormatter.allow(RegExp(Constants.phonePattern))`.
3. `State-derived CTA`
   - Nên derive từ state/form values thay vì lưu cờ duplicate.
   - Dùng raw input hiện có để quyết định enable/disable button.
4. `Business/API validation`
   - Rule async hoặc cần backend không được nhét vào `validator:` của field.
   - Đặt ở state holder, viewmodel, usecase, service hoặc API flow theo architecture hiện có.

## Nguồn pattern sẵn có
Detect project pattern trước:
- Shared validator/helper hiện có.
- Shared input/form widget.
- Form package nếu có.
- State holder đang derive CTA.
- Server field error pattern.

Ví dụ repo này:
- Shared sync validators: `lib/core/utils/validators.dart`
- Field base widget: `lib/presentation/widgets/text_field/app_text_field_custom_widget.dart`
- Dropdown/read-only picker pattern: `lib/presentation/ui/auth/register/confirm_register/widgets/confirm_register_province_picker.dart`
- Server field error pattern: `lib/presentation/ui/auth/login/login_state.dart`, `lib/presentation/ui/auth/login/login_cubit.dart`
- Async business validation pattern: `lib/presentation/ui/booking/create_booking/booking_cubit.dart`

## Cách implement đúng

### 1. Reuse validator có sẵn trước
- Ưu tiên tái dùng `Validator.required`, `Validator.phoneValidate`, `Validator.confirmPassword`, `Validator.licensePlateValidator`.
- Chỉ thêm method mới vào `Validator` khi rule thật sự reusable giữa nhiều feature.
- Nếu rule chỉ sống trong một feature, để validator mỏng ở widget hoặc derived state thay vì bơm hết vào helper chung.

### 2. Đặt rule đúng nơi
- `validator:` cho lỗi hiển thị cạnh field.
- `inputFormatters:` cho việc giới hạn ký tự đầu vào.
- Getter trong state cho enable/disable button.
- Cubit/usecase cho async validation, uniqueness, permission, booking slot, backend pre-check.

### 3. Picker/read-only field
- Với field chọn qua bottom sheet/dialog:
  - có thể bọc field bằng `Form` + `GlobalKey<FormState>`
  - sau khi user chọn xong, gọi `_key.currentState?.validate()`
- Pattern này đã có ở province picker và vehicle brand/model picker.

### 4. Server field error
- Nếu backend trả lỗi gắn với field cụ thể, có thể giữ cờ UI riêng trong state như:
  - `isPhoneServerError`
  - `isPasswordServerError`
- Reset cờ này ngay khi user đổi input liên quan.
- Không lạm dụng `errorEntity` cho inline field validation; `BasePage` đã dùng nó cho page-level error/message.
Nếu project khác không có `errorEntity/BasePage`, dùng error channel/page message pattern tương ứng.

### 5. CTA enable state
- Đừng lưu thêm `isValidX` lung tung nếu có thể derive từ state hiện tại.
- Theo pattern repo, button state thường là getter:
  - `LoginState.isActive`
  - `ConfirmRegisterState.activeButton`
  - `ForgotConfirmPhoneState.activeButton`
- Getter nên phản ánh đúng business rule tối thiểu để submit hợp lệ.
Ở Riverpod/Provider/GetX/MVVM, đặt derived CTA trong provider/notifier/controller/viewmodel nếu đó là pattern hiện có.

### 6. Localization cho validation message
- Repo hiện có debt hardcoded Vietnamese trong `Validator`.
- Với feature mới:
  - ưu tiên truyền localized message từ widget khi dùng `Validator.required(...)`
  - tránh thêm hardcoded text mới trong screen/widget
- Nếu thêm shared validator mới có message user-facing, cân nhắc cách localization trước khi đưa vào helper chung.
- Với repo này, xem `tool/check_vietnamese.dart` như hàng rào chống nợ mới, không phải bằng chứng rằng codebase đã sạch debt.

### 7. Async/business validation
- Nếu rule cần server hoặc context ngoài field:
  - không dùng `TextFormField.validator`
  - tạo flow ở cubit/usecase/repository/datasource
- Ví dụ đúng:
  - `validateBookingTime()` trước khi sang bước confirm
- Nếu docs yêu cầu validation từ `PRD/US/HLD`, map rule đó vào:
  - sync field validation
  - derived CTA
  - async pre-submit validation
  theo đúng loại rule.

### 8. Sanitization và giới hạn input
- Ưu tiên chặn từ `inputFormatters` và `maxLength` nếu có format rõ.
- Nếu cần trim hoặc cap length theo business/UI, follow pattern feature gần nhất.
- Ví dụ repo đã có cap intro length trong cubit `updateShortIntroduction`.

## Repo tuning: DriverPlus
- `Validator.phoneValidate()` và `Validator.confirmPassword()` hiện trả message hardcoded tiếng Việt; đừng nhân bản pattern này cho rule mới nếu có thể dùng localization.
- `LoginState.isActive` là ví dụ state-derived CTA chuẩn.
- Server field error pattern hiện rõ ở login:
  - state giữ `isPhoneServerError`, `isPasswordServerError`
  - cubit reset cờ khi user sửa input liên quan
- Async validation điển hình:
  - `BookingCubit.validateBookingTime()` là business validation trước khi chuyển step, không phải field validator
- Với picker/location/taxonomy flow:
  - chọn xong cần trigger validate hoặc update derived state
  - nếu field là read-only/picker, follow rule `enabled: false` để tránh focus issues
- Với edit mode có dữ liệu seed từ profile/business entity, validator/CTA phải bám state hiện tại, không dùng `initialValue` của widget làm source of truth.

## Những gì nên tránh
- Đưa rule async vào `validator:` sync.
- Vừa validate ở widget, vừa lặp lại y nguyên ở cubit mà không có lý do.
- Thêm quá nhiều cờ `isValid...` khi state getter đủ dùng.
- Dùng `errorEntity` cho mọi field error nhỏ.
- Hardcode thêm message validation mới trong feature mới.

## Checklist cho coder
- Rule này là field sync, formatter, CTA derived, hay async business validation?
- Repo đã có `Validator.*` phù hợp chưa?
- Message validation có cần localization không?
- Nếu là picker/read-only field, có cần `Form + GlobalKey` để gọi lại `validate()` sau chọn?
- Nếu backend có field-specific error, đã có cờ state để reset khi user sửa chưa?
- Nếu task đến từ business docs, rule đã map đúng từ docs sang layer validation chưa?

## Verify tối thiểu
- Field error xuất hiện và biến mất đúng lúc.
- Button enable/disable theo state getter đúng.
- Server field error được clear khi user sửa input.
- Async validation chặn submit hoặc chuyển step đúng lúc.
- Manual verify path nêu rõ success, invalid input, và server/business error path.
