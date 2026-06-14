# Flutter Runtime Performance

## Mục tiêu
Tối ưu runtime performance của DriverPlus theo đúng pattern thật của repo: giảm rebuild thừa, giảm layout cost, tránh scroll jank, và giữ UI lớn vẫn maintainable.

## Đọc khi nào
- Task chạm page lớn, list dài, nhiều section, nhiều `BlocBuilder`/`BlocSelector`.
- User báo lag khi nhập liệu, cuộn danh sách, chuyển tab, mở bottom sheet, hoặc đổi state.
- Cần review performance trước khi extract widget hoặc thêm visual state mới.

## Repo facts cần nhớ
- State management chính là `flutter_bloc` với `BasePage` + `BaseCubit`.
- Nhiều screen lớn nằm trong `lib/presentation/ui/**`.
- Repo đã có pattern tối ưu rebuild bằng `BlocSelector` và record type ở flow edit profile business.
- Nhiều widget shared ở `lib/presentation/widgets/` có thể ảnh hưởng rộng nếu sửa API hoặc build behavior.
- App dùng khá nhiều asset nặng: SVG, image, Lottie, PDF view, skeleton/loading widget.

## Checklist chẩn đoán
1. Xác định lag đến từ:
   - rebuild thừa
   - layout tree quá sâu
   - scroll composition tốn kém
   - image/svg/lottie decode
   - duplicate async refresh
2. Trace screen theo thứ tự:
   - page
   - `BlocBuilder` / `BlocSelector`
   - section widget
   - shared widget
   - async state source
3. Kiểm tra screen có đang:
   - rebuild cả page khi chỉ một section đổi
   - dùng `SingleChildScrollView + Column` cho content lớn
   - dùng nested scroll/list không cần thiết
   - render asset nặng trong trạng thái thay đổi liên tục

## Rule cho DriverPlus
- Ưu tiên `BlocSelector` khi widget chỉ cần một lát state nhỏ.
- Với page nhiều section, tách section widget theo domain UI thay vì để một `BlocBuilder` bao toàn màn.
- Đừng truyền toàn bộ state xuống widget con nếu chỉ cần vài field.
- Nếu section có data đã derive được, derive ở state/cubit hoặc page selector rồi truyền view data xuống widget con.
- Load-more phải đi bằng cờ riêng như `loadingMore`/`listProcessing`; tránh bật overlay `processing` toàn page cho pagination.
- Không tối ưu bằng cách thêm cache cục bộ thứ hai trong widget nếu Cubit đã là source of truth.

## Smell thường gặp
- `builder` của page đọc quá nhiều state field không liên quan.
- Một thay đổi nhỏ như text field hoặc tab change làm toàn `Scaffold` rebuild.
- List item dùng widget phức tạp nhưng không tách khỏi parent rebuild.
- Bottom sheet/search sheet render lại toàn danh sách mỗi lần gõ nếu debounce/state split không rõ.
- Animation/Lottie/SVG đặt trong vùng rebuild thường xuyên.

## Verify tối thiểu
- Chỉ rõ widget nào đang rebuild nhiều hơn cần thiết.
- Nêu diff scope trước/sau: page-level, section-level, item-level.
- Manual verify path:
  - mở page lớn
  - thao tác state chính
  - scroll danh sách
  - nhập text nếu có form
  - confirm không có lag/jank rõ rệt hơn trước

## Output mong muốn
- `Hot rebuild surfaces`
- `Current rebuild path`
- `Smallest safe optimization`
- `Blast radius`
- `Manual verify path`
