# My Profile Completion Prompt Fix

- Time: 2026-04-28 13:08:20 +0700
- Trigger: User asked to fix the logic for the suggestion banner and the `Chỉnh sửa hồ sơ` button so they only appear when the profile has no avatar, no bio, no activity fields, and no address.
- Change type: implementation / context
- Files touched:
  - `.codex-lt/context/shared/agent_activity_status.md`
  - `.codex-lt/context/history/2026-04-28-my-profile-completion-prompt.md`
  - `lib/presentation/ui/profile/my_profile/my_profile_page.dart`
- Summary:
  - Changed the profile-completion prompt helper to use `activityTabs` as the source of truth for the activity-field condition instead of `businesses`.
  - Added a guard so the local default avatar asset path does not count as a real avatar.
- Reason:
  - `businesses` is no longer the right signal for whether the user has configured activity fields; the profile can have tags from `getProfileTags` without having a renderable business card yet.
- Expected effect:
  - The suggestion banner and bottom `Chỉnh sửa hồ sơ` button only show when the profile simultaneously lacks avatar, bio, activity fields, and address.
- Verification:
  - `fvm flutter analyze lib/presentation/ui/profile/my_profile/my_profile_page.dart lib/presentation/ui/profile/my_profile/my_profile_state.dart lib/presentation/ui/profile/my_profile/widgets/my_profile_header_widget.dart` should pass after the patch.
