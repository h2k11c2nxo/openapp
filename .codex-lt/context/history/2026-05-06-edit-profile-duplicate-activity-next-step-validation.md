# Edit Profile Duplicate Activity Next-Step Validation

- Time: 2026-05-06 11:11:00 +0700
- Task: when adding a business in `edit_profile`, if the selected activity already has a business, pressing `Tiếp theo` should show the duplicate-activity error and keep the user on the general-info step.
- Root cause:
  - the previous fix blocked the flow too early in `edit_profile_page.dart` before opening the business editor
  - meanwhile, the `Tiếp theo` button inside the business editor still advanced to the next step without checking duplicate-activity validation
- Change:
  - updated `lib/presentation/ui/profile/edit_profile/edit_profile_page.dart`
  - removed the pre-open toast guard; the business editor is always allowed to open
  - updated `lib/presentation/ui/profile/edit_profile/business/edit_profile_business_editor_page.dart`
  - the `Tiếp theo` button now:
    - stays enabled for the duplicate-activity case
    - triggers `showActivityValidationError()`
    - does not advance to the next step until the user chooses another activity
- Verification:
  - `dart format lib/presentation/ui/profile/edit_profile/business/edit_profile_business_editor_page.dart lib/presentation/ui/profile/edit_profile/edit_profile_page.dart`
  - `fvm flutter analyze lib/presentation/ui/profile/edit_profile/business/edit_profile_business_editor_page.dart lib/presentation/ui/profile/edit_profile/edit_profile_page.dart lib/presentation/ui/profile/edit_profile/business/edit_profile_business_editor_state.dart lib/presentation/ui/profile/edit_profile/business/edit_profile_business_editor_cubit.dart`
  - result: `No issues found!`
- Confidence: high
