# 2026-05-06 Edit Business Save Button Disable Rule

- Time: 2026-05-06 13:42:00 +0700
- Trigger: User clarified that in the business editor, the only condition for disabling `Lưu thay đổi` should be when the activity field is not selected.
- Change type: patch
- Files touched:
  - `.codex-lt/context/shared/agent_activity_status.md`
  - `lib/presentation/ui/profile/edit_profile/business/edit_profile_business_editor_page.dart`
- Summary:
  - Changed the last-step button disable rule so it only disables when:
    - the current step is the last step
    - `activityField` is empty
  - Kept the existing validation/save guards inside the callback, so enabling the button does not bypass validation.
- Reason:
  - The previous disabled-state logic depended on broader `canProceedCurrentStep` conditions, which was stricter than the requested UX rule.
- Expected effect:
  - `Lưu thay đổi` and `Thêm doanh nghiệp` stay enabled for cases other than missing activity selection.
- Verify:
  - `dart format lib/presentation/ui/profile/edit_profile/business/edit_profile_business_editor_page.dart`
  - `fvm flutter analyze lib/presentation/ui/profile/edit_profile/business/edit_profile_business_editor_page.dart lib/presentation/ui/profile/edit_profile/business/edit_profile_business_editor_cubit.dart`
