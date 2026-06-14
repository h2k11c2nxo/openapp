# Localization

## Mục tiêu
Giữ toàn bộ text người dùng nhìn thấy đi qua localization system hiện có của Flutter project, không tiếp tục thêm hardcoded text mới vào UI.

## Vị trí chính
Detect project localization trước:
- `easy_localization`
- Flutter `intl`/ARB/gen_l10n
- slang
- custom JSON/localization service
- chưa có localization system

Với repo này:
- `assets/localizations/vi.json`
- `assets/localizations/en.json`
- Generated keys: `lib/generated/locale_keys.gen.dart`
- Config locale: `lib/core/localizations/localizations.dart`

## Quy tắc
- Text mới phải thêm đủ các locale project đang support.
- UI nên dùng generated key/helper của localization system hiện có.
- Không hardcode text trong page, widget, dialog, bottom sheet.
- Nếu có placeholder hoặc interpolation, giữ cùng shape ở cả hai ngôn ngữ.
- Nếu project có hardcoded text cũ, task mới không nên copy pattern debt đó.

## Repo tuning: DriverPlus
- Locale source:
  - `assets/localizations/vi.json`
  - `assets/localizations/en.json`
- Generated access pattern:
  - `LocaleKeys.some_key.tr()`
- `defaultLanguage` hiện là `vi`; khi thêm key mới, viết tiếng Việt và tiếng Anh có nghĩa tương đương, không dùng một bên làm placeholder nửa vời.
- `make gen-localization` generate keys từ `vi.json`; vì vậy rename/remove key phải rà các điểm dùng `.tr()` kỹ hơn để tránh key chết.
- `tool/check_vietnamese.dart` quét hardcoded Vietnamese trong `lib/` và bỏ qua generated/comment/RegExp. Dùng nó sau task có text mới hoặc refactor dialog/validator/toast.

## Command liên quan
- `make gen-localization`
- `make check-vietnamese`

## Khi thay đổi text
1. Update đủ source localization tương ứng: JSON, ARB, Dart map hoặc service config.
2. Generate lại keys nếu project dùng codegen.
3. Kiểm tra import/helper tương ứng nếu màn hình dùng key mới.
4. Chạy hardcoded-text check nếu project có.

## Những lỗi hay gặp
- Chỉ thêm key ở một ngôn ngữ.
- Dùng chuỗi hardcode trong dialog/toast/bottom button.
- Quên generate keys sau khi sửa JSON.
- Sửa key name nhưng không update nơi gọi `.tr()`.
- Thêm message validation/toast mới vào helper chung mà quên tính tới localization strategy của repo.
