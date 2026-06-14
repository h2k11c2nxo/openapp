# 2026-05-06 Profile Garage Scroll Fix

- Time: 2026-05-06 13:21:00 +0700
- Trigger: User requested scroll support for `profile_garage`.
- Change type: patch
- Files touched:
  - `.codex-lt/context/shared/agent_activity_status.md`
  - `lib/presentation/ui/profile/profile_garage/profile_garage_page.dart`
- Summary:
  - Removed the nested `SingleChildScrollView` inside `ListViewCommonWidget`.
  - Switched the refresher child to a direct `ListView` with `children`, so the screen now has one stable vertical scroll source.
- Reason:
  - Nested scroll containers inside the pull-to-refresh wrapper made the page scroll behavior unreliable.
- Expected effect:
  - `profile_garage` content scrolls normally and still supports pull-to-refresh.
- Verify:
  - `dart format lib/presentation/ui/profile/profile_garage/profile_garage_page.dart`
  - `fvm flutter analyze lib/presentation/ui/profile/profile_garage/profile_garage_page.dart`
