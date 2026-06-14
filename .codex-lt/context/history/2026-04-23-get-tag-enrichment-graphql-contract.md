# getTagEnrichment GraphQL Contract Update

- Time: 2026-04-23 08:42:12 +0700
- Trigger: User clarified that API rootField `getTagEnrichment` kept the same name but updated its returned content.
- Change type: context / implementation
- Files touched:
  - `.codex-lt/context/shared/agent_activity_status.md`
  - `lib/data/graphql_documents/profile_document.dart`
- Summary:
  - Marked Coder as active for the GraphQL contract update.
  - Updated `ProfileDocument.getTagEnrichment` to request `systemAmenities.code`.
- Reason:
  - GraphQL introspection on DriverPlus dev/SIT aggregate endpoint shows `SystemAmenity` now exposes `code`; existing `TaxonomyNodeResponse` already supports `code`, so only the document needed implementation change.
- Expected effect:
  - Profile business enrichment consumers receive amenity codes alongside ids/names without changing datasource or entity mapping.
- Verification:
  - `fvm flutter analyze lib/data/graphql_documents/profile_document.dart lib/data/models/response/profile/tag_enrichment_response.dart lib/data/datasources/profile/profile_remote_datasource.dart` passed with no issues.

## getProfileTags Summary Contract Migration

- Time: 2026-04-24 17:18:25 +0700
- Trigger: User asked to re-check root field `getProfileTags` for `my_profile` and update the app if the aggregate schema changed.
- Change type: implementation / context
- Files touched:
  - `.codex-lt/context/shared/agent_activity_status.md`
  - `lib/data/graphql_documents/profile_document.dart`
  - `lib/data/models/response/profile/profile_tag_response.dart`
  - `lib/data/models/response/profile/profile_tag_response.g.dart`
  - `lib/domain/entities/response/profile/profile_tag_entity.dart`
  - `lib/presentation/ui/profile/edit_profile/business/helpers/edit_profile_business_request_mapper.dart`
  - `lib/presentation/ui/profile/my_profile/my_profile_cubit.dart`
  - `lib/presentation/ui/profile/edit_profile/edit_profile_cubit.dart`
  - `lib/injection_container.config.dart`
- Summary:
  - Verified via GraphQL introspection that `getProfileTags` still exists but now returns `ActivityTag` summary items instead of full business detail.
  - Updated the query and response/entity models to consume `taxonomyCode`, `taxonomyName`, and `icon`.
  - Moved business-card hydration in `my_profile` and `edit_profile` to use tag summary data plus enrichment data instead of expecting full detail from `getProfileTags`.
- Reason:
  - The aggregate schema removed direct business detail payload from `getProfileTags`; list screens must compose tag summary and enrichment data to keep rendering stable.
- Expected effect:
  - `my_profile` and `edit_profile` keep rendering profile businesses correctly after the schema change without relying on stale `getProfileTags` fields.
- Verification:
  - `fvm dart run build_runner build -d` completed successfully.
  - `fvm flutter analyze lib/data/graphql_documents/profile_document.dart lib/data/models/response/profile/profile_tag_response.dart lib/domain/entities/response/profile/profile_tag_entity.dart lib/presentation/ui/profile/edit_profile/business/helpers/edit_profile_business_request_mapper.dart lib/presentation/ui/profile/my_profile/my_profile_cubit.dart lib/presentation/ui/profile/edit_profile/edit_profile_cubit.dart lib/data/datasources/profile/profile_remote_datasource.dart` passed with no issues.

## getTagEnrichment And getEnrichments List Contract Migration

- Time: 2026-04-24 17:24:48 +0700
- Trigger: User asked to continue checking root fields `getTagEnrichment` and `getEnrichments` and update the app to match the current GraphQL contract.
- Change type: implementation / context
- Files touched:
  - `.codex-lt/context/shared/agent_activity_status.md`
  - `lib/data/graphql_root_keys/graphql_root_keys.dart`
  - `lib/data/graphql_documents/profile_document.dart`
  - `lib/data/datasources/profile/profile_remote_datasource.dart`
  - `lib/data/repositories/profile/profile_repository_impl.dart`
  - `lib/domain/repositories/profile_repository.dart`
  - `lib/domain/entities/request/profile/get_enrichments_request_entity.dart`
  - `lib/data/models/request/profile/get_enrichments_request.dart`
  - `lib/data/models/request/profile/get_enrichments_request.g.dart`
  - `lib/domain/usecases/profile/get_enrichments_use_case.dart`
  - `lib/presentation/ui/profile/my_profile/my_profile_cubit.dart`
  - `lib/presentation/ui/profile/edit_profile/edit_profile_cubit.dart`
  - `lib/injection_container.config.dart`
- Summary:
  - Verified via GraphQL introspection that both `getTagEnrichment` and `getEnrichments` now return `EnrichmentResponse`, where `data` is a list of `Enrichment` instead of a single object.
  - Updated datasource parsing for `getTagEnrichment` to read `BaseDataResponse<List<TagEnrichmentResponse>>` and return the first enrichment when present.
  - Added `getEnrichments` support end-to-end in document, request, repository, use case, datasource, and DI.
  - Switched `my_profile` and `edit_profile` business list hydration to batch `getEnrichments(userId)` by taxonomy node, with fallback to single `getTagEnrichment(userId, tagId)` when needed.
- Reason:
  - The current aggregate contract changed cardinality at the response `data` layer; the old single-object parser would silently break or drop enrichment data.
- Expected effect:
  - Profile list screens consume the latest enrichment contract correctly, reduce N+1 calls by using batch enrichment first, and remain resilient when an individual tag still needs single-item fallback.
- Verification:
  - `fvm dart run build_runner build -d` completed successfully.
  - `dart format lib/data/graphql_documents/profile_document.dart lib/data/datasources/profile/profile_remote_datasource.dart lib/data/repositories/profile/profile_repository_impl.dart lib/domain/repositories/profile_repository.dart lib/domain/entities/request/profile/get_enrichments_request_entity.dart lib/data/models/request/profile/get_enrichments_request.dart lib/domain/usecases/profile/get_enrichments_use_case.dart lib/presentation/ui/profile/my_profile/my_profile_cubit.dart lib/presentation/ui/profile/edit_profile/edit_profile_cubit.dart` completed.
  - `fvm flutter analyze lib/data/graphql_documents/profile_document.dart lib/data/datasources/profile/profile_remote_datasource.dart lib/data/repositories/profile/profile_repository_impl.dart lib/domain/repositories/profile_repository.dart lib/domain/entities/request/profile/get_enrichments_request_entity.dart lib/data/models/request/profile/get_enrichments_request.dart lib/domain/usecases/profile/get_enrichments_use_case.dart lib/presentation/ui/profile/my_profile/my_profile_cubit.dart lib/presentation/ui/profile/edit_profile/edit_profile_cubit.dart lib/data/models/response/profile/tag_enrichment_response.dart` passed with no issues.

## getEnrichments Input And Paging Contract Correction

- Time: 2026-04-28 12:50:03 +0700
- Trigger: User asked to re-check root field `getEnrichments` and update the project to match the current aggregate schema.
- Change type: implementation / context
- Files touched:
  - `.codex-lt/context/shared/agent_activity_status.md`
  - `.codex-lt/context/history/2026-04-23-get-tag-enrichment-graphql-contract.md`
  - `lib/data/graphql_documents/profile_document.dart`
  - `lib/data/datasources/profile/profile_remote_datasource.dart`
  - `lib/data/repositories/profile/profile_repository_impl.dart`
  - `lib/domain/repositories/profile_repository.dart`
  - `lib/domain/entities/request/profile/get_enrichments_request_entity.dart`
  - `lib/data/models/request/profile/get_enrichments_request.dart`
  - `lib/data/models/request/profile/get_enrichments_request.g.dart`
  - `lib/domain/usecases/profile/get_enrichments_use_case.dart`
  - `lib/presentation/ui/profile/my_profile/my_profile_cubit.dart`
  - `lib/presentation/ui/profile/edit_profile/edit_profile_cubit.dart`
- Summary:
  - Re-verified `getEnrichments` on both `dev` and `sit` via GraphQL introspection and query validation.
  - Confirmed the current contract is `getEnrichments(input: GetEnrichmentsInput!)` with union response `GetEnrichmentsResponse`.
  - Confirmed `GetEnrichmentsOutput.data` is now paged as `EnrichmentListData { content, pageInfo }`, not a raw list.
  - Updated the GraphQL document to use inline fragments, `input`, and paged `data.content/pageInfo`.
  - Updated request/entity/repository/use case signatures to carry paging params and return `BasePagingDataEntity<TagEnrichmentEntity>`.
  - Updated `my_profile` all-tab loading to use `getEnrichments` page info directly, and updated `edit_profile` to iterate all enrichment pages before composing businesses.
- Reason:
  - The previous implementation assumed an outdated contract (`userId` argument and `data: List<Enrichment>`), which is now rejected by schema validation.
- Expected effect:
  - `my_profile` and `edit_profile` now call `getEnrichments` with the correct input wrapper, parse the current paging payload, and avoid silently dropping all-tab data because of a wrapper mismatch.
- Verification:
  - GraphQL introspection on `https://swagger.dev.bau.aggregatoricapaci.com/dp-aggregate` and `https://swagger.sit.bau.aggregatoricapaci.com/dp-aggregate` confirmed:
    - field args: `input: GetEnrichmentsInput!`
    - union response: `GetEnrichmentsResponse = GetEnrichmentsOutput | ErrorResponse`
    - payload shape: `GetEnrichmentsOutput.data -> EnrichmentListData { content, pageInfo }`
  - Query validation against `dev` with the new document shape reached runtime auth and returned `MISSING_TOKEN`, confirming the document is schema-valid.
  - `fvm dart run build_runner build -d --build-filter="lib/data/models/request/profile/get_enrichments_request.g.dart"` completed successfully.
  - `fvm flutter analyze lib/data/graphql_documents/profile_document.dart lib/domain/entities/request/profile/get_enrichments_request_entity.dart lib/data/models/request/profile/get_enrichments_request.dart lib/data/datasources/profile/profile_remote_datasource.dart lib/data/repositories/profile/profile_repository_impl.dart lib/domain/repositories/profile_repository.dart lib/domain/usecases/profile/get_enrichments_use_case.dart lib/presentation/ui/profile/my_profile/my_profile_cubit.dart lib/presentation/ui/profile/edit_profile/edit_profile_cubit.dart` passed with no issues.

## getEnrichments Contract Re-Verification

- Time: 2026-04-28 13:16:42 +0700
- Trigger: User asked to check root field `getEnrichments` again and update if needed.
- Change type: context / verification
- Files touched:
  - `.codex-lt/context/shared/agent_activity_status.md`
  - `.codex-lt/context/history/2026-04-23-get-tag-enrichment-graphql-contract.md`
- Summary:
  - Re-verified `getEnrichments` on both `dev` and `sit`.
  - Confirmed the current live contract still matches the code already in the repo:
    - `getEnrichments(input: GetEnrichmentsInput!)`
    - union return `GetEnrichmentsResponse`
    - payload `GetEnrichmentsOutput.data -> EnrichmentListData { content, pageInfo }`
  - Confirmed the local repo already reflects this shape in the GraphQL document, request model, datasource, and use case.
- Reason:
  - `getEnrichments` is a volatile backend contract and the user asked for a fresh check rather than relying on the previous migration note.
- Expected effect:
  - Future work can rely on the existing `getEnrichments` implementation without another unnecessary contract migration unless the backend changes again.
- Verification:
  - Live introspection on:
    - `https://swagger.dev.bau.aggregatoricapaci.com/dp-aggregate`
    - `https://swagger.sit.bau.aggregatoricapaci.com/dp-aggregate`
  - Local spot-check of:
    - `lib/data/graphql_documents/profile_document.dart`
    - `lib/data/datasources/profile/profile_remote_datasource.dart`
    - `lib/domain/entities/request/profile/get_enrichments_request_entity.dart`
    - `lib/data/models/request/profile/get_enrichments_request.dart`
    - `lib/domain/usecases/profile/get_enrichments_use_case.dart`

## Amenity Icon Code Mapping

- Time: 2026-04-23 08:48:20 +0700
- Trigger: User provided the canonical `systemAmenities` codes and asked to map icons by code.
- Change type: implementation / context
- Files touched:
  - `.codex-lt/context/shared/agent_activity_status.md`
  - `lib/core/enums/profile_garage_amenity_icon.dart`
  - `lib/presentation/ui/profile/profile_garage/profile_garage_cubit.dart`
- Summary:
  - Changed profile garage amenity icon lookup to prefer backend `code`.
  - Mapped the 10 canonical codes to existing `assets/icons/ic_amenity_*.svg` assets.
  - Kept fallback mapping for old name-based data (`wifi mien phi`, `co phong cho`, `free coffee, tea`, `cuu ho`).
- Expected effect:
  - Amenity icons remain stable even when backend display names/localized labels change.
- Verification:
  - `fvm dart run build_runner build -d` completed successfully.
  - `dart format lib/core/enums/profile_garage_amenity_icon.dart lib/presentation/ui/profile/profile_garage/profile_garage_cubit.dart` completed.
  - `fvm flutter analyze lib/core/enums/profile_garage_amenity_icon.dart lib/presentation/ui/profile/profile_garage/profile_garage_cubit.dart lib/data/graphql_documents/profile_document.dart` passed with no issues.

## My Profile Empty Contact Hide

- Time: 2026-04-23 09:25:31 +0700
- Trigger: User asked to hide phone, address, and location rows on profile screen when there is no data.
- Change type: implementation / context
- Files touched:
  - `.codex-lt/context/shared/agent_activity_status.md`
  - `lib/presentation/ui/profile/my_profile/widgets/my_profile_header_widget.dart`
- Summary:
  - Replaced phone fallback rendering with optional phone rendering.
  - Replaced address/location fallback `-` with optional address rendering after privacy visibility filtering.
  - Preserved viewer-mode `phoneVisible` and `addressVisible` behavior.
- Expected effect:
  - Profile header no longer shows empty phone or location rows when backend data is missing.
- Verification:
  - `dart format lib/presentation/ui/profile/my_profile/widgets/my_profile_header_widget.dart` completed.
  - `fvm flutter analyze lib/presentation/ui/profile/my_profile/widgets/my_profile_header_widget.dart lib/presentation/ui/profile/my_profile/my_profile_page.dart` passed with no issues.

## Profile Garage Empty Info Hide

- Time: 2026-04-23 10:05:00 +0700
- Trigger: User asked to apply the same empty-data hiding behavior to `profile_garage`.
- Change type: implementation / context
- Files touched:
  - `.codex-lt/context/shared/agent_activity_status.md`
  - `lib/presentation/ui/profile/profile_garage/widgets/profile_garage_info_widget.dart`
- Summary:
  - Removed `-` fallback rows for garage phone, address, operating time, and description.
  - Added optional row rendering so empty values are hidden.
  - Added address gate based on `addressDetail`, `provinceCode`, or `province` having data.
- Expected effect:
  - Profile garage screen no longer shows placeholder rows when enrichment fields are missing.
- Verification:
  - `dart format lib/presentation/ui/profile/profile_garage/widgets/profile_garage_info_widget.dart` completed.
  - `fvm flutter analyze lib/presentation/ui/profile/profile_garage/widgets/profile_garage_info_widget.dart lib/presentation/ui/profile/profile_garage/profile_garage_page.dart` passed with no issues.

## Disable Default Image Preview

- Time: 2026-04-23 10:21:58 +0700
- Trigger: User asked to prevent image preview on profile/profile garage screens when avatar, cover, or garage image is the default asset.
- Change type: implementation / context
- Files touched:
  - `.codex-lt/context/shared/agent_activity_status.md`
  - `lib/presentation/ui/profile/my_profile/widgets/my_profile_header_widget.dart`
  - `lib/presentation/ui/profile/profile_garage/profile_garage_page.dart`
- Summary:
  - Kept default avatar/cover/garage images visible.
  - Disabled preview tap when the resolved image is the default asset.
  - Preserved preview behavior for real backend images.
- Expected effect:
  - Users can no longer open the full-screen preview for placeholder/default images.
- Verification:
  - `dart format lib/presentation/ui/profile/my_profile/widgets/my_profile_header_widget.dart lib/presentation/ui/profile/profile_garage/profile_garage_page.dart` completed.
  - `fvm flutter analyze lib/presentation/ui/profile/my_profile/widgets/my_profile_header_widget.dart lib/presentation/ui/profile/my_profile/my_profile_page.dart lib/presentation/ui/profile/profile_garage/profile_garage_page.dart` passed with no issues.

### Edit Profile Default Image Preview Guard

- Time: 2026-04-23 10:24:22 +0700
- Trigger: User asked to apply the same default image preview guard to edit profile.
- Change type: implementation / context
- Files touched:
  - `.codex-lt/context/shared/agent_activity_status.md`
  - `lib/presentation/ui/profile/edit_profile/widgets/edit_profile_header_widget.dart`
- Summary:
  - Disabled cover/avatar preview on edit profile when the resolved image is the default asset.
  - Preserved preview for newly picked local images and real backend images.
- Expected effect:
  - Edit profile no longer opens full-screen preview for placeholder avatar/cover images.
- Verification:
  - `dart format lib/presentation/ui/profile/edit_profile/widgets/edit_profile_header_widget.dart` completed.
  - `fvm flutter analyze lib/presentation/ui/profile/edit_profile/widgets/edit_profile_header_widget.dart lib/presentation/ui/profile/edit_profile/edit_profile_page.dart` passed with no issues.

## Edit Profile Business 24h Time Picker

- Time: 2026-04-23 10:31:05 +0700
- Trigger: User provided Figma node `4388:40541` and asked to change activity operating time selection to 24h format.
- Change type: implementation / context
- Files touched:
  - `.codex-lt/context/shared/agent_activity_status.md`
  - `lib/presentation/ui/profile/edit_profile/business/edit_profile_business_editor_state.dart`
  - `lib/presentation/ui/profile/edit_profile/business/widgets/edit_profile_business_time_picker_sheet.dart`
- Summary:
  - Checked Figma MCP design context and screenshot for node `4388:40541`.
  - Changed time display from `hh:mm AM/PM` to `HH:mm`.
  - Changed picker bottom sheet from 3 columns `hour/minute/AM-PM` to 2 columns `hour(0-23)/minute(00-59)`.
  - Kept stored time contract as `HH:mm`.
- Expected effect:
  - Activity operating time input and picker match the Figma 24h design (`08:00`, `17:00`).
- Verification:
  - `dart format lib/presentation/ui/profile/edit_profile/business/edit_profile_business_editor_state.dart lib/presentation/ui/profile/edit_profile/business/widgets/edit_profile_business_time_picker_sheet.dart` completed.
  - `fvm flutter analyze lib/presentation/ui/profile/edit_profile/business/edit_profile_business_editor_state.dart lib/presentation/ui/profile/edit_profile/business/widgets/edit_profile_business_time_picker_sheet.dart lib/presentation/ui/profile/edit_profile/business/edit_profile_business_editor_page.dart lib/presentation/ui/profile/edit_profile/business/widgets/tabs/edit_profile_business_operating_time_tab_widget.dart` passed with no issues.

## Edit Profile Business Delete Popover

- Time: 2026-04-23 10:43:49 +0700
- Trigger: User provided Figma node `4388:39974` and asked to replace the activity delete popup with the Figma-style popup.
- Change type: implementation / context
- Files touched:
  - `.codex-lt/context/shared/agent_activity_status.md`
  - `lib/presentation/ui/profile/edit_profile/business/widgets/edit_profile_business_delete_dialog.dart`
- Summary:
  - Checked Figma MCP design context and screenshot for node `4388:39974`.
  - Replaced the old icon/error alert dialog with a Figma-style centered popover.
  - Kept delete confirmation copy and delete flow behavior.
  - Used black 70% overlay, white card, 16px radius, centered title/body, and two horizontal actions.
- Expected effect:
  - Deleting an activity/business in edit profile now shows the same popover style as the Figma design instead of the previous delete alert.
- Verification:
  - `dart format lib/presentation/ui/profile/edit_profile/business/widgets/edit_profile_business_delete_dialog.dart` completed.
  - `fvm flutter analyze lib/presentation/ui/profile/edit_profile/business/widgets/edit_profile_business_delete_dialog.dart lib/presentation/ui/profile/edit_profile/edit_profile_page.dart lib/presentation/ui/profile/edit_profile/widgets/edit_profile_business_tab_widget.dart` passed with no issues.

### Correction: Save Confirmation Instead Of Delete Confirmation

- Time: 2026-04-23 10:48:12 +0700
- Trigger: User clarified that deleting an activity should not show a popup; the Figma-style popup should appear when pressing save changes.
- Change type: implementation / context
- Files touched:
  - `.codex-lt/context/shared/agent_activity_status.md`
  - `lib/presentation/ui/profile/edit_profile/edit_profile_page.dart`
  - `lib/presentation/ui/profile/edit_profile/business/widgets/edit_profile_business_delete_dialog.dart`
- Summary:
  - Changed delete action to call `cubit.deleteBusiness(...)` directly without confirmation popup.
  - Reused the Figma-style popover as `showEditProfileSaveChangesDialog`.
  - Save changes now opens the confirmation popover before running `cubit.saveChanges()`.
- Expected effect:
  - Swipe-delete removes the activity immediately from edit state, while final persistence still requires confirmation on save.
- Verification:
  - `dart format lib/presentation/ui/profile/edit_profile/edit_profile_page.dart lib/presentation/ui/profile/edit_profile/business/widgets/edit_profile_business_delete_dialog.dart` completed.
  - `fvm flutter analyze lib/presentation/ui/profile/edit_profile/edit_profile_page.dart lib/presentation/ui/profile/edit_profile/business/widgets/edit_profile_business_delete_dialog.dart lib/presentation/ui/profile/edit_profile/widgets/edit_profile_business_tab_widget.dart` passed with no issues.

### Figma Address Bullet Update

- Time: 2026-04-23 10:16:45 +0700
- Trigger: User provided Figma node `4515:32986` and asked to add dots to each profile garage address.
- Change type: implementation / context
- Files touched:
  - `.codex-lt/context/shared/agent_activity_status.md`
  - `lib/presentation/ui/profile/profile_garage/widgets/profile_garage_info_widget.dart`
- Summary:
  - Checked Figma MCP design context and screenshot for node `4515:32986`.
  - Converted profile garage address rendering from a newline text block into a location row with one bullet per address.
  - Kept empty-address hiding behavior from the previous change.
- Expected effect:
  - Multiple service area addresses now match the Figma bullet-list visual and wrap under their text instead of under the location icon.
- Verification:
  - `dart format lib/presentation/ui/profile/profile_garage/widgets/profile_garage_info_widget.dart` completed.
  - `fvm flutter analyze lib/presentation/ui/profile/profile_garage/widgets/profile_garage_info_widget.dart lib/presentation/ui/profile/profile_garage/profile_garage_page.dart` passed with no issues.

### Correction: Bio and Address Field Gate

- Time: 2026-04-23 09:37:39 +0700
- Trigger: User clarified that `bio` should also be hidden when null/empty, and address should hide when `addressDetail`, `provinceCode`, and `province` are all null/empty.
- Change type: implementation / context
- Files touched:
  - `.codex-lt/context/shared/agent_activity_status.md`
  - `lib/presentation/ui/profile/my_profile/widgets/my_profile_header_widget.dart`
- Summary:
  - Added optional bio rendering instead of fallback rendering.
  - Added address visibility gate based on `addressDetail`, `provinceCode`, or `province` having data.
  - Removed the now-unused fallback helper.
- Expected effect:
  - Profile header hides phone, bio, and address rows when the corresponding profile data is missing.
- Verification:
  - `dart format lib/presentation/ui/profile/my_profile/widgets/my_profile_header_widget.dart` completed.
  - `fvm flutter analyze lib/presentation/ui/profile/my_profile/widgets/my_profile_header_widget.dart lib/presentation/ui/profile/my_profile/my_profile_page.dart` passed with no issues.

### Edit Profile Tabbar Scroll

- Time: 2026-04-23 10:59:58 +0700
- Trigger: User reported the edit profile tabbar label "Lĩnh vực hoạt động" was truncated with ellipsis and asked to show full text with scroll.
- Change type: implementation / context
- Files touched:
  - `.codex-lt/context/shared/agent_activity_status.md`
  - `lib/presentation/ui/profile/edit_profile/ui/widgets/edit_profile_tab_bar.dart`
  - `lib/presentation/ui/profile/edit_profile/widgets/sections/edit_profile_tab_bar_section.dart`
- Summary:
  - Enabled scrollable tabbar mode for the edit profile top tabs by passing `distributeEvenly: false`.
  - Kept ellipsis behavior for evenly distributed tabbars, but uses visible overflow for scrollable tab labels so long labels can render at natural width.
- Expected effect:
  - The "Lĩnh vực hoạt động" tab label displays fully and the tabbar can scroll horizontally when tab widths exceed the available screen width.
- Verification:
  - `dart format lib/presentation/ui/profile/edit_profile/ui/widgets/edit_profile_tab_bar.dart lib/presentation/ui/profile/edit_profile/widgets/sections/edit_profile_tab_bar_section.dart` completed.
  - `fvm flutter analyze lib/presentation/ui/profile/edit_profile/ui/widgets/edit_profile_tab_bar.dart lib/presentation/ui/profile/edit_profile/widgets/sections/edit_profile_tab_bar_section.dart lib/presentation/ui/profile/edit_profile/edit_profile_page.dart` passed with no issues.

### Edit Profile Tabbar Width Distribution

- Time: 2026-04-23 11:03:31 +0700
- Trigger: User clarified that the edit profile tabbar should distribute evenly across the screen width.
- Change type: implementation / context
- Files touched:
  - `.codex-lt/context/shared/agent_activity_status.md`
  - `lib/presentation/ui/profile/edit_profile/ui/widgets/edit_profile_tab_bar.dart`
- Summary:
  - Added a viewport-aware minimum tab width for scrollable tabbars.
  - Each tab now gets at least one-third of the available width while still allowing long labels to expand and scroll horizontally.
- Expected effect:
  - The edit profile tabbar fills the screen width evenly instead of clustering left, while "Lĩnh vực hoạt động" remains fully visible.
- Verification:
  - `dart format lib/presentation/ui/profile/edit_profile/ui/widgets/edit_profile_tab_bar.dart` completed.
  - `fvm flutter analyze lib/presentation/ui/profile/edit_profile/ui/widgets/edit_profile_tab_bar.dart lib/presentation/ui/profile/edit_profile/widgets/sections/edit_profile_tab_bar_section.dart lib/presentation/ui/profile/edit_profile/edit_profile_page.dart` passed with no issues.

### Profile Garage Title Fallback

- Time: 2026-04-23 12:34:52 +0700
- Trigger: User asked that the garage profile screen show the owner name when the garage name is missing.
- Change type: implementation / context
- Files touched:
  - `.codex-lt/context/shared/agent_activity_status.md`
  - `lib/presentation/ui/profile/profile_garage/profile_garage_state.dart`
  - `lib/presentation/ui/profile/profile_garage/profile_garage_cubit.dart`
  - `lib/presentation/ui/profile/profile_garage/profile_garage_page.dart`
  - `lib/presentation/ui/profile/profile_garage/widgets/profile_garage_info_widget.dart`
- Summary:
  - Stored the local profile `fullName` in `ProfileGarageState.ownerDisplayName` when loading garage details.
  - Passed `ownerDisplayName` into `ProfileGarageInfoWidget`.
  - Resolved title as `brandName` first, then fallback to owner display name.
- Expected effect:
  - The garage profile title no longer disappears when `brandName` is null or empty; it shows the owner name when available.
- Verification:
  - `fvm dart run build_runner build -d` completed.
  - `dart format lib/presentation/ui/profile/profile_garage/profile_garage_state.dart lib/presentation/ui/profile/profile_garage/profile_garage_cubit.dart lib/presentation/ui/profile/profile_garage/profile_garage_page.dart lib/presentation/ui/profile/profile_garage/widgets/profile_garage_info_widget.dart` completed.
  - `fvm flutter analyze lib/presentation/ui/profile/profile_garage/profile_garage_state.dart lib/presentation/ui/profile/profile_garage/profile_garage_cubit.dart lib/presentation/ui/profile/profile_garage/profile_garage_page.dart lib/presentation/ui/profile/profile_garage/widgets/profile_garage_info_widget.dart` passed with no issues.

### Edit Profile Amenities Select-All Scope

- Time: 2026-04-23 12:40:51 +0700
- Trigger: User clarified that the "Tất cả" checkbox in edit profile activity amenities should select only system amenities, not custom "Tiện ích khác".
- Change type: implementation / context
- Files touched:
  - `.codex-lt/context/shared/agent_activity_status.md`
  - `lib/presentation/ui/profile/edit_profile/business/edit_profile_business_editor_state.dart`
  - `lib/presentation/ui/profile/edit_profile/business/edit_profile_business_editor_page.dart`
  - `lib/presentation/ui/profile/edit_profile/business/edit_profile_business_editor_cubit.dart`
- Summary:
  - Updated all-selected state to depend only on visible system amenity options.
  - Updated page-level selected-all computation to ignore custom amenities.
  - Updated `toggleSelectAllAmenities` to modify only `selectedAmenityIds` and preserve `selectedOtherAmenityIds`.
- Expected effect:
  - Pressing "Tất cả" selects or clears only the system amenities section; manually selected custom amenities remain unchanged.
- Verification:
  - `dart format lib/presentation/ui/profile/edit_profile/business/edit_profile_business_editor_state.dart lib/presentation/ui/profile/edit_profile/business/edit_profile_business_editor_page.dart lib/presentation/ui/profile/edit_profile/business/edit_profile_business_editor_cubit.dart` completed.
  - `fvm flutter analyze lib/presentation/ui/profile/edit_profile/business/edit_profile_business_editor_state.dart lib/presentation/ui/profile/edit_profile/business/edit_profile_business_editor_page.dart lib/presentation/ui/profile/edit_profile/business/edit_profile_business_editor_cubit.dart lib/presentation/ui/profile/edit_profile/business/widgets/tabs/edit_profile_business_amenities_tab_widget.dart` passed with no issues.

### Edit Profile Business Phone Slot Fix

- Time: 2026-04-23 14:10:26 +0700
- Trigger: User reported that adding phone numbers in edit profile activity/business editor resulted in one phone number missing.
- Change type: implementation / context
- Files touched:
  - `.codex-lt/context/shared/agent_activity_status.md`
  - `lib/presentation/ui/profile/edit_profile/business/edit_profile_business_editor_cubit.dart`
- Summary:
  - Found that the UI always renders the primary phone field, but `phoneNumbers` can be empty.
  - Previously, typing into primary phone at index `0` was ignored when state list was empty, and pressing add only created that first hidden state slot.
  - Updated `updatePhoneNumber` to grow the list up to the edited index.
  - Updated `addPhoneNumber` to create both the primary slot and a new secondary slot when state is empty.
- Expected effect:
  - The first entered phone is retained, and pressing "Thêm số điện thoại" shows the expected additional phone input instead of appearing one item short.
- Verification:
  - `dart format lib/presentation/ui/profile/edit_profile/business/edit_profile_business_editor_cubit.dart` completed.
  - `fvm flutter analyze lib/presentation/ui/profile/edit_profile/business/edit_profile_business_editor_cubit.dart lib/presentation/ui/profile/edit_profile/business/widgets/tabs/edit_profile_business_general_tab_widget.dart lib/presentation/ui/profile/edit_profile/business/edit_profile_business_editor_page.dart` passed with no issues.

### Revert: Edit Profile Business Duplicate Phone Validation

- Time: 2026-04-23 14:29:49 +0700
- Trigger: User asked to revert the "prevent duplicate phone numbers" change.
- Change type: revert / localization / context
- Files touched:
  - `.codex-lt/context/shared/agent_activity_status.md`
  - `assets/localizations/vi.json`
  - `assets/localizations/en.json`
  - `lib/generated/locale_keys.gen.dart`
  - `lib/presentation/ui/profile/edit_profile/business/edit_profile_business_editor_state.dart`
  - `lib/presentation/ui/profile/edit_profile/business/widgets/tabs/edit_profile_business_general_tab_widget.dart`
- Summary:
  - Removed duplicate-phone blocking from editor state.
  - Restored phone field validators to only check phone format.
  - Removed the duplicate-phone localization key and regenerated locale keys.
  - Kept the previous phone slot fix intact.
- Expected effect:
  - Duplicate phone numbers are allowed again; the earlier fix for missing phone slots remains active.
- Verification:
  - `fvm dart run easy_localization:generate -S assets/localizations -f keys -o locale_keys.gen.dart -O lib/generated` completed.
  - `dart format lib/presentation/ui/profile/edit_profile/business/edit_profile_business_editor_state.dart lib/presentation/ui/profile/edit_profile/business/widgets/tabs/edit_profile_business_general_tab_widget.dart` completed.
  - `fvm flutter analyze lib/presentation/ui/profile/edit_profile/business/edit_profile_business_editor_state.dart lib/presentation/ui/profile/edit_profile/business/widgets/tabs/edit_profile_business_general_tab_widget.dart lib/presentation/ui/profile/edit_profile/business/edit_profile_business_editor_page.dart lib/presentation/ui/profile/edit_profile/business/edit_profile_business_editor_cubit.dart` passed with no issues.

### Edit Profile Other Amenity Duplicate Validation

- Time: 2026-04-23 17:30:25 +0700
- Trigger: User asked to validate duplicate custom amenities when adding "Tiện ích khác".
- Change type: implementation / localization / context
- Files touched:
  - `.codex-lt/context/shared/agent_activity_status.md`
  - `assets/localizations/vi.json`
  - `assets/localizations/en.json`
  - `lib/generated/locale_keys.gen.dart`
  - `lib/presentation/ui/profile/edit_profile/business/edit_profile_business_editor_state.dart`
  - `lib/presentation/ui/profile/edit_profile/business/edit_profile_business_editor_page.dart`
  - `lib/presentation/ui/profile/edit_profile/business/widgets/bottom_sheets/edit_profile_business_other_amenity_bottom_sheet_content.dart`
- Summary:
  - Added duplicate detection for `otherAmenityDraft` against visible custom amenities.
  - Kept the cubit guard that rejects duplicate submit.
  - Added localized inline validation text and disabled the confirm button while the draft is duplicate.
- Expected effect:
  - Users receive immediate validation feedback and cannot add duplicate custom amenities.
- Verification:
  - `fvm dart run easy_localization:generate -S assets/localizations -f keys -o locale_keys.gen.dart -O lib/generated` completed.
  - `dart format lib/presentation/ui/profile/edit_profile/business/edit_profile_business_editor_state.dart lib/presentation/ui/profile/edit_profile/business/edit_profile_business_editor_page.dart lib/presentation/ui/profile/edit_profile/business/widgets/bottom_sheets/edit_profile_business_other_amenity_bottom_sheet_content.dart` completed.
  - `fvm flutter analyze lib/presentation/ui/profile/edit_profile/business/edit_profile_business_editor_state.dart lib/presentation/ui/profile/edit_profile/business/edit_profile_business_editor_page.dart lib/presentation/ui/profile/edit_profile/business/widgets/bottom_sheets/edit_profile_business_other_amenity_bottom_sheet_content.dart` passed with no issues.

### My Profile Add Activity Selection

- Time: 2026-04-23 17:35:27 +0700
- Trigger: User asked to add a "Thêm lĩnh vực hoạt động" option to the my_profile menu and provided Figma node `4388:46486`.
- Change type: implementation / figma / localization / routing / context
- Files touched:
  - `.codex-lt/context/shared/agent_activity_status.md`
  - `assets/localizations/vi.json`
  - `assets/localizations/en.json`
  - `lib/config/navigation/app_navigation.dart`
  - `lib/config/navigation/app_navigation.gr.dart`
  - `lib/generated/locale_keys.gen.dart`
  - `lib/presentation/ui/profile/edit_profile/business/edit_profile_business_editor_cubit.dart`
  - `lib/presentation/ui/profile/edit_profile/business/edit_profile_business_editor_page.dart`
  - `lib/presentation/ui/profile/my_profile/my_profile_activity_selection_page.dart`
  - `lib/presentation/ui/profile/my_profile/my_profile_page.dart`
  - `lib/presentation/ui/profile/my_profile/widgets/my_profile_setting_bottom_sheet.dart`
- Summary:
  - Used Figma MCP design context and screenshot for node `4388:46486`.
  - Added `MyProfileActivitySelectionPage` matching the Figma list/card/checkbox/bottom-action structure.
  - Added a "Thêm lĩnh vực hoạt động" action to the my_profile menu.
  - Routed menu action to the activity selection screen, then opens `EditProfileBusinessEditorRoute` with the selected activity prefilled.
  - Extended the editor route/cubit to accept `initialActivityField` and `initialActivityCode` without switching into edit mode.
- Expected effect:
  - Users can start adding an activity from the my_profile menu via the Figma-style activity picker before filling business details.
- Verification:
  - `fvm dart run easy_localization:generate -S assets/localizations -f keys -o locale_keys.gen.dart -O lib/generated` completed.
  - `fvm dart run build_runner build -d` completed.
  - `dart format lib/presentation/ui/profile/my_profile/my_profile_activity_selection_page.dart lib/presentation/ui/profile/my_profile/my_profile_page.dart lib/presentation/ui/profile/my_profile/widgets/my_profile_setting_bottom_sheet.dart lib/presentation/ui/profile/edit_profile/business/edit_profile_business_editor_page.dart lib/presentation/ui/profile/edit_profile/business/edit_profile_business_editor_cubit.dart lib/config/navigation/app_navigation.dart` completed.
  - `fvm flutter analyze lib/presentation/ui/profile/my_profile/my_profile_activity_selection_page.dart lib/presentation/ui/profile/my_profile/my_profile_page.dart lib/presentation/ui/profile/my_profile/widgets/my_profile_setting_bottom_sheet.dart lib/presentation/ui/profile/edit_profile/business/edit_profile_business_editor_page.dart lib/presentation/ui/profile/edit_profile/business/edit_profile_business_editor_cubit.dart lib/config/navigation/app_navigation.dart` passed with no issues.

### My Profile Multi Activity Selection

- Time: 2026-04-24 08:28:32 +0700
- Trigger: User asked to allow multiple selected activities, default the first item on entry, and return directly to my_profile with updated data.
- Change type: implementation / context
- Files touched:
  - `.codex-lt/context/shared/agent_activity_status.md`
  - `lib/presentation/ui/profile/my_profile/my_profile_activity_selection_page.dart`
  - `lib/presentation/ui/profile/my_profile/my_profile_cubit.dart`
  - `lib/presentation/ui/profile/my_profile/my_profile_page.dart`
- Summary:
  - Switched the activity selection screen from single-select to multi-select.
  - Defaulted the first visible activity item to selected when opening the screen.
  - Filtered out activities already present in my_profile before opening the picker.
  - Confirm now returns directly to my_profile and appends pending local business/activity items instead of navigating into the editor.
  - Reset the selected my_profile tab to `Tất cả` after confirm so the newly added items are visible immediately.
- Expected effect:
  - Users can select multiple new activity fields in one confirmation and see the updated my_profile list immediately after returning.
- Verification:
  - `dart format lib/presentation/ui/profile/my_profile/my_profile_activity_selection_page.dart lib/presentation/ui/profile/my_profile/my_profile_page.dart lib/presentation/ui/profile/my_profile/my_profile_cubit.dart` completed.
  - `fvm flutter analyze lib/presentation/ui/profile/my_profile/my_profile_activity_selection_page.dart lib/presentation/ui/profile/my_profile/my_profile_page.dart lib/presentation/ui/profile/my_profile/my_profile_cubit.dart lib/presentation/ui/profile/my_profile/widgets/my_profile_setting_bottom_sheet.dart` passed with no issues.

### My Profile Activity Selection API Persist

- Time: 2026-04-24 08:46:07 +0700
- Trigger: User asked that confirm should call update profile API so the newly selected activities are actually created on the backend.
- Change type: implementation / api / context
- Files touched:
  - `.codex-lt/context/shared/agent_activity_status.md`
  - `lib/presentation/ui/profile/my_profile/my_profile_cubit.dart`
  - `lib/presentation/ui/profile/my_profile/my_profile_page.dart`
- Summary:
  - Replaced the temporary local append flow with a server-backed `updateProfileFull` call.
  - Built `enrichments` from the selected activity `taxonomyCode` values that do not already exist in current businesses.
  - After success, reloaded my_profile data from server and reset the selected tab to `Tất cả`.
  - Emitted the full-profile refresh event after persistence.
- Expected effect:
  - After pressing confirm, the selected activities are persisted on the backend and my_profile refreshes with server data instead of local placeholders.
- Verification:
  - `dart format lib/presentation/ui/profile/my_profile/my_profile_cubit.dart lib/presentation/ui/profile/my_profile/my_profile_page.dart` completed.
  - `fvm flutter analyze lib/presentation/ui/profile/my_profile/my_profile_activity_selection_page.dart lib/presentation/ui/profile/my_profile/my_profile_page.dart lib/presentation/ui/profile/my_profile/my_profile_cubit.dart lib/presentation/ui/profile/my_profile/widgets/my_profile_setting_bottom_sheet.dart` passed with no issues.

### My Profile Activity Selection Success Toast

- Time: 2026-04-24 08:51:33 +0700
- Trigger: User asked to add a toast message "Thêm lĩnh vực thành công" after successfully adding activities.
- Change type: implementation / localization / context
- Files touched:
  - `.codex-lt/context/shared/agent_activity_status.md`
  - `assets/localizations/vi.json`
  - `assets/localizations/en.json`
  - `lib/generated/locale_keys.gen.dart`
  - `lib/presentation/ui/profile/my_profile/my_profile_page.dart`
- Summary:
  - Added a success toast after `addActivities(...)` completes successfully.
  - Added localized copy for the success message.
- Expected effect:
  - Users now receive immediate success feedback after confirming new activity selections.
- Verification:
  - `fvm dart run easy_localization:generate -S assets/localizations -f keys -o locale_keys.gen.dart -O lib/generated` completed.
  - `fvm flutter analyze lib/presentation/ui/profile/my_profile/my_profile_page.dart lib/presentation/ui/profile/my_profile/my_profile_cubit.dart lib/presentation/ui/profile/my_profile/my_profile_activity_selection_page.dart` passed with no issues.

### My Profile Activity Selection Retain Items

- Time: 2026-04-24 08:56:26 +0700
- Trigger: User asked that activities should not disappear from the selection screen after they are added successfully.
- Change type: implementation / context
- Files touched:
  - `.codex-lt/context/shared/agent_activity_status.md`
  - `lib/presentation/ui/profile/my_profile/my_profile_page.dart`
  - `lib/presentation/ui/profile/my_profile/my_profile_activity_selection_page.dart`
- Summary:
  - Stopped filtering existing activities out before opening the selection screen.
  - Existing activities are now still shown in the list and initialized as selected.
  - Existing activities are treated as locked selections, so they stay visible and selected but are not submitted again.
  - Confirm only sends newly selected activities to the API.
- Expected effect:
  - After adding activities successfully, reopening the selection screen still shows those activities instead of removing them from the list.
- Verification:
  - `dart format lib/presentation/ui/profile/my_profile/my_profile_activity_selection_page.dart lib/presentation/ui/profile/my_profile/my_profile_page.dart` completed.
  - `fvm flutter analyze lib/presentation/ui/profile/my_profile/my_profile_activity_selection_page.dart lib/presentation/ui/profile/my_profile/my_profile_page.dart lib/presentation/ui/profile/my_profile/my_profile_cubit.dart` passed with no issues.

### My Profile Empty State Figma Alignment

- Time: 2026-04-24 10:00:15 +0700
- Trigger: User provided Figma node `4535:31365` and asked to update `my_profile` to match the design.
- Change type: figma / implementation / context
- Files touched:
  - `.codex-lt/context/shared/agent_activity_status.md`
  - `assets/localizations/en.json`
  - `assets/localizations/vi.json`
  - `lib/presentation/ui/profile/my_profile/my_profile_page.dart`
  - `lib/presentation/ui/profile/my_profile/widgets/my_profile_header_widget.dart`
  - `lib/presentation/ui/profile/my_profile/widgets/my_profile_empty_garage_widget.dart`
- Summary:
  - Checked Figma MCP design context and screenshot for node `4535:31365`.
  - Removed mock stat fallbacks so the profile header shows real counts and naturally renders `0` in the empty state.
  - Added an empty-state suggestion banner under profile info with Figma-style copy encouraging users to add avatar, description, activity field, and address.
  - Hid the business tab selector when there are no activity businesses.
  - Changed the empty-state CTA flow to open the activity selection screen instead of jumping directly into the business editor.
  - Added a sticky bottom `Chỉnh sửa hồ sơ` CTA on `my_profile` for owner mode.
  - Updated empty-state title, description, and action labels to match the Figma content.
- Expected effect:
  - The owner `my_profile` screen now matches the provided empty-state design more closely, with the right CTA hierarchy and no placeholder social numbers.
- Verification:
  - `fvm dart run easy_localization:generate -S assets/localizations -O lib/generated` completed.
  - `dart format lib/presentation/ui/profile/my_profile/widgets/my_profile_header_widget.dart lib/presentation/ui/profile/my_profile/widgets/my_profile_empty_garage_widget.dart lib/presentation/ui/profile/my_profile/my_profile_page.dart` completed.
  - `fvm flutter analyze lib/presentation/ui/profile/my_profile/my_profile_page.dart lib/presentation/ui/profile/my_profile/widgets/my_profile_header_widget.dart lib/presentation/ui/profile/my_profile/widgets/my_profile_empty_garage_widget.dart` passed with no issues.

### My Profile Empty State Split By Business Presence

- Time: 2026-04-24 10:38:30 +0700
- Trigger: User clarified two separate Figma empty states: one for "no activity field" (`4388:45712`, `4388:45717`) and one for "has activity field but no enterprise" (`4388:46060`, `4388:46065`).
- Change type: figma / implementation / localization / context
- Files touched:
  - `.codex-lt/context/shared/agent_activity_status.md`
  - `assets/localizations/en.json`
  - `assets/localizations/vi.json`
  - `lib/generated/locale_keys.gen.dart`
  - `lib/presentation/ui/profile/my_profile/my_profile_page.dart`
  - `lib/presentation/ui/profile/my_profile/widgets/my_profile_empty_garage_widget.dart`
- Summary:
  - Checked Figma MCP design context and screenshots for nodes `4388:45712`, `4388:45717`, `4388:46060`, and `4388:46065`.
  - Split `MyProfileEmptyGarageWidget` into two variants: `noActivityField` and `noEnterprise`.
  - Mapped the "no activity field" state to the car icon and existing "Thêm lĩnh vực hoạt động" CTA.
  - Mapped the "no enterprise" state to the enterprise/building icon and added a dedicated "Thêm doanh nghiệp hoạt động" CTA.
  - Changed page logic so the root tab with no profile tags shows the no-activity state, while tabs or datasets without any renderable enterprise info show the no-enterprise state.
  - Prefilled the business editor with the currently selected activity when the no-enterprise CTA is pressed from a specific activity tab.
- Expected effect:
  - `my_profile` now shows the correct empty-state copy, icon, and action depending on whether the user has not added any activity field yet or has added an activity field but not completed enterprise details.
- Verification:
  - `fvm dart run easy_localization:generate -S assets/localizations -f keys -o locale_keys.gen.dart -O lib/generated` completed.
  - `dart format lib/presentation/ui/profile/my_profile/my_profile_page.dart lib/presentation/ui/profile/my_profile/widgets/my_profile_empty_garage_widget.dart` completed.
  - `fvm flutter analyze lib/presentation/ui/profile/my_profile/my_profile_page.dart lib/presentation/ui/profile/my_profile/widgets/my_profile_empty_garage_widget.dart lib/presentation/ui/profile/my_profile/widgets/my_profile_header_widget.dart` passed with no issues.

### Edit Profile Unsaved Exit Popup

- Time: 2026-04-24 10:50:08 +0700
- Trigger: User provided Figma node `4612:31592` and asked to show the popup when leaving `edit_profile` via back or skip after making changes.
- Change type: figma / implementation / localization / context
- Files touched:
  - `.codex-lt/context/shared/agent_activity_status.md`
  - `assets/localizations/en.json`
  - `assets/localizations/vi.json`
  - `lib/generated/locale_keys.gen.dart`
  - `lib/presentation/ui/profile/edit_profile/edit_profile_page.dart`
  - `lib/presentation/ui/profile/edit_profile/widgets/edit_profile_unsaved_changes_dialog.dart`
- Summary:
  - Checked Figma MCP design context and screenshot for node `4612:31592`.
  - Added a dedicated `edit_profile` unsaved-changes dialog matching the Figma content and two-button layout.
  - Intercepted app-bar back, `Bỏ qua`, and system back using `PopScope`.
  - If there are no changes, exit still pops immediately.
  - If there are unsaved changes, the popup opens with `Huỷ` and `Lưu thay đổi`; confirming save reuses the existing `_saveChanges(...)` flow.
- Expected effect:
  - Users no longer leave `edit_profile` silently after modifying content; they must cancel or save from the Figma-style popup.
- Verification:
  - `fvm dart run easy_localization:generate -S assets/localizations -f keys -o locale_keys.gen.dart -O lib/generated` completed.
  - `dart format lib/presentation/ui/profile/edit_profile/edit_profile_page.dart lib/presentation/ui/profile/edit_profile/widgets/edit_profile_unsaved_changes_dialog.dart` completed.
  - `fvm flutter analyze lib/presentation/ui/profile/edit_profile/edit_profile_page.dart lib/presentation/ui/profile/edit_profile/widgets/edit_profile_unsaved_changes_dialog.dart lib/presentation/ui/profile/edit_profile/edit_profile_state.dart` passed with no issues.

### getFullProfile GraphQL Contract Check

- Time: 2026-04-24 11:08:42 +0700
- Trigger: User asked to check GraphQL rootField `getFullProfile` and update the project if needed.
- Change type: graphql / verification / context
- Files touched:
  - `.codex-lt/context/shared/agent_activity_status.md`
  - `.codex-lt/context/history/2026-04-23-get-tag-enrichment-graphql-contract.md`
- Summary:
  - Inspected the current implementation in `lib/data/graphql_documents/profile_document.dart`, `lib/data/datasources/profile/profile_remote_datasource.dart`, and `lib/data/models/response/auth/full_profile_response.dart`.
  - Ran unauthenticated GraphQL schema introspection against both DriverPlus dev and SIT aggregate endpoints.
  - Confirmed `getFullProfile` still exists as query root field `getFullProfile`.
  - Confirmed its return type is `ProfileResponse`, with `data` typed as `Profile`.
  - Confirmed the `Profile` fields exposed by the schema are exactly the fields already requested and mapped by the app: `userId`, `displayName`, `phone`, `phoneVisible`, `bio`, `avatarUrl`, `coverUrl`, `provinceCode`, `wardCode`, `province`, `ward`, `addressDetail`, `addressVisible`, `latitude`, `longitude`, `status`, `createdAt`, and `updatedAt`.
  - Result: no application code changes were required.
- Expected effect:
  - The repo now has a recorded verification that the current `getFullProfile` document/rootField/model contract is still valid on dev and SIT, reducing the risk of unnecessary GraphQL churn.
- Verification:
  - `curl` GraphQL introspection against `https://swagger.dev.bau.aggregatoricapaci.com/dp-aggregate` succeeded and returned `getFullProfile -> ProfileResponse -> Profile`.
  - `curl` GraphQL introspection against `https://swagger.sit.bau.aggregatoricapaci.com/dp-aggregate` succeeded and returned the same contract.

### getProfileTags GraphQL Contract Update

- Time: 2026-04-24 17:18:25 +0700
- Trigger: User asked to check `getProfileTags` on `my_profile` and update the project for the changed root field payload.
- Change type: graphql / implementation / context
- Files touched:
  - `.codex-lt/context/shared/agent_activity_status.md`
  - `.codex-lt/context/history/2026-04-23-get-tag-enrichment-graphql-contract.md`
  - `lib/data/graphql_documents/profile_document.dart`
  - `lib/data/models/response/profile/profile_tag_response.dart`
  - `lib/data/models/response/profile/profile_tag_response.g.dart`
  - `lib/domain/entities/response/profile/profile_tag_entity.dart`
  - `lib/injection_container.config.dart`
  - `lib/presentation/ui/profile/edit_profile/business/helpers/edit_profile_business_request_mapper.dart`
  - `lib/presentation/ui/profile/edit_profile/edit_profile_cubit.dart`
  - `lib/presentation/ui/profile/my_profile/my_profile_cubit.dart`
- Summary:
  - Ran GraphQL schema introspection on the DriverPlus dev aggregate endpoint and confirmed `getProfileTags` still uses root field `getProfileTags`, but `GetTagsOutput.data.content` is now a list of `ActivityTag`.
  - Confirmed `ActivityTag` currently exposes `id`, `taxonomyNodeId`, `taxonomyCode`, `taxonomyName`, `icon`, `isActive`, `createdAt`, and `updatedAt`.
  - Updated the GraphQL document and `ProfileTag` response/entity models to match the new contract.
  - Reworked `my_profile` and `edit_profile` business list hydration to fetch summary tags from `getProfileTags` and then fetch per-tag details from `getTagEnrichment`, so UI still has `brandName`, phones, service areas, and images after the contract change.
  - Updated the shared business request mapper so it can build `EditProfileBusinessEntity` from a tag plus optional enrichment payload.
- Expected effect:
  - `my_profile` and `edit_profile` keep showing business cards correctly even though `getProfileTags` now returns activity-tag summaries instead of full enterprise details.
- Verification:
  - `curl` GraphQL introspection against `https://swagger.dev.bau.aggregatoricapaci.com/dp-aggregate` confirmed `getProfileTags -> GetTagsResponse -> GetTagsOutput -> TagListData -> ActivityTag`.
  - `fvm dart run build_runner build -d` completed successfully.
  - `fvm flutter analyze lib/data/graphql_documents/profile_document.dart lib/data/models/response/profile/profile_tag_response.dart lib/domain/entities/response/profile/profile_tag_entity.dart lib/presentation/ui/profile/edit_profile/business/helpers/edit_profile_business_request_mapper.dart lib/presentation/ui/profile/my_profile/my_profile_cubit.dart lib/presentation/ui/profile/edit_profile/edit_profile_cubit.dart lib/data/datasources/profile/profile_remote_datasource.dart` passed with no issues.

### addBulkTag GraphQL Scaffold

- Time: 2026-04-28 08:17:06 +0700
- Trigger: User asked to add root field `addBulkTag` into the project.
- Change type: graphql / implementation / context
- Files touched:
  - `.codex-lt/context/shared/agent_activity_status.md`
  - `.codex-lt/context/history/2026-04-23-get-tag-enrichment-graphql-contract.md`
  - `lib/data/graphql_root_keys/graphql_root_keys.dart`
  - `lib/data/graphql_documents/profile_document.dart`
  - `lib/domain/entities/request/profile/add_bulk_tag_request_entity.dart`
  - `lib/data/models/request/profile/add_bulk_tag_request.dart`
  - `lib/data/models/request/profile/add_bulk_tag_request.g.dart`
  - `lib/data/datasources/profile/profile_remote_datasource.dart`
  - `lib/domain/repositories/profile_repository.dart`
  - `lib/data/repositories/profile/profile_repository_impl.dart`
  - `lib/domain/usecases/profile/add_bulk_tag_use_case.dart`
  - `lib/injection_container.config.dart`
- Summary:
  - Ran GraphQL schema introspection against the DriverPlus dev aggregate endpoint and confirmed mutation root field `addBulkTag(userId: String!, input: AddBulkTagInput!)`.
  - Confirmed `AddBulkTagInput` currently contains `taxonomyCodes: [String]`.
  - Confirmed `AddBulkTagResponse.data` currently returns a list of `ActivityTag`.
  - Added `addBulkTag` root key and mutation document.
  - Added request entity/model, datasource mutation parser, repository contract/implementation, and use case returning `List<ProfileTagEntity>`.
- Expected effect:
  - The repo can now call `addBulkTag` through the existing profile clean-architecture stack without adding ad-hoc GraphQL code at the UI layer.
- Verification:
  - `curl` GraphQL introspection against `https://swagger.dev.bau.aggregatoricapaci.com/dp-aggregate` confirmed `addBulkTag -> AddBulkTagResponse`, with `AddBulkTagInput.taxonomyCodes: [String]` and response `data: [ActivityTag]`.
  - `fvm dart run build_runner build -d` completed successfully.
  - `fvm flutter analyze lib/data/graphql_root_keys/graphql_root_keys.dart lib/data/graphql_documents/profile_document.dart lib/domain/repositories/profile_repository.dart lib/data/repositories/profile/profile_repository_impl.dart lib/data/datasources/profile/profile_remote_datasource.dart lib/domain/entities/request/profile/add_bulk_tag_request_entity.dart lib/data/models/request/profile/add_bulk_tag_request.dart lib/domain/usecases/profile/add_bulk_tag_use_case.dart` passed with no issues.

### my_profile Add Activity Uses addBulkTag

- Time: 2026-04-28 08:20:14 +0700
- Trigger: User asked to use `addBulkTag` for the "Thêm lĩnh vực hoạt động" confirm action.
- Change type: implementation / context
- Files touched:
  - `.codex-lt/context/shared/agent_activity_status.md`
  - `.codex-lt/context/history/2026-04-23-get-tag-enrichment-graphql-contract.md`
  - `lib/presentation/ui/profile/my_profile/my_profile_cubit.dart`
  - `lib/injection_container.config.dart`
- Summary:
  - Replaced the old `updateProfileFull(enrichments: ...)` path in `MyProfileCubit.addActivities(...)`.
  - The screen now collects the selected taxonomy codes and calls `addBulkTag(userId, taxonomyCodes)` through `AddBulkTagUseCase`.
  - Kept the existing duplicate filtering, screen reload, selected tab reset, global refresh event, and success toast flow.
  - Removed the now-unused `UpdateProfileFullUseCase` dependency from `MyProfileCubit`.
- Expected effect:
  - Confirming selected activity fields on `my_profile` now uses the dedicated backend mutation for bulk tag creation instead of piggybacking on profile enrichment update.
- Verification:
  - `fvm dart run build_runner build -d` completed successfully.
  - `fvm flutter analyze lib/presentation/ui/profile/my_profile/my_profile_cubit.dart lib/presentation/ui/profile/my_profile/my_profile_page.dart lib/domain/usecases/profile/add_bulk_tag_use_case.dart lib/injection_container.config.dart` passed with no issues.

### my_profile Activity Selection Syncs Existing Checked Fields

- Time: 2026-04-28 09:31:51 +0700
- Trigger: User clarified that `addBulkTag` behaves like an update API, so the activity selection screen must preload existing activities and submit the full checked set.
- Change type: implementation / context
- Files touched:
  - `.codex-lt/context/shared/agent_activity_status.md`
  - `.codex-lt/context/history/2026-04-23-get-tag-enrichment-graphql-contract.md`
  - `lib/presentation/ui/profile/my_profile/my_profile_activity_selection_page.dart`
  - `lib/presentation/ui/profile/my_profile/my_profile_cubit.dart`
- Summary:
  - Changed the activity selection screen to auto-check the activity codes already present on profile.
  - Removed the old "locked existing items" behavior so current activities can be unchecked and the selection behaves like an editable set.
  - Changed confirm to return the full list of currently checked activities instead of returning only newly selected ones.
  - Updated `MyProfileCubit.addActivities(...)` to send the full checked `taxonomyCodes` set through `addBulkTag`, without filtering out codes that already existed locally.
- Expected effect:
  - Opening the activity selection screen reflects the current profile state, and confirming sends the complete checked selection to the backend update API semantics expected for `addBulkTag`.
- Verification:
  - `dart format lib/presentation/ui/profile/my_profile/my_profile_activity_selection_page.dart lib/presentation/ui/profile/my_profile/my_profile_cubit.dart` completed.
  - `fvm flutter analyze lib/presentation/ui/profile/my_profile/my_profile_activity_selection_page.dart lib/presentation/ui/profile/my_profile/my_profile_cubit.dart lib/presentation/ui/profile/my_profile/my_profile_page.dart` passed with no issues.

### getProfileTags Direct List Contract Update

- Time: 2026-04-28 11:41:58 +0700
- Trigger: User asked to re-check root field `getProfileTags` and update the project to match the current backend contract.
- Change type: graphql / implementation / context
- Files touched:
  - `.codex-lt/context/shared/agent_activity_status.md`
  - `.codex-lt/context/history/2026-04-23-get-tag-enrichment-graphql-contract.md`
  - `lib/data/graphql_documents/profile_document.dart`
  - `lib/data/datasources/profile/profile_remote_datasource.dart`
  - `lib/data/repositories/profile/profile_repository_impl.dart`
  - `lib/presentation/ui/profile/edit_profile/edit_profile_cubit.dart`
  - `lib/presentation/ui/profile/edit_profile/business/edit_profile_business_editor_cubit.dart`
- Summary:
  - Re-verified GraphQL schema on both dev and SIT aggregate endpoints.
  - Confirmed `getProfileTags` still uses root field `getProfileTags(input: GetTagsInput!)`.
  - Confirmed `GetTagsInput` still supports `userId`, `page`, `size`, and `taxonomyCode`.
  - Confirmed `ActivityTag` still exposes `id`, `taxonomyNodeId`, `taxonomyCode`, `taxonomyName`, `icon`, `isActive`, `createdAt`, and `updatedAt`.
  - Confirmed the breaking change is in `GetTagsOutput.data`: it is now `List<ActivityTag>` directly, not a paging object with `content/pageInfo`.
  - Updated the GraphQL document and datasource parser to consume the direct list response.
  - Kept the app-facing return type as `BasePagingDataEntity<ProfileTagEntity>` with synthetic `pageInfo.hasNext = false` to limit change scope.
  - Removed the old `while (hasNext)` paging loops from edit-profile consumers because the backend no longer returns paging metadata for this query.
- Expected effect:
  - `getProfileTags` calls no longer depend on the removed `content/pageInfo` structure and profile flows continue working against the latest backend response shape.
- Verification:
  - `curl` GraphQL introspection against `https://swagger.dev.bau.aggregatoricapaci.com/dp-aggregate` confirmed `getProfileTags -> GetTagsResponse`, `GetTagsInput(userId, page, size, taxonomyCode)`, and `GetTagsOutput.data: [ActivityTag]`.
  - `curl` GraphQL introspection against `https://swagger.sit.bau.aggregatoricapaci.com/dp-aggregate` confirmed the same contract.
  - `dart format lib/data/graphql_documents/profile_document.dart lib/data/datasources/profile/profile_remote_datasource.dart lib/data/repositories/profile/profile_repository_impl.dart lib/presentation/ui/profile/edit_profile/edit_profile_cubit.dart lib/presentation/ui/profile/edit_profile/business/edit_profile_business_editor_cubit.dart` completed.
  - `fvm flutter analyze lib/data/graphql_documents/profile_document.dart lib/data/datasources/profile/profile_remote_datasource.dart lib/data/repositories/profile/profile_repository_impl.dart lib/presentation/ui/profile/edit_profile/edit_profile_cubit.dart lib/presentation/ui/profile/edit_profile/business/edit_profile_business_editor_cubit.dart lib/presentation/ui/profile/my_profile/my_profile_cubit.dart` passed with no issues.
