# Figma Analysis

## Mục tiêu
Đọc, phân tích và ánh xạ Figma vào conventions của Flutter project hiện tại trước khi implement hoặc review UI.

## Đọc khi nào
- User cung cấp Figma URL, file key, node ID, screenshot hoặc yêu cầu “theo Figma”.
- Task là design review, design-to-code, so sánh UI hiện tại với Figma, hoặc bóc tách component từ design.
- Code hiện có đang dùng asset URL từ Figma MCP.
- Cần phối hợp với scenario `docs + figma`, `docs only`, hoặc `figma only`.

## Workflow bắt buộc khi có Figma MCP
1. Lấy đúng node bằng `get_design_context`.
2. Nếu node lớn hoặc response bị cắt, dùng `get_metadata` rồi fetch lại node con cần thiết.
3. Lấy `get_screenshot` cho đúng variant/state đang phân tích.
4. Nếu cần token/màu/font/spacing, lấy thêm `get_variable_defs`.
5. Chỉ sau khi có context + screenshot mới kết luận về structure hoặc bắt đầu implement.

## Kết hợp với docs nghiệp vụ
- Nếu task đi cùng `PRD/US/HLD`, phải đọc `feature_business_analysis.md` trước hoặc song song.
- Dùng business docs để chốt validation, permission, side effect, notification, API/event; dùng Figma để chốt layout, component hierarchy và visual state.
- Nếu Figma khác `PRD/US/HLD`, nêu rõ mismatch theo nhóm `business vs UI`, không tự suy luận behavior chỉ từ mockup.

## Cách phân tích trong Flutter project
1. Xác định design là:
   - screen mới
   - biến thể của screen hiện có
   - component/widget dùng lại
   - static mockup chưa có data flow
2. Map design sang Flutter conventions hiện có:
   - màu: `AppColors`
   - typography: `AppTextStyle`
   - assets: `Assets.*` hoặc asset URL từ Figma MCP nếu đã có
   - hình ảnh/icon: `AppImage`, `flutter_svg`, hoặc URL thực từ Figma
   - button/input/shared widget: ưu tiên reuse `presentation/widgets/**`
3. Kiểm tra design có kéo theo:
   - route mới
   - state holder mới hoặc screen/page/view mới
   - local/remote data flow
   - localization key mới
   - animation/loading/empty/error state
4. Nếu design chỉ là UI tĩnh, nói rõ phần nào còn thiếu API/flow thật.

## Project-specific mapping rules
- Figma MCP thường trả React/Tailwind; coi đó là biểu diễn thiết kế, không copy style literal sang Flutter.
- Ưu tiên token và widget có sẵn của project trước khi tạo widget mới.
- Nếu project chưa có token tương ứng, thêm tối thiểu và nhất quán với design system hiện có.
- Nếu Figma cung cấp asset thật, không tự thay bằng placeholder.
- Nếu chỉ phân tích, không tự ý implement.

## Những gì nên output sau phân tích
- Cấu trúc screen/component.
- Mapping sang widget, style, asset, state flow trong project.
- Phần nào đã có reusable widget, phần nào phải tạo mới.
- Localization/assets/codegen/routing/DI nào bị ảnh hưởng.
- Gaps giữa Figma và `PRD/US/HLD` nếu có.
- Nếu có khác biệt giữa Figma và code hiện tại, nêu rõ theo nhóm: layout, typography, màu, spacing, interaction.

## Pitfalls
- Đừng giả định Figma screen là full flow hoàn chỉnh; nhiều design mới chỉ là static UI.
- Đừng bỏ qua state ẩn như loading, error, selected, disabled, keyboard, empty.
- Đừng thêm icon package mới nếu Figma asset đã có.
- Đừng mang nguyên naming/component structure từ Figma nếu repo đang có pattern khác rõ ràng.
- Nếu chỉ có Figma mà không có docs, hãy tạo `ui brief` và nêu missing business inputs thay vì tự suy ra feature brief đầy đủ.
