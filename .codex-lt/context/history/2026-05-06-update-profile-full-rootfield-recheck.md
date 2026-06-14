# Update Profile Full RootField Recheck

- Time: 2026-05-06 09:25:00 +0700
- Task: re-verify the live GraphQL contract for `updateProfileFull` after a follow-up user report that the schema had changed again.
- Evidence:
  - introspection against both `dev` and `sit` still shows:
    - mutation `updateProfileFull(input: UpdateProfileFullInput!)`
    - return type `ProfileFullResponse`
    - possible types `ProfileFullOutput` and `ErrorResponse`
    - `ProfileFullOutput.data` remains scalar `JSON`
  - validating the current repo mutation document on both environments returns `ErrorResponse` with `MISSING_TOKEN`, not `GRAPHQL_VALIDATION_FAILED`
- Code impact:
  - no additional code patch needed
  - current repo state remains correct:
    - `lib/data/graphql_documents/profile_document.dart`
    - `lib/data/datasources/profile/profile_remote_datasource.dart`
- Confidence: high
