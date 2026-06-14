# Taxonomy Children RootField Check

- Time: 2026-05-05 10:45:00 +0700
- Task: verify the live GraphQL contract for `taxonomyChildren` and update the project only if the schema changed.
- Evidence:
  - introspection against `dev` and `sit` confirms query field `taxonomyChildren(parentId: Int!)`
  - return type is union `TaxonomyChildrenResponse`
  - success type is `TaxonomyChildrenOutput`
  - `TaxonomyChildrenOutput.data` is `List<TaxonomyNodeData>`
  - runtime validation using the current repo document returns a valid `ErrorResponse` (`TAXONOMY_NOT_FOUND` for `parentId: 0`) instead of a GraphQL validation error, so the document shape is accepted by the server
- Code impact:
  - no code patch needed
  - current document and datasource remain valid:
    - `lib/data/graphql_documents/config_document.dart`
    - `lib/data/datasources/config/config_remote_datasource.dart`
    - `lib/data/graphql_root_keys/graphql_root_keys.dart`
- Confidence: high
