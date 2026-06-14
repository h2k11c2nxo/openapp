# Edit Profile Map Preview Placeholder Fix

- Time: 2026-05-06 11:18:00 +0700
- Task: replace the broken address map preview image in `edit_profile` with a stable mock placeholder.
- Root cause:
  - the operating-area bottom sheet was rendering its map preview from a Figma MCP asset URL
  - that external asset link was failing, so the address section showed a broken preview
- Change:
  - updated `lib/presentation/ui/profile/edit_profile/business/widgets/bottom_sheets/edit_profile_business_operating_area_bottom_sheet_content.dart`
  - replaced the external Figma URL with a local placeholder asset path
  - added `assets/images/img_map_preview_placeholder.svg` as a mock map preview image
- Verification:
  - `dart format lib/presentation/ui/profile/edit_profile/business/widgets/bottom_sheets/edit_profile_business_operating_area_bottom_sheet_content.dart`
  - `fvm flutter analyze lib/presentation/ui/profile/edit_profile/business/widgets/bottom_sheets/edit_profile_business_operating_area_bottom_sheet_content.dart lib/presentation/widgets/images/app_image.dart`
  - result: `No issues found!`
- Confidence: high
