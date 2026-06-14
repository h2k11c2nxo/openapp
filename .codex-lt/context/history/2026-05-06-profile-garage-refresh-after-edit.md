# 2026-05-06 Profile Garage Refresh After Edit

- Time: 2026-05-06 13:04:00 +0700
- Trigger: User requested that after editing successfully and navigating back to `profile_garage`, the screen should call the API again and reload updated data.
- Change type: patch
- Files touched:
  - `.codex-lt/context/shared/agent_activity_status.md`
  - `lib/presentation/ui/profile/profile_garage/profile_garage_page.dart`
- Summary:
  - After `EditProfileBusinessEditorRoute` returns a non-null result, `profile_garage` now:
    - applies the optimistic local result
    - then calls `refreshGarageDetails()` to fetch server-truth data again
- Reason:
  - The page previously relied only on the returned local result, so the detail screen did not explicitly reload from API after the edit flow completed.
- Expected effect:
  - Returning from the edit screen now refreshes `profile_garage` from `getTagEnrichment`, so the detail page reflects the latest backend state.
- Verify:
  - `dart format lib/presentation/ui/profile/profile_garage/profile_garage_page.dart`
  - `fvm flutter analyze lib/presentation/ui/profile/profile_garage/profile_garage_page.dart lib/presentation/ui/profile/profile_garage/profile_garage_cubit.dart`
