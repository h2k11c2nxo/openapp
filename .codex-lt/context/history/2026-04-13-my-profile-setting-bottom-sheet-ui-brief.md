# My Profile Setting Bottom Sheet UI Brief

## Context
- Task thêm bottom sheet cho `my_profile_page` theo Figma node `4193:29755`.
- Input là Figma-only, không có business spec riêng cho action sheet này.

## UI Scope
- Bottom sheet full width, bo góc trên `16`.
- Overlay nền đen khoảng `70%`.
- Indicator bar rộng `48`, cao `5`.
- Title: `Cài đặt trang cá nhân`.
- Danh sách 3 action text-only:
  - chỉnh sửa hồ sơ
  - chia sẻ hồ sơ
  - chỉnh sửa lĩnh vực hoạt động

## Code Mapping
- Nút `more` ở `my_profile_page` mở `showModalBottomSheet`.
- `Chỉnh sửa hồ sơ` -> `EditProfileRoute`.
- `Chỉnh sửa lĩnh vực hoạt động` -> `EditProfileBusinessEditorRoute`.
- Repo chưa có share package hệ thống, nên `Chia sẻ hồ sơ` hiện copy thông tin hồ sơ vào clipboard và hiển thị toast success.
