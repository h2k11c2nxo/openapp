# My Profile Social Stats Mock

- Time: 2026-05-04 17:29:31 +0700
- Trigger: User asked to mock `số bài đăng`, `lượt theo dõi`, and `đang theo dõi` on the `my_profile` screen.
- Change type: implementation / context
- Files touched:
  - `.codex-lt/context/shared/agent_activity_status.md`
  - `.codex-lt/context/history/2026-05-04-my-profile-social-stats-mock.md`
  - `lib/presentation/ui/profile/my_profile/my_profile_page.dart`
- Summary:
  - Added presentation-layer fallback values for post, follower, and following counts in `my_profile`.
  - The screen now uses mock values only when the current state count is `0`, so future real API values automatically take precedence once wired.
- Reason:
  - The social stats are not populated by a real backend flow yet, but the UI needs non-zero data for display/demo.
- Expected effect:
  - `my_profile` shows mocked stats instead of `0` for the three social counters until real values are available.
- Verification:
  - `dart format lib/presentation/ui/profile/my_profile/my_profile_page.dart` completed successfully.
  - `fvm flutter analyze lib/presentation/ui/profile/my_profile/my_profile_page.dart lib/presentation/ui/profile/my_profile/widgets/my_profile_header_widget.dart` passed with no issues.
