# Profile Garage Editor Prefill Fix

- Time: 2026-05-06 11:29:00 +0700
- Task: preserve current business data when opening the edit-business editor from the garage detail screen.
- Root cause:
  - `profile_garage_page.dart` opened `EditProfileBusinessEditorRoute` with only `widget.tagId`
  - the editor then had to refetch its business data from `tagId`
  - if that lookup lagged or the `tagId` path no longer matched the freshest detail snapshot, the editor opened with empty business inputs
- Change:
  - updated `lib/presentation/ui/profile/profile_garage/profile_garage_page.dart`
  - the detail screen now passes the current `state.tagEnrichment` directly into `EditProfileBusinessEditorRoute`
  - the route also prefers `state.tagEnrichment?.tagId ?? state.tagId` instead of the original immutable `widget.tagId`
  - this lets the editor seed its fields immediately from the current detail snapshot before any follow-up fetch
- Verification:
  - `dart format lib/presentation/ui/profile/profile_garage/profile_garage_page.dart`
  - `fvm flutter analyze lib/presentation/ui/profile/profile_garage/profile_garage_page.dart lib/presentation/ui/profile/profile_garage/profile_garage_cubit.dart lib/presentation/ui/profile/edit_profile/business/edit_profile_business_editor_page.dart lib/presentation/ui/profile/edit_profile/business/edit_profile_business_editor_cubit.dart`
  - result: `No issues found!`
- Confidence: high
