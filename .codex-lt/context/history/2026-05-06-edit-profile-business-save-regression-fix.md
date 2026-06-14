# 2026-05-06 Edit Profile Business Save Regression Fix

- Time: 2026-05-06 13:16:00 +0700
- Trigger: User reported that in `edit_profile`, editing a business, returning to the parent screen, and then pressing parent save did not update enrichment.
- Change type: patch
- Files touched:
  - `.codex-lt/context/shared/agent_activity_status.md`
  - `.codex-lt/context/shared/agent_defect_memory.md`
  - `lib/presentation/ui/profile/edit_profile/edit_profile_page.dart`
  - `lib/presentation/ui/profile/edit_profile/business/edit_profile_business_editor_cubit.dart`
- Summary:
  - Always pass the current `TagEnrichmentEntity` into `EditProfileBusinessEditorRoute` from `edit_profile`.
  - Hydrate `activityField` and `activityCode` from `ProfileTagEntity` when the editor is opened by `tagId` only.
- Reason:
  - Existing-business editor results could lose `taxonomyCode`, and the parent `updateProfileFull` mapper dropped those businesses because it groups by taxonomy code.
- Expected effect:
  - Editing an existing business from `edit_profile` now preserves taxonomy identity in the returned entity, so the later parent save includes the updated enrichment in `activityTags`.
- Verify:
  - `dart format lib/presentation/ui/profile/edit_profile/edit_profile_page.dart lib/presentation/ui/profile/edit_profile/business/edit_profile_business_editor_cubit.dart`
  - `fvm flutter analyze lib/presentation/ui/profile/edit_profile/edit_profile_page.dart lib/presentation/ui/profile/edit_profile/business/edit_profile_business_editor_cubit.dart lib/presentation/ui/profile/edit_profile/edit_profile_cubit.dart`
