# Profile Garage Optimistic Edit Result Sync

- Time: 2026-05-06 11:45:00 +0700
- Task: sync the edited business result back into `profile_garage` immediately after save so updated values are visible and reused as editor input.
- Root cause:
  - `EditProfileBusinessEditorRoute(saveOnSubmit: true)` returns the edited `TagEnrichmentEntity`
  - `profile_garage_page.dart` ignored that returned business and only tried to refresh from the server
  - if the refresh stayed stale or lagged, the detail screen and the next editor open still used old values such as the previous `brandName`
- Change:
  - updated `lib/presentation/ui/profile/profile_garage/profile_garage_cubit.dart`
  - added `applyEditedBusiness(...)` to merge the returned business into current state and refresh visible detail fields immediately
  - updated `lib/presentation/ui/profile/profile_garage/profile_garage_page.dart`
  - the page now pushes `EditProfileBusinessEditorRoute` with a typed `TagEnrichmentEntity` result
  - after save, it calls `cubit.applyEditedBusiness(result)` instead of depending on an immediate remote refresh
- Verification:
  - `dart format lib/presentation/ui/profile/profile_garage/profile_garage_cubit.dart lib/presentation/ui/profile/profile_garage/profile_garage_page.dart`
  - `fvm flutter analyze lib/presentation/ui/profile/profile_garage/profile_garage_cubit.dart lib/presentation/ui/profile/profile_garage/profile_garage_page.dart lib/presentation/ui/profile/profile_garage/widgets/profile_garage_info_widget.dart lib/presentation/ui/profile/edit_profile/business/edit_profile_business_editor_page.dart lib/presentation/ui/profile/edit_profile/business/edit_profile_business_editor_cubit.dart`
  - result: `No issues found!`
- Confidence: high
