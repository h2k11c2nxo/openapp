# Edit Profile Hide Add Activity Button

- Time: 2026-05-05 11:09:00 +0700
- Task: hide the `Thêm lĩnh vực hoạt động` button in the `edit_profile` business tab when the profile already has activity fields.
- Change:
  - removed the footer add-activity CTA from the populated business list state in `lib/presentation/ui/profile/edit_profile/widgets/edit_profile_business_tab_widget.dart`
  - kept the existing empty-state CTA for `noActivityField`, so the add-activity flow still exists when the profile has no activity fields at all
- Rationale:
  - once `activityTabs` already exist, the footer CTA is redundant and conflicts with the requested UX
  - the `add activity field` entry point should remain available only in the dedicated empty state where no activity fields exist
- Verification:
  - `dart format lib/presentation/ui/profile/edit_profile/widgets/edit_profile_business_tab_widget.dart`
  - `fvm flutter analyze lib/presentation/ui/profile/edit_profile/widgets/edit_profile_business_tab_widget.dart lib/presentation/ui/profile/edit_profile/widgets/sections/edit_profile_business_tab_section.dart lib/presentation/ui/profile/edit_profile/edit_profile_page.dart`
  - result: `No issues found!`
- Confidence: high
