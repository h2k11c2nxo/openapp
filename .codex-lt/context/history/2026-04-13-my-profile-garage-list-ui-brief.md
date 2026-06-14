# My Profile Garage List UI Brief

## Context
- Task cập nhật `my_profile_page` để list garage có `pull to refresh`, `load more`, và empty state theo Figma node `4193:29991`.
- Input chỉ có Figma, không có PRD/HLD riêng cho khu vực này.

## UI Scope
- Giữ header hồ sơ hiện tại.
- Khu vực garage dùng title `Quản lý doanh nghiệp` và counter `Số lượng: {n}`.
- Tab selector giữ nguyên pattern hiện có của repo.
- Khi không có garage:
  - hiển thị icon empty enterprise
  - 2 dòng text mô tả
  - CTA thêm doanh nghiệp

## Code Mapping
- `ListViewCommonWidget` chịu trách nhiệm `pull to refresh` và `load more`.
- `MyProfileCubit/State` giữ `page`, `hasNext`, `loadingMore`.
- Empty CTA điều hướng sang `EditProfileBusinessEditorRoute` để tái dùng flow business editor hiện có.

## Assumptions
- API garage hiện chưa có field đủ rõ để filter theo tab `Sửa chữa / Bảo dưỡng / Mua bán xe`, nên tab hiện chỉ đổi selected state.
- Counter hiển thị theo số item đang có trong list garage hiện tại.
