# Edit Profile Activity Tags Duplicate Business Save Fix

- Time: 2026-05-06 11:36:00 +0700
- Task: ensure edited business data is preserved in the `updateProfileFull` payload when multiple businesses share the same `taxonomyCode`.
- Root cause:
  - `EditProfileBusinessRequestMapper.activityTagsFromActivitiesAndBusinesses(...)` was collapsing businesses into `Map<String, TagEnrichmentEntity>`
  - that kept only the first business for each `taxonomyCode`
  - when editing another business under the same activity, the save flow could still serialize the older business and drop the edited one from `activityTags`
- Change:
  - updated `lib/presentation/ui/profile/edit_profile/business/helpers/edit_profile_business_request_mapper.dart`
  - changed the mapper to group businesses as `Map<String, List<TagEnrichmentEntity>>`
  - each business now produces its own `UpdateProfileActivityTagInputEntity`
  - empty selected activities still keep a single `activityTag` with `enrichment: null`
- Verification:
  - `dart format lib/presentation/ui/profile/edit_profile/business/helpers/edit_profile_business_request_mapper.dart`
  - `fvm flutter analyze lib/presentation/ui/profile/edit_profile/business/helpers/edit_profile_business_request_mapper.dart lib/presentation/ui/profile/edit_profile/business/edit_profile_business_editor_cubit.dart lib/presentation/ui/profile/edit_profile/edit_profile_cubit.dart lib/domain/entities/request/profile/update_profile_full_request_entity.dart lib/data/models/request/profile/update_profile_full_request.dart`
  - result: `No issues found!`
- Confidence: high
