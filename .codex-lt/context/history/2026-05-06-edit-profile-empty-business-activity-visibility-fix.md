# Edit Profile Empty Business Activity Visibility Fix

- Time: 2026-05-06 09:56:00 +0700
- Task: keep activity fields visible in `edit_profile` even when they have no businesses.
- Root cause:
  - `deleteBusiness(...)` in `edit_profile_cubit.dart` was clearing `activityTabs` when the last business was removed
  - that forced the UI into the `noActivityField` branch instead of the correct `noEnterprise` branch
- Change:
  - updated `lib/presentation/ui/profile/edit_profile/edit_profile_cubit.dart`
  - removed the logic that set `activityTabs = []` when `businesses.isEmpty`
  - kept selected filter resolution against the existing `activityTabs`
- Result:
  - after deleting all businesses, the activity tabs still stay visible
  - the screen now shows the `chưa có doanh nghiệp` empty state instead of `thêm lĩnh vực hoạt động`
- Verification:
  - `dart format lib/presentation/ui/profile/edit_profile/edit_profile_cubit.dart`
  - `fvm flutter analyze lib/presentation/ui/profile/edit_profile/edit_profile_cubit.dart lib/presentation/ui/profile/edit_profile/edit_profile_page.dart lib/presentation/ui/profile/edit_profile/widgets/edit_profile_business_tab_widget.dart lib/presentation/ui/profile/edit_profile/edit_profile_state.dart`
  - result: `No issues found!`
- Confidence: high
