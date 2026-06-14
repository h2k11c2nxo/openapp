# Feature

`edit-profile` -> cập nhật UI luồng `thêm doanh nghiệp` trong màn chỉnh sửa hồ sơ.

## Scenario

- `docs + figma`
- Repo hiện có mock UI cho business enrichment trong `edit_profile/business/**`
- Mục tiêu lần này: làm rõ scope nghiệp vụ và cập nhật UI phần `thêm doanh nghiệp` theo bộ screen Figma mới, với thay đổi tối thiểu nhưng khép kín trong luồng editor

## Sources

- `PRD`: `/Users/accompany/Downloads/PRD-PROFILE-MGMT-001.md`
- `US`: `/Users/accompany/Downloads/US-PROFILE-INFO-001.md`
- `US`: `/Users/accompany/Downloads/US-ACTIVITY-TAG-001.md`
- `HLD`: `/Users/accompany/Downloads/HLD-DP-PROFILE-001.md`
- `Figma`:
  - `3812:54000`
  - `3836:25043`
  - `3812:68871`
  - `3812:69360`
  - `4014:62846`
  - `4014:63042`
  - `4014:64503`
  - `4014:64787`
  - `4014:64953`
  - `3812:69757`
  - `4014:65142`
  - `4014:65319`

## Business Summary

- Feature cho phép người dùng khai báo thêm `doanh nghiệp/lĩnh vực hoạt động` trong hồ sơ cá nhân.
- Business data gắn với `activity tag` và `tag enrichment`.
- Trong phạm vi user prompt lần này, thay đổi tập trung vào UI của luồng `thêm doanh nghiệp`, không mở rộng sang đấu nối API thật.
- Flow Figma nhất quán nhất đang là 3 bước:
  - `Thông tin chung`
  - `Thời gian hoạt động`
  - `Tiện ích`

## In Scope

- Cập nhật UI editor `thêm doanh nghiệp` trong `edit_profile/business/**`
- Đồng bộ lại header/title, order field, trạng thái ảnh doanh nghiệp, khu vực hoạt động, tiện ích khác
- Giữ thay đổi cục bộ trong subflow business editor để không làm hỏng các màn khác
- Tiếp tục dùng data mock/state local sẵn có của repo

## Out Of Scope

- Đấu nối GraphQL hoặc REST thật cho `addActivityTag` / `updateTagEnrichment`
- Refactor lại toàn bộ flow save của màn `edit_profile`
- Tích hợp taxonomy `LOCATION` thật cho khu vực hoạt động
- Tích hợp map picker thật cho chọn vị trí
- Suy diễn thêm business rule ngoài tài liệu

## Traceability

### PRD -> US

- `PRD FR-004 Activity tags`
  - User có thể chọn lĩnh vực hoạt động và lưu vào hồ sơ
- `PRD FR-005 Tag enrichment`
  - Mỗi activity tag có thể khai báo thêm `brand name`, `description`, `operating hours`, `service area`, `amenities`
- `US-ACTIVITY-TAG-001`
  - Xác nhận luồng chọn activity tag và khai báo enrichment cho tag đã chọn

### US -> HLD

- `HLD addActivityTag(taxonomyNodeId: ID!)`
  - Tạo tag hoạt động cho hồ sơ
- `HLD updateTagEnrichment(tagId: ID!, input: UpdateEnrichmentInput!)`
  - Cập nhật enrichment cho tag
- `TagEnrichment`
  - `brandName`
  - `operatingHours`
  - `serviceAreaCodes`
  - `description`
  - `systemAmenityIds`
  - `userAmenityIds`

### HLD -> Figma

- `brandName` -> field `Tên thương hiệu/doanh nghiệp`
- `description` -> field `Mô tả dịch vụ/sản phẩm`
- `operatingHours` -> step `Thời gian hoạt động`
- `serviceAreaCodes` -> section `Khu vực hoạt động`
- `systemAmenityIds` / `userAmenityIds` -> step `Tiện ích`

### Figma -> Code

- `3812:54000`, `3836:25043`
  - General info screen với trạng thái chưa có ảnh / đã có ảnh
  - Map sang:
    - `edit_profile_business_editor_page.dart`
    - `widgets/tabs/edit_profile_business_general_tab_widget.dart`
- `3812:69360`, `4014:62846`, `4014:63042`, `4014:64503`, `4014:64787`, `4014:64953`
  - Operating time, presets/day picker, list khu vực hoạt động, modal thêm/sửa khu vực
  - Map sang:
    - `widgets/tabs/edit_profile_business_operating_time_tab_widget.dart`
    - `edit_profile_business_editor_page.dart`
    - `edit_profile_business_editor_cubit.dart`
- `3812:69757`, `4014:65142`, `4014:65319`
  - Amenities screen, tiện ích khác, modal thêm tiện ích
  - Map sang:
    - `widgets/tabs/edit_profile_business_amenities_tab_widget.dart`
    - `edit_profile_business_editor_page.dart`

## UI / State Impact

- Header của editor theo Figma dùng title `Lĩnh vực hoạt động`, không dùng title add/edit riêng
- General info:
  - `Lĩnh vực` là field bắt buộc
  - Ảnh doanh nghiệp hiển thị theo 2 state: chưa có ảnh / đã có ảnh
- Operating time:
  - Có state chưa có khu vực và đã có danh sách khu vực
  - Khu vực hoạt động hiển thị dạng card, không phải list input trần
- Amenities:
  - `Tiện ích khác` hiển thị như danh sách item + action thêm mới, không phải list text field inline

## API / Data / Event Impact

- Không có API call mới trong phạm vi implement hiện tại
- Tiếp tục dùng data model local:
  - `operatingAreas`
  - `selectedAmenityIds`
  - `otherAmenities`
- Không phát sinh event bus hay side effect mới trong app code hiện tại

## Conflicts

### Docs vs Figma

- `Description`
  - Docs/HLD ám chỉ field mô tả dài hơn
  - Figma screen hiện tại hiển thị counter `0/50`
  - Quyết định implement: giữ `50` theo UI hiện tại để tránh tự bịa rule ngoài Figma screen

- `Service area`
  - HLD mô tả `serviceAreaCodes` theo taxonomy/location
  - Figma hiện tại là luồng UI nhập chi tiết địa chỉ + chọn vị trí bản đồ
  - Repo hiện tại chưa có taxonomy/location hookup cho subflow này
  - Quyết định implement: chỉ cập nhật UI local, chưa đấu nối taxonomy/map thật

### Figma vs Figma

- `3812:68871` cho thấy tabs 4 bước:
  - `Thông tin chung`
  - `Hình ảnh doanh nghiệp`
  - `Thời gian hoạt động`
  - `Tiện ích`
- Nhưng các screen flow đầy đủ user cung cấp (`3812:54000`, `3836:25043`, `3812:69360`, `3812:69757`, ...) lại nhất quán theo 3 bước và đặt upload ảnh trong step `Thông tin chung`
- Quyết định implement: bám bộ screen flow 3 bước vì đây là nguồn thiết kế đầy đủ và nhất quán hơn cho toàn luồng add-business

## Implementation Scope

- `lib/presentation/ui/profile/edit_profile/business/edit_profile_business_editor_page.dart`
- `lib/presentation/ui/profile/edit_profile/business/edit_profile_business_editor_cubit.dart`
- `lib/presentation/ui/profile/edit_profile/business/edit_profile_business_editor_state.dart`
- `lib/presentation/ui/profile/edit_profile/business/widgets/tabs/edit_profile_business_general_tab_widget.dart`
- `lib/presentation/ui/profile/edit_profile/business/widgets/tabs/edit_profile_business_operating_time_tab_widget.dart`
- `lib/presentation/ui/profile/edit_profile/business/widgets/tabs/edit_profile_business_amenities_tab_widget.dart`
- Có thể chạm thêm:
  - `edit_profile_business_constants.dart`
  - `edit_profile_business_model.dart`

## Risks / Open Questions

- Open question: flow cuối cùng nên là 3 tab hay 4 tab; Figma đang conflict nội bộ
- Map picker và location taxonomy chưa có kết nối thật, nên UI có thể phải dừng ở mock/local state
- Parent screen `edit_profile_page.dart` vẫn chưa đấu nối save flow thật cho toàn bộ business enrichment
