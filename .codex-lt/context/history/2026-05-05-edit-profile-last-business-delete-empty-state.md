# Edit Profile Last Business Delete Empty State

- Time: 2026-05-05 11:17:00 +0700
- Task: when the user deletes the only remaining business in `edit_profile`, hide the existing activity tabs and show the `Thêm lĩnh vực hoạt động` empty state.
- Change:
  - updated `lib/presentation/ui/profile/edit_profile/edit_profile_cubit.dart`
  - `deleteBusiness(...)` now clears local `activityTabs` when the remaining business list becomes empty
  - `selectedBusinessFilter` resolution now accepts an explicit `activityTabs` input so the next filter state is derived from the same post-delete state snapshot
  - `addActivities(...)` now also resolves `selectedBusinessFilter` against the freshly reloaded `activityTabs`
- Rationale:
  - previously, deleting the last business only emptied `businesses`, while `activityTabs` remained in state
  - that left the screen in a contradictory state: no business cards, but old tabs still visible, so the UI could not transition to the intended `noActivityField` branch
- Verification:
  - `dart format lib/presentation/ui/profile/edit_profile/edit_profile_cubit.dart`
  - `fvm flutter analyze lib/presentation/ui/profile/edit_profile/edit_profile_cubit.dart lib/presentation/ui/profile/edit_profile/edit_profile_page.dart lib/presentation/ui/profile/edit_profile/widgets/edit_profile_business_tab_widget.dart lib/presentation/ui/profile/edit_profile/widgets/sections/edit_profile_business_tab_section.dart`
  - result: `No issues found!`
- Confidence: high
