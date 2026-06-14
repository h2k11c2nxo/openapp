# Media Image Memory

## Mục tiêu
Giảm crash do memory pressure và tối ưu performance cho ảnh/media trong DriverPlus: chọn ảnh, nén ảnh, upload, hiển thị network image, avatar, cover và business image.

## Đọc khi nào
- Task chạm image picker, upload media, avatar/cover/business photo, gallery list, preview ảnh.
- User báo app crash khi chọn ảnh lớn hoặc lag khi mở màn có nhiều ảnh.

## Repo facts cần nhớ
- Repo dùng `image_picker`, `wechat_assets_picker`, `flutter_image_compress`, `cached_network_image`.
- Có endpoint upload riêng qua `apiUrl`.
- UI có nhiều ảnh user-generated: profile avatar/cover, business images, garage/vehicle images.
- Edit profile business flow đã có giới hạn size ảnh ở page layer.

## Rule cho DriverPlus
- Không assume ảnh từ picker đủ nhẹ để render hoặc upload trực tiếp.
- Với flow upload, kiểm rõ:
  - max size
  - extension được phép
  - compress trước upload nếu cần
  - fallback khi user chọn file không hợp lệ
- Không render ảnh gốc độ phân giải lớn ở widget nhỏ nếu chỉ cần preview thumbnail.
- Với list/grid nhiều ảnh, ưu tiên lazy rendering và cache strategy hiện có thay vì custom preload bừa.
- Nếu đổi shared image widget, phải review blast radius ở toàn repo.

## Smell thường gặp
- giữ `File` lớn quá lâu trong state/page
- load network image lớn trong list item nhỏ
- crop/compress/upload nối tiếp nhưng không có fail-safe cho cancel/error
- decode lại ảnh nhiều lần khi page rebuild

## Checklist review
1. Ảnh vào app từ nguồn nào.
2. Có validate size/type trước upload không.
3. Có preview local/network nào không cần full-size render không.
4. Có cleanup tạm file/path/state sau khi upload thành công hoặc cancel không.
5. Có manual path cho low-memory device risk không.

## Verify tối thiểu
- Chọn ảnh hợp lệ.
- Chọn ảnh quá nặng hoặc sai type.
- Cancel giữa chừng.
- Rời page rồi vào lại.
- Confirm không crash và preview/upload flow vẫn ổn.

## Output mong muốn
- `Memory hotspots`
- `Image flow`
- `Validation/compression plan`
- `Shared widget impact`
- `Manual verify path`
