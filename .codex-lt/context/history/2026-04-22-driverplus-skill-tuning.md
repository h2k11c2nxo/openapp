# DriverPlus Skill Tuning

- Date: 2026-04-22
- Time: 2026-04-22 15:18:16 +0700
- Trigger: user asked to read the whole project and tune the skill system for this repo
- Change type: context / skill / baseline
- Files touched:
  - `.codex/context/shared/agent_activity_status.md`
  - `.codex/context/history/2026-04-22-driverplus-skill-tuning.md`
  - `.codex/skills/analysis/analyze_code.md`
  - `.codex/skills/architecture/bootstrap_flavors.md`
  - `.codex/skills/architecture/routing_di_codegen.md`
  - `.codex/skills/architecture/graphql_pattern.md`
  - `.codex/skills/architecture/state_flow_patterns.md`
  - `.codex/skills/implementation/app_validation_patterns.md`
  - `.codex/skills/implementation/localization.md`
  - `.codex/skills/implementation/reusability_widget_skill.md`
  - `.codex/skills/quality/validator.md`

## Baseline
- Repo theo layered Flutter architecture: `presentation -> domain -> data -> core`.
- State management thực tế là `flutter_bloc` với `BasePage` + `BaseCubit`.
- Routing dùng `auto_route`; DI dùng `get_it` + `injectable`; phần generated gồm route, DI, freezed, json, asset, localization.
- Bootstrap flow thật: `main*.dart -> F.appFlavor -> start() -> EasyLocalization -> AppCubit/App`.
- Có 2 GraphQL client: `SsoGraphql` cho auth/profile và `ApiGraphql` cho business domain.
- `GraphQLServiceBase` bắt buộc `rootField`, có refresh token/retry, và logout qua `GlobalEvent`.
- Repo có local cache thật cho `myProfile` và `fullProfile`; không được phân tích flow chỉ theo remote path.
- Validation và localization còn debt cũ, nên skill phải hướng agent tránh lặp debt.

## Reason
- Nhiều skill đã có khung tốt nhưng vẫn còn nghiêng về template đa dự án.
- Repo này có đủ invariant riêng để chuyển thành guidance ổn định, giảm trace lặp lại ở các turn sau.

## Expected effect
- Agent sau có thể detect đúng bootstrap, route/DI/codegen impact, GraphQL parse path, state flow, validation split, localization workflow và widget extraction pattern của DriverPlus nhanh hơn.
- Giảm lỗi do dùng guidance generic trên codebase có `BasePage`, `BaseCubit`, dual GraphQL client, local profile cache và refresh/event flow.

## Evidence anchors
- Bootstrap: `lib/start.dart`, `lib/config/flavors/flavors.dart`
- Route/DI: `lib/config/navigation/app_navigation.dart`, `lib/injection_container.dart`, `lib/core/storage/app_preferences.dart`
- State/UI shell: `lib/presentation/common/pages/base_page.dart`, `lib/core/bloc/base_cubit.dart`
- Events/cache: `lib/core/events/global_event.dart`, `lib/data/datasources/my_profile/my_profile_local_datasource.dart`
- GraphQL: `lib/core/services/graphql_service/graphql_service_base.dart`, `lib/data/graphql_root_keys/graphql_root_keys.dart`
- Validation/localization: `lib/core/utils/validators.dart`, `tool/check_vietnamese.dart`, `lib/generated/locale_keys.gen.dart`

## Verify
- Read updated skill files for repo-specific facts, guardrails, and command guidance.
- Ensure no generated/source rule is contradicted by the new skill wording.
