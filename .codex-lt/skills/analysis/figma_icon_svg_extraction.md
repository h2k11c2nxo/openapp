# Figma Icon SVG Extraction

## Mục tiêu
Lấy **đúng SVG icon** từ Figma MCP cho DriverPlus và đưa vào `assets/icons/` mà không thay thế bằng icon gần giống trong repo. Skill này tồn tại riêng để tránh lỗi “lấy sai icon” khi node Figma là icon đơn, icon composite, hoặc một phần của amenity list.

## Đọc khi nào
- User yêu cầu tải icon từ Figma vào `assets/icons/`.
- Task là “lấy đúng SVG icon”, “download icon từ Figma”, “extract amenity icons”, hoặc “convert icon node thành asset local”.
- Prompt có Figma URL/node-id chỉ vào icon, amenity row, icon container hoặc một section chứa nhiều icon.

## Repo facts cần nhớ
- Repo đã khai báo `assets/icons/` trong `pubspec.yaml`.
- App dùng `flutter_svg`, nên ưu tiên lưu icon dưới `.svg`.
- Naming convention hiện có là `assets/icons/ic_*.svg`.
- Với task Figma cho repo này, cần lấy asset thật từ MCP; không được thay bằng icon fallback nếu user đang yêu cầu exact match.

## Nguyên tắc cứng
- Mục tiêu là **exact SVG from Figma MCP**, không phải “icon tương đương”.
- Nếu chưa lấy được exact icon thì **không** tự copy icon gần giống từ `assets/icons/` hiện có.
- Nếu node đang trả nhiều fragment asset và chưa xác định được node exportable đúng, phải tiếp tục trace xuống node con hoặc báo blocked rõ ràng.
- Chỉ dùng fallback icon khi user chấp nhận rõ việc không cần exact match.

## Workflow chuẩn
1. Xác định node nguồn từ URL.
2. Nếu URL trỏ vào screen/section lớn:
   - gọi `get_metadata` để tìm đúng node của icon hoặc icon container.
3. Với node candidate:
   - gọi `get_design_context`
   - đọc code trả về
4. Nếu `get_design_context` trả:
   - **một asset URL duy nhất** và code chỉ là `<img src={...}>`
     - đây là candidate tốt để tải thẳng thành SVG
   - **nhiều asset fragment**
     - node này chưa phải exportable icon root
     - tiếp tục xuống node con gần nhất có thể đại diện cả icon
5. Dùng `get_screenshot` cho node candidate nếu cần xác nhận nó là đúng icon 16x16 thay vì chỉ là một mảnh vector.
6. Khi đã có asset URL đúng:
   - tải bằng `curl -L`
   - lưu vào `assets/icons/ic_<meaningful_name>.svg`
7. Xác minh sau khi tải:
   - `file assets/icons/<name>.svg` phải nhận là SVG
   - tên file phải bám meaning của icon, không đặt theo id số Figma nếu tránh được

## Cách chọn node đúng

### Case A: icon đơn
- Ví dụ node `4512:31187` trong file DriverPlus hiện trả về một asset URL duy nhất qua `get_design_context`.
- Với case này, có thể tải trực tiếp asset URL đó thành SVG.

### Case B: icon container trả nhiều fragment
- Điều này thường xảy ra khi node là frame/group composite.
- Cách xử lý:
  1. gọi `get_metadata` để xem cây con
  2. tìm node con gần nhất có tên kiểu:
     - `Vector`
     - icon asset frame
     - exportable child 16x16
  3. gọi lại `get_design_context` trên node con đó
  4. lặp lại cho tới khi có một asset URL duy nhất hoặc xác nhận node vẫn chưa đúng

### Case C: amenity list chứa nhiều icon
- Trace theo:
  - section `Amenities Container`
  - `Amenity Row`
  - `Icon Container`
  - node icon cụ thể trong row
- Không tải cả section rồi crop local. Skill này ưu tiên asset gốc từng icon.

## Đặt tên file
- Ưu tiên semantic name:
  - `ic_amenity_wifi_free.svg`
  - `ic_amenity_waiting_room.svg`
  - `ic_amenity_card_payment.svg`
- Tránh dùng tên Figma numeric như `17902763_1.svg` trừ khi chưa hiểu meaning.
- Nếu chưa chắc meaning, map meaning từ text nằm cùng `Icon Container`.

## Guardrails
- Không tự suy diễn icon từ screenshot nếu MCP chưa cho asset URL đúng.
- Không biến PNG/raster thành “SVG” giả.
- Không lưu icon với phần mở rộng `.svg` nếu file thật không phải SVG.
- Không sửa `pubspec.yaml` nếu chỉ thêm file vào `assets/icons/`, vì repo đã khai báo sẵn thư mục này.
- Nếu cần network để tải asset Figma, dùng `curl -L` và xin quyền theo sandbox rule, không lách luật.

## Verify tối thiểu
- Node nguồn và node exportable cuối cùng phải được ghi lại trong note hoặc closeout.
- File local phải:
  - nằm trong `assets/icons/`
  - có tên semantic
  - được `file` nhận là SVG
- Nếu task liên quan nhiều icon, liệt kê icon nào là exact MCP asset, icon nào còn blocked.

## Output ngắn khuyến nghị
- `Figma source node`
- `Resolved export node`
- `Asset URL`
- `Saved path`
- `Verification`
- `Blocked icons` nếu có

## DriverPlus example
- Figma URL:
  - `https://www.figma.com/design/oCZejXZcn9yxDSJcBLGngE/App-Driverplus-V4---Final?node-id=4512-31187&m=dev`
- Với node `4512:31187`, `get_design_context` hiện trả về một asset URL duy nhất (`imgVector`).
- Đây là dạng node phù hợp để tải thẳng thành SVG trong `assets/icons/`.

## Khi không nên dùng skill này
- Task chỉ cần implement UI theo Figma mà không cần lưu local icon asset riêng.
- User chấp nhận reuse icon existing trong repo và không yêu cầu exact match từ Figma.
