# Edit Profile GetTagEnrichment Alignment

- Time: 2026-05-05 10:08:00 +0700
- Problem: `edit_profile` tab lĩnh vực hoạt động không hiển thị một số item dù `getTagEnrichment` có data, trong khi `my_profile` hiển thị được cùng loại item.
- Root cause: `edit_profile` đang fetch/map business cho tab bằng `businessActivityOptions` (taxonomy master), còn `my_profile` dùng `activityTabs` lấy từ `getProfileTags`. Điều này làm `taxonomyCode` gắn vào enrichment có thể lệch với code của tab đang chọn, rồi item bị loại ở lớp filter tab.
- Decision: đổi `edit_profile` sang dùng chính `activityTabs` làm `activityOptions` khi fetch list business cho phần hiển thị tab, giống `my_profile`.
- Scope:
  - `lib/presentation/ui/profile/edit_profile/edit_profile_cubit.dart`
- Verify:
  - `dart format lib/presentation/ui/profile/edit_profile/edit_profile_cubit.dart`
  - `fvm flutter analyze lib/presentation/ui/profile/edit_profile/edit_profile_cubit.dart lib/presentation/ui/profile/edit_profile/edit_profile_page.dart lib/presentation/ui/profile/edit_profile/edit_profile_state.dart lib/presentation/ui/profile/my_profile/my_profile_cubit.dart lib/presentation/ui/profile/my_profile/my_profile_state.dart`
- Confidence: high
