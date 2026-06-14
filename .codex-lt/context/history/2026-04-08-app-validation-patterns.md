# 2026-04-08 App Validation Patterns

## Bối cảnh
Repo đã có skill `validator` cho bước verify sau thay đổi, nhưng coder vẫn thiếu một skill riêng để đặt validation logic của ứng dụng đúng layer khi code form và input.

## Những gì đã chốt
- Thêm skill `app_validation_patterns`.
- Coder phải dùng skill này khi task chạm form, field, picker, CTA enable state hoặc business validation.
- Tách rõ 4 lớp:
  - field validator sync
  - input formatter
  - state-derived CTA
  - async/business validation

## Lý do
Repo đang có nhiều pattern validation khác nhau:
- `Validator.*` trong `core/utils/validators.dart`
- state getter như `isActive` / `activeButton`
- `Form + GlobalKey` cho picker/read-only field
- pre-submit validation qua usecase/API như `validateBookingTime()`

Nếu coder đặt sai layer, code dễ bị duplicate rule, khó clear server error, hoặc cố nhét rule async vào `TextFormField.validator`.

## Verify
- `.codex/skills/app_validation_patterns.md` đã phản ánh pattern thực tế của login/register/vehicle/booking.
- `.codex/agents/coder.md` và `.codex/commands/implement.md` đã biết nạp skill này.
