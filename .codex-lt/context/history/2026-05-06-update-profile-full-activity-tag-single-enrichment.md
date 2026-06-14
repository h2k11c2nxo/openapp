# Update Profile Full Activity Tag Single Enrichment

- Time: 2026-05-06 09:43:00 +0700
- Task: switch `UpdateProfileActivityTagInput` usage from plural `enrichments` to singular `enrichment` in app code and payload construction.
- Change:
  - updated `lib/domain/entities/request/profile/update_profile_full_request_entity.dart`
    - `UpdateProfileActivityTagInputEntity` now uses `enrichment` instead of `enrichments`
  - updated `lib/data/models/request/profile/update_profile_full_request.dart`
    - `UpdateProfileActivityTagInputRequest` now serializes `enrichment`
  - updated `lib/presentation/ui/profile/edit_profile/business/helpers/edit_profile_business_request_mapper.dart`
    - removed grouping into plural enrichments
    - `activityTagsFromBusinesses(...)` now maps one business to one `activityTag`
    - `activityTagInputFromTagEnrichment(...)` now emits singular `enrichment`
- Evidence:
  - runtime validation of `updateProfileFull` with payload `activityTags[].enrichment` on both `dev` and `sit` returns `MISSING_TOKEN`, not `GRAPHQL_VALIDATION_FAILED`
- Verification:
  - `dart format lib/domain/entities/request/profile/update_profile_full_request_entity.dart lib/data/models/request/profile/update_profile_full_request.dart lib/presentation/ui/profile/edit_profile/business/helpers/edit_profile_business_request_mapper.dart`
  - `fvm flutter analyze lib/domain/entities/request/profile/update_profile_full_request_entity.dart lib/data/models/request/profile/update_profile_full_request.dart lib/presentation/ui/profile/edit_profile/business/helpers/edit_profile_business_request_mapper.dart lib/presentation/ui/profile/edit_profile/edit_profile_cubit.dart lib/presentation/ui/profile/edit_profile/business/edit_profile_business_editor_cubit.dart lib/data/graphql_documents/profile_document.dart lib/data/datasources/profile/profile_remote_datasource.dart`
  - result: `No issues found!`
- Confidence: high
