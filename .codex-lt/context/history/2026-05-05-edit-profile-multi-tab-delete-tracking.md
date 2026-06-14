# Edit Profile Multi Tab Delete Tracking

- Time: 2026-05-05 10:31:00 +0700
- Problem: khi user xoá enrichment ở nhiều tab khác nhau trong `edit_profile`, lúc save chỉ có một phần tag bị xoá được gửi lên backend.
- Root cause: flow cũ suy ra `removed tags` gián tiếp từ `initialBusinesses - businesses`. Khi user thao tác qua nhiều tab/filter, cách suy ra này không đủ ổn định để giữ đầy đủ danh sách tag đã bị xoá.
- Decision: thêm `removedBusinessTagIds` vào `EditProfileState` và track trực tiếp mỗi lần `deleteBusiness(...)`. Khi save, build `RemoveProfileTagRequestEntity` từ tập này cộng với diff fallback hiện có.
- Scope:
  - `lib/presentation/ui/profile/edit_profile/edit_profile_state.dart`
  - `lib/presentation/ui/profile/edit_profile/edit_profile_cubit.dart`
  - generated `lib/presentation/ui/profile/edit_profile/edit_profile_cubit.freezed.dart`
- Controls:
  - `deleteBusiness(...)` thêm `tagId` vào `removedBusinessTagIds`
  - `upsertBusiness(...)` gỡ `tagId` khỏi danh sách removed nếu user thêm lại/chỉnh lại item đó
  - `saveChanges()` reset `removedBusinessTagIds` sau khi save thành công
  - `hasBusinessChanges` giờ cũng tính cả `removedBusinessTagIds.isNotEmpty`
- Verify:
  - `dart format lib/presentation/ui/profile/edit_profile/edit_profile_cubit.dart lib/presentation/ui/profile/edit_profile/edit_profile_state.dart`
  - `fvm dart run build_runner build -d --build-filter="lib/presentation/ui/profile/edit_profile/edit_profile_cubit.freezed.dart"`
  - `fvm flutter analyze lib/presentation/ui/profile/edit_profile/edit_profile_cubit.dart lib/presentation/ui/profile/edit_profile/edit_profile_state.dart lib/presentation/ui/profile/edit_profile/edit_profile_page.dart`
- Confidence: high
