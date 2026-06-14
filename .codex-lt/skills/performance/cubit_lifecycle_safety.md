# Cubit Lifecycle Safety

## Mục tiêu
Ngăn leak, duplicate listener, duplicate API call và crash mềm do lifecycle sai trong Cubit/Bloc của DriverPlus.

## Đọc khi nào
- Task chạm `Cubit`, `State`, `GlobalEvent`, debounce timer, stream subscription, paging listener.
- User báo refresh trùng, API gọi nhiều lần, state cập nhật sau khi page đã rời, hoặc app càng dùng càng lag.

## Repo facts cần nhớ
- `BasePage` luôn gọi `cubit.initData()` trong `initState()`.
- Nhiều Cubit trong repo nghe `GlobalEvent`.
- Repo có pattern `configure(...)` trước `initData()` ở page cần seed state.
- `BaseCubit.launch()` không tự cleanup subscription/timer; Cubit phải tự làm.

## Guardrails
- Mọi `StreamSubscription`, `Timer`, debounce controller phải được hủy trong `close()`.
- Không đăng ký listener mới trong `initData()` nếu `initData()` có thể bị gọi lại từ `retry()` mà không có cleanup rõ ràng.
- Nếu Cubit có `setupListeners()`, phải đảm bảo idempotent hoặc cancel subscription cũ trước khi đăng ký lại.
- Không emit từ callback async sau khi Cubit đã close.
- Không để `GlobalEvent` refresh dẫn tới self-trigger loop giữa các màn.

## Checklist review
1. Cubit có những resource dài sống nào:
   - stream subscription
   - timer/debounce
   - controller
   - long-running future callback
2. Chúng được tạo ở đâu:
   - constructor
   - `initData()`
   - `configure(...)`
   - action method
3. Chúng được cleanup ở đâu.
4. `retry()` hoặc `initData()` lần hai có làm đăng ký trùng không.
5. Event nào có thể gây duplicate refresh liên màn.

## Smell thường gặp trong DriverPlus
- `refreshStream.listen(...)` được tạo nhưng không cancel.
- search debounce timer sống lâu hơn page.
- flow booking/profile/home/account setting cùng nghe event nhưng không phân vùng trigger rõ.
- action async hoàn thành muộn rồi emit đè state mới hơn.

## Verify tối thiểu
- Chỉ rõ resource nào được tạo và cleanup ở đâu.
- Với listener mới, manual verify path phải bao gồm:
  - mở page
  - rời page/quay lại
  - trigger refresh lại
  - confirm không nhân đôi request hoặc toast

## Output mong muốn
- `Lifecycle resources`
- `Leak risk`
- `Duplicate trigger risk`
- `Cleanup plan`
- `Verify path`
