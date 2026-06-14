# Taxonomy Children Description Wireup

- Time: 2026-05-05 10:50:00 +0700
- Problem: màn chọn lĩnh vực hoạt động đang hiển thị mô tả bằng localization heuristic theo tên/code, thay vì dùng `description` thật từ taxonomy.
- Decision: mở rộng `taxonomyChildren` query/model/entity để mang `description`, rồi bind `option.description` trực tiếp ở `MyProfileActivitySelectionPage`.
- Scope:
  - `lib/data/graphql_documents/config_document.dart`
  - `lib/data/models/response/config/taxonomy_node_response.dart`
  - `lib/data/models/response/config/taxonomy_node_response.g.dart`
  - `lib/domain/entities/response/config/taxonomy_node_entity.dart`
  - `lib/presentation/ui/profile/my_profile/my_profile_activity_selection_page.dart`
- Non-goals:
  - không mở rộng full taxonomy shape khác ngoài `description`
  - không đổi localization key cũ ngoài việc bỏ dùng nó ở màn này
- Verify:
  - `dart format lib/domain/entities/response/config/taxonomy_node_entity.dart lib/data/models/response/config/taxonomy_node_response.dart lib/data/graphql_documents/config_document.dart lib/presentation/ui/profile/my_profile/my_profile_activity_selection_page.dart`
  - `fvm dart run build_runner build -d --build-filter="lib/data/models/response/config/taxonomy_node_response.g.dart"`
  - `fvm flutter analyze lib/domain/entities/response/config/taxonomy_node_entity.dart lib/data/models/response/config/taxonomy_node_response.dart lib/data/graphql_documents/config_document.dart lib/data/datasources/config/config_remote_datasource.dart lib/presentation/ui/profile/my_profile/my_profile_activity_selection_page.dart`
- Confidence: high
