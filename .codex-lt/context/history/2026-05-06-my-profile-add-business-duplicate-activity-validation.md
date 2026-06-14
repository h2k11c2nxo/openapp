# 2026-05-06 My Profile Add Business Duplicate Activity Validation

- Time: 2026-05-06 13:31:00 +0700
- Trigger: User requested validation in `my_profile` so adding a business is blocked when the chosen activity already has a business.
- Change type: patch
- Files touched:
  - `.codex-lt/context/shared/agent_activity_status.md`
  - `lib/presentation/ui/profile/my_profile/my_profile_cubit.dart`
  - `lib/presentation/ui/profile/my_profile/my_profile_page.dart`
- Summary:
  - Added `MyProfileCubit.getOccupiedBusinessActivityCodes()` to fetch all activity codes that already have enrichments via paged `getEnrichments`.
  - Passed those codes into `EditProfileBusinessEditorRoute.occupiedActivityCodes` from `my_profile`.
- Reason:
  - The editor already had duplicate-activity validation logic, but `my_profile` did not provide the occupied activity list, so the rule was not enforced in that flow.
- Expected effect:
  - In `my_profile`, when user opens add-business and chooses an activity that already has a business, the editor will show the existing duplicate activity error and keep the user on the general information step.
- Verify:
  - `dart format lib/presentation/ui/profile/my_profile/my_profile_cubit.dart lib/presentation/ui/profile/my_profile/my_profile_page.dart`
  - `fvm flutter analyze lib/presentation/ui/profile/my_profile/my_profile_cubit.dart lib/presentation/ui/profile/my_profile/my_profile_page.dart lib/presentation/ui/profile/edit_profile/business/edit_profile_business_editor_page.dart lib/presentation/ui/profile/edit_profile/business/edit_profile_business_editor_cubit.dart`
