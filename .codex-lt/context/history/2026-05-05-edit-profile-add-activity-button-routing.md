# Edit Profile Add Activity Button Routing

- Time: 2026-05-05 10:22:00 +0700
- Problem: trong `edit_profile`, button có label `Thêm lĩnh vực hoạt động` vẫn đang mở flow thêm doanh nghiệp thay vì đi tới màn chọn lĩnh vực.
- Decision: đổi callback của button này sang `onAddActivityField`, để nó mở `MyProfileActivitySelectionPage` giống các CTA thêm lĩnh vực khác.
- Scope:
  - `lib/presentation/ui/profile/edit_profile/widgets/edit_profile_business_tab_widget.dart`
- Verify:
  - `dart format lib/presentation/ui/profile/edit_profile/widgets/edit_profile_business_tab_widget.dart`
  - `fvm flutter analyze lib/presentation/ui/profile/edit_profile/widgets/edit_profile_business_tab_widget.dart lib/presentation/ui/profile/edit_profile/widgets/sections/edit_profile_business_tab_section.dart lib/presentation/ui/profile/edit_profile/edit_profile_page.dart`
- Confidence: high
