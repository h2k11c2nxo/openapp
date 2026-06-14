# Async UI Safety

## Mục tiêu
Giảm crash và race condition do async UI flow trong DriverPlus: navigation, bottom sheet, picker, permission, upload, dialog, toast, và callback hoàn thành muộn.

## Đọc khi nào
- Task chạm async action có UI side effect.
- Có `await` rồi sau đó show dialog, pop route, emit state, hoặc gọi callback sang page khác.
- User báo crash ngẫu nhiên khi rời màn hình nhanh, đóng sheet, từ chối permission, hoặc upload ảnh.

## Repo facts cần nhớ
- Page shell dùng `BasePage`; message/error thường đi qua `GlobalEvent` và `BasePage`.
- App có nhiều flow image picker, permission, booking step, bottom sheet search/select.
- Nhiều action async kết thúc bằng navigation hoặc refresh event.

## Rule cho DriverPlus
- Sau `await`, kiểm tra lại ngữ cảnh UI còn hợp lệ trước khi show dialog, pop route, hoặc dùng `BuildContext`.
- Không đặt navigation/dialog logic sâu trong datasource/repository.
- Nếu callback async có thể hoàn thành sau khi page dispose, tách effect về Cubit/state hoặc guard ở UI layer.
- Với permission/image picker, luôn xử lý đủ nhánh:
  - granted
  - denied
  - permanently denied
  - user cancel
- Với bottom sheet/search sheet, không assume widget caller vẫn mounted khi sheet trả kết quả.

## Bề mặt rủi ro trong repo
- image upload cho avatar/cover/business image
- vehicle/garage/profile picker flow
- booking validate -> next step -> create booking
- notification/message flow khi page đã rời
- permission camera/gallery/scan

## Checklist review
1. Có `await` nào rồi dùng `context` ngay sau đó không.
2. Có `emit` nào sau async mà state source đã đổi branch hoặc page đã pop không.
3. Có flow nào thiếu nhánh cancel/failure.
4. Có async nào vừa fire event vừa navigation khiến màn khác refresh khi context caller không còn.

## Verify tối thiểu
- Manual verify path phải có:
  - user cancel
  - network fail
  - back/popup sớm
  - permission denied
  - retry hoặc re-open page

## Output mong muốn
- `Async side effects`
- `Unsafe post-await points`
- `Cancellation paths`
- `Safe handling plan`
- `Manual verify path`
