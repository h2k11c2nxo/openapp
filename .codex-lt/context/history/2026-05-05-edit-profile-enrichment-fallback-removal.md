# Edit Profile Enrichment Fallback Removal

- Time: 2026-05-05 09:04:32 +0700
- Trigger: User asked to read the enrichment display logic from `my_profile` and apply the same behavior to `edit_profile`.
- Change type: implementation / context
- Files touched:
  - `.codex-lt/context/shared/agent_activity_status.md`
  - `.codex-lt/context/history/2026-05-05-edit-profile-enrichment-fallback-removal.md`
  - `lib/presentation/ui/profile/edit_profile/edit_profile_cubit.dart`
- Summary:
  - Removed the `edit_profile` activity-tab fallback that converted `ProfileTag` summary data into a rendered business card when `getTagEnrichment(tagId)` returned `null`.
  - `edit_profile` activity tabs now match `my_profile`: if `getTagEnrichment` has no data for a tag, that tag no longer produces a visible business card.
- Reason:
  - The previous `edit_profile` flow diverged from `my_profile` by showing `brandName / phones / images / serviceAreas` from `getProfileTags` even when the enrichment API itself returned no payload.
- Expected effect:
  - Cases like `Transport` where `getTagEnrichment` is empty will no longer show a business card in `edit_profile`.
  - `edit_profile` and `my_profile` now agree on the activity-tab rule: visible business cards come from enrichment data, not from summary tag fallback.
- Verification:
  - `dart format lib/presentation/ui/profile/edit_profile/edit_profile_cubit.dart` completed successfully.
  - `fvm flutter analyze lib/presentation/ui/profile/edit_profile/edit_profile_cubit.dart lib/presentation/ui/profile/edit_profile/edit_profile_page.dart lib/presentation/ui/profile/edit_profile/widgets/edit_profile_business_tab_widget.dart` passed with no issues.
