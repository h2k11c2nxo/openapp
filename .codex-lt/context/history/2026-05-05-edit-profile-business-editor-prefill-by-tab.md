# Edit Profile Business Editor Prefill By Tab

- Time: 2026-05-05 10:16:00 +0700
- Problem: ở `edit_profile`, khi bấm `Thêm doanh nghiệp hoạt động`, màn editor chưa tự fill lĩnh vực theo tab lĩnh vực hiện tại.
- Decision: lấy `TaxonomyNodeEntity` từ `selectedBusinessFilter` hiện tại và truyền `initialActivityField` + `initialActivityCode` sang `EditProfileBusinessEditorRoute` khi add mới.
- Scope:
  - `lib/presentation/ui/profile/edit_profile/edit_profile_page.dart`
- Non-goals:
  - không đổi logic edit item cũ
  - không đổi save flow hoặc validation trong business editor
- Verify:
  - `dart format lib/presentation/ui/profile/edit_profile/edit_profile_page.dart`
  - `fvm flutter analyze lib/presentation/ui/profile/edit_profile/edit_profile_page.dart lib/presentation/ui/profile/edit_profile/business/edit_profile_business_editor_page.dart lib/presentation/ui/profile/edit_profile/edit_profile_cubit.dart`
- Confidence: high
