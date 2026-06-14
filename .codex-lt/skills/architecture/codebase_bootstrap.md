# Codebase Bootstrap

## Mục tiêu
Giúp agent dựng một Flutter codebase mới theo skeleton của repo này để tái sử dụng cho dự án sau: giữ lại các pattern nền tảng đáng tin cậy, loại bỏ phần app-specific, và chốt thứ tự bootstrap đủ để feature team có thể phát triển tiếp.

## Đọc khi nào
- User yêu cầu tạo app Flutter mới, scaffold repo mới, package mới, hoặc module nền móng mới.
- Task là greenfield hoặc cần dựng lại foundation cho app Flutter hiện có.
- `Tech Lead` cần chốt architecture, stack, package tree, build surfaces và dependency rules trước khi `Coder` scaffold.

## Phạm vi coverage
Skill này không cố liệt kê mọi biến thể niche, nhưng cover gần như toàn bộ family kiến trúc Flutter thực chiến thường gặp:
- layered monolith
- feature-first modular monolith
- package-first modular monolith
- monorepo Flutter
- microapp / super-app shell
- clean architecture
- pragmatic layered architecture
- vertical slice / feature slice
- MVVM
- MVC / MVP
- BLoC / Cubit
- Riverpod / Notifier family
- Provider / ChangeNotifier / ValueNotifier
- Redux / Elm-style unidirectional data flow
- GetX-style all-in-one pattern
- offline-first / sync-heavy architecture
- package / plugin / SDK architecture

## Input tối thiểu cần khóa
- Loại dự án: app mobile / web / desktop / package / plugin / monorepo
- Platform và target runtime
- Product shape: CRUD-heavy, workflow-heavy, media-heavy, realtime, offline-first, design-system-heavy, super-app
- Nguồn đầu vào đang có: PRD, US, HLD, Figma, REST docs, GraphQL docs
- Constraint chính: deadline, team size, release cadence, codegen, localization, testing, CI/CD, scale dự kiến
- Team skill map: Bloc, Riverpod, package modularization, native platform work, backend ownership
- Reuse target: có repo mẫu/pattern sẵn hay không

## Cách nghĩ theo lớp quyết định
Không chọn "một architecture" rồi áp lên mọi thứ. Với Flutter phải khóa riêng 4 lớp:
1. `App composition`
   - một app/package tổ chức theo feature, layer, package hay monorepo
2. `Presentation orchestration`
   - Bloc/Cubit, Riverpod, ChangeNotifier, Redux, MVVM, GetX
3. `Domain/data boundary`
   - clean architecture, pragmatic layered, vertical slice, package API
4. `Build/runtime surfaces`
   - routing, DI, flavors, codegen, localization, testing, CI

## Flutter architecture families

### 1. Pragmatic layered monolith
- Structure:
  - `presentation`
  - `domain`
  - `data`
- Fit khi:
  - team nhỏ đến vừa
  - product CRUD/workflow rõ
  - cần delivery nhanh nhưng vẫn muốn boundary ổn
- Ưu:
  - dễ hiểu
  - onboarding nhanh
  - blast radius vừa phải
- Nhược:
  - scale lớn dễ thành app to một khối
  - feature ownership kém rõ nếu không feature-first

### 2. Clean architecture
- Structure:
  - entity / usecase / repository interface
  - datasource / model / repository impl
  - page / cubit/viewmodel
- Fit khi:
  - business rule nhiều
  - nhiều nguồn data
  - muốn testability và boundary chặt
- Ưu:
  - rõ dependency direction
  - hợp refactor dài hạn
- Nhược:
  - ceremony cao
  - dễ over-engineer cho MVP nhỏ

### 3. Feature-first modular monolith
- Structure:
  - `features/<feature>/presentation|domain|data`
  - shared core/common tách riêng
- Fit khi:
  - team product làm theo feature
  - nhiều màn/flow độc lập
  - muốn scale theo ownership
- Ưu:
  - dễ chia task
  - gần với vertical slice
- Nhược:
  - nếu thiếu shared rules thì duplicate code tăng

### 4. Package-first modular monolith
- Structure:
  - app shell
  - internal packages cho `core`, `design_system`, `feature_x`, `api_client`
- Fit khi:
  - cần boundary cứng
  - nhiều team
  - repo lớn
- Ưu:
  - dependency control tốt
  - build ownership rõ
- Nhược:
  - tool/build complexity cao hơn
  - local development nặng hơn

### 5. Monorepo Flutter
- Structure:
  - apps + packages + tooling cùng một repo
- Fit khi:
  - nhiều app chia sẻ packages
  - design system dùng chung
  - cần release orchestration
- Ưu:
  - reuse tốt
  - refactor xuyên package dễ
- Nhược:
  - CI phức tạp hơn
  - cần workspace discipline

### 6. Microapp / super-app shell
- Structure:
  - shell app + feature modules độc lập tương đối
- Fit khi:
  - nhiều domain lớn
  - release/ownership theo team
  - super-app navigation phức tạp
- Ưu:
  - ownership mạnh
  - scale team tốt
- Nhược:
  - integration cost cao
  - routing/state/auth boundary dễ rối

### 7. Vertical slice architecture
- Structure:
  - mỗi use case/flow đóng gói khá kín theo slice
- Fit khi:
  - task xoay quanh journey/use case rõ
  - muốn optimize delivery theo slice
- Ưu:
  - phù hợp feature delivery
  - giảm cross-layer hopping
- Nhược:
  - shared abstraction dễ bị đẩy muộn

### 8. MVVM
- Structure:
  - View
  - ViewModel
  - Model/service/repository
- Fit khi:
  - UI state dày
  - form-heavy hoặc design-heavy app
- Ưu:
  - hợp binding/derived UI state
  - reasoning theo screen dễ
- Nhược:
  - boundary domain có thể mờ nếu không kỷ luật

### 9. MVC / MVP
- Fit khi:
  - legacy
  - app nhỏ
  - team đã quen pattern cũ
- Ưu:
  - đơn giản
- Nhược:
  - ít fit với scale Flutter hiện đại hơn Bloc/Riverpod/Clean combos

## Presentation orchestration families

### Bloc / Cubit
- Fit khi:
  - flow state rõ
  - async orchestration, pagination, retry, form submit
  - team muốn explicit state transition
- Ưu:
  - predictable
  - review/debug dễ
- Nhược:
  - boilerplate hơn

## Evidence gốc trong repo hiện tại
- Bootstrap app: `lib/main*.dart`, `lib/start.dart`, `lib/config/flavors/flavors.dart`
- App shell và auth switch: `lib/presentation/ui/app/`
- Navigation: `lib/config/navigation/app_navigation.dart`
- DI: `lib/injection_container.dart`
- Base flow: `lib/presentation/common/pages/`, `lib/core/bloc/`, `lib/core/usecase/`
- Data/domain split: `lib/data/`, `lib/domain/`
- Tooling: `Makefile`, `pubspec.yaml`
### Riverpod / Notifier / AsyncNotifier
- Fit khi:
  - team quen reactive/provider graph
  - cần composition mạnh và test theo provider
- Ưu:
  - dependency graph rõ
  - granular rebuild tốt
- Nhược:
  - learning curve về provider lifecycle
  - over-compose nếu team chưa quen

## Mục tiêu đầu ra
Tạo ra một `Bootstrap Plan` đủ rõ để agent có thể:
1. dựng skeleton chạy được
2. regenerate toàn bộ surface generated
3. tách sạch phần reusable và phần product-specific
4. cài được feature đầu tiên mà không phá layer
### Provider / ChangeNotifier / ValueNotifier
- Fit khi:
  - app nhỏ đến vừa
  - state đơn giản
  - muốn nhẹ
- Ưu:
  - setup nhanh
- Nhược:
  - scale lớn dễ mờ event/state transition

## Reuse rules
### Keep
- Clean-ish dependency flow `presentation -> domain -> data`
- `BasePage`, `BaseCubit`, `BaseState` và error/message handling pattern
- `GetIt + Injectable`, `AutoRoute`, `EasyLocalization`
- Core service abstraction: storage, checker, notification, GraphQL service wrapper nếu dự án mới vẫn dùng GraphQL
- Folder taxonomy và vertical slice theo feature
### Redux / Elm-style
- Fit khi:
  - cần strict unidirectional data flow ở quy mô lớn
  - auditability cao
- Ưu:
  - explicit action/reducer flow
- Nhược:
  - ceremony lớn
  - ít fit cho đa số app Flutter product hiện nay

### GetX-style all-in-one
- Fit khi:
  - team đã có repo/legacy theo GetX
- Guardrail:
  - không chọn mới chỉ vì code ngắn
  - chỉ dùng khi reuse pattern hiện có đem lại lợi thế thật
### Adapt
- `start()` bootstrap sequence theo nhu cầu sản phẩm mới
- Flavor list, app name, bundle id, firebase config, endpoints
- `AppCubit`, `AuthGuard`, root routing state
- Base request/response wrapper, datasource strategy, local cache keys
- Widget library và design token theo branding mới

## Architecture selection matrix
### Drop hoặc regenerate
- File generated: `.g.dart`, `.freezed.dart`, `app_navigation.gr.dart`, `injection_container.config.dart`, `assets.gen.dart`
- Firebase file, endpoint thật, app id, logo, localization copy của sản phẩm cũ
- Feature module mang domain cũ nếu không có reuse justification rõ
- GraphQL document, root key, entity/model mapping không còn đúng business mới

### Lean MVP
- App composition: pragmatic layered hoặc feature-first nhẹ
- Presentation: Cubit hoặc Riverpod nhẹ, tránh nhiều abstraction
- Domain/data: pragmatic layered
- Khi dùng:
  - 1-3 dev
  - deadline gấp
  - product scope còn động
## Quy trình bootstrap khuyến nghị
1. Chốt loại starter:
   - `thin starter`: chỉ giữ app shell + core + tooling.
   - `productized starter`: giữ thêm auth flow, notification, cache, GraphQL adapter.
   - `vertical-slice starter`: dựng luôn một feature mẫu end-to-end để team copy pattern.
2. Lập `Reuse Matrix`:
   - `keep`: copy gần như nguyên trạng
   - `adapt`: copy nhưng phải đổi contract hoặc naming
   - `drop`: không mang sang
3. Dựng nền trước:
   - package name, app id, flavor entrypoint
   - `pubspec.yaml`, assets, localization seed
   - `start.dart`, DI, navigation, app shell
4. Dựng base architecture:
   - core error/result/usecase
   - base page/cubit/state
   - datasource/repository contract
   - service wrappers
5. Dựng feature mẫu đầu tiên:
   - 1 route
   - 1 cubit/state
   - 1 usecase
   - 1 repository interface + impl
   - 1 datasource
6. Chạy regenerate và verify trước khi nhân rộng.

### Standard product app
- App composition: feature-first modular monolith
- Presentation: Cubit hoặc Riverpod
- Domain/data: clean-lite hoặc pragmatic clean
- Khi dùng:
  - team product vừa
  - nhiều flow business
  - cần scale an toàn 6-18 tháng

### Enterprise multi-team app
- App composition: package-first modular monolith hoặc monorepo
- Presentation: Cubit hoặc Riverpod theo chuẩn chung
- Domain/data: clean architecture rõ
- Khi dùng:
  - nhiều team
  - nhiều app/package chia sẻ
  - release/ownership phức tạp

### Offline-first / sync-heavy app
- App composition: feature-first hoặc package-first
- Presentation: Cubit/Riverpod đều được
- Domain/data: repository + local cache + sync coordinator rõ
- Bắt buộc:
  - conflict strategy
  - retry queue
  - online/offline state model

### Design-system-heavy / form-heavy app
- App composition: feature-first
- Presentation: MVVM-like screen model hoặc Cubit with strong derived state
- Domain/data: pragmatic clean
- Trọng tâm:
  - derived UI state
  - reusable widget contract
  - design tokens / localization

### Package / plugin / SDK
- App composition: package-first
- Presentation: n-a hoặc sample app riêng
- Domain/data: API-first, adapter-first
- Bắt buộc:
  - public API boundary
  - semantic versioning discipline
  - example app

## Bootstrap workflow
1. Khóa `project frame`:
   - app/product type
   - team shape
   - release speed
2. Chọn `app composition` trước.
3. Chọn `presentation orchestration`.
4. Chọn `domain/data boundary`.
5. Chọn:
   - routing
   - DI
   - env/flavors
   - localization
   - codegen
   - testing baseline
6. Thiết kế `Bootstrap Package` tối thiểu:
   - stack decision
   - folder/package tree
   - dependency direction
   - naming rules
   - generated surfaces
   - first vertical slice
7. Tách rõ:
   - phải có ở day 1
   - nên có sớm nhưng có thể defer
   - chưa làm ngay
8. Nếu đã có repo/pattern gần giống, ưu tiên reuse pattern thay vì phát minh framework mới.
9. Handoff cho coder bằng danh sách file/folder cần scaffold và first slice cần chạy được.

## Day 1 foundations
- App/package entrypoint rõ
- Dependency direction rõ
- State/data/navigation pattern rõ
- DI strategy rõ
- Build/run/codegen path chạy được
- Một vertical slice mỏng chạy end-to-end
- Config/env tối thiểu
- Generated files policy
- Verify path

## Deferred foundations
- analytics abstraction sâu
- feature flags platform-wide
- advanced caching layers
- event bus toàn app
- plugin internal framework
- multi-package split nếu chưa chứng minh nhu cầu
## Thứ tự file/layer nên dựng
1. `pubspec.yaml` và rename package/import root.
2. `lib/main*.dart`, `lib/start.dart`, `lib/config/flavors/`.
3. `lib/injection_container.dart` và registration nền.
4. `lib/config/navigation/` + route root.
5. `lib/core/` và `lib/presentation/common/`.
6. `lib/domain/` rồi `lib/data/`.
7. `lib/presentation/ui/app/` và feature mẫu.
8. `assets/`, localization, scripts/checks.

## Guardrails
- Không copy nguyên feature cũ sang dự án mới nếu chưa map business vocabulary mới.
- Không mang secrets, endpoint, Firebase config, app id, analytics key từ sản phẩm cũ.
- Không sửa generated file bằng tay; luôn regenerate.
- Nếu dự án mới không dùng GraphQL, phải thay service boundary có chủ đích thay vì giữ `GraphQLServiceBase` như dead abstraction.
- Mọi text user-facing trong starter phải đi qua localization.
- Feature mới phải đi theo architecture đã chọn trong `Bootstrap Package`, không mặc định `BasePage`/`BaseCubit` nếu starter không dùng pattern đó.

## Decision checklist
- Dự án mới cần bao nhiêu flavor thật sự.
- Có cần auth shell ngay từ đầu không.
- Có giữ GraphQL hay chuyển REST/other.
- Có giữ local cache/Hive/SharedPreferences strategy không.
- Có giữ notification service abstraction không.
- Cần `thin starter` hay `vertical-slice starter`.

## Output template
```md
## Bootstrap Plan
### Starter type
- thin / productized / vertical-slice

### Reuse Matrix
| Surface | Decision | Why | Files |
|---|---|---|---|
| bootstrap | keep/adapt/drop | ... | ... |
| navigation | keep/adapt/drop | ... | ... |
| DI | keep/adapt/drop | ... | ... |
| core base classes | keep/adapt/drop | ... | ... |
| feature modules | keep/adapt/drop | ... | ... |
- Không cố cover "mọi architecture" bằng cách trộn nhiều pattern mâu thuẫn trong một app mới.
- Không chọn architecture vì nó nổi tiếng; chọn vì fit team, scope, runtime surface.
- Không tạo full enterprise framework nếu scope còn nhỏ hoặc chưa chứng minh nhu cầu.
- Không thêm thư viện chỉ vì "có thể sẽ cần".
- Không bootstrap mọi thứ cùng lúc; ưu tiên first slice chạy được.
- Không để architecture note tách rời implementation plan.
- Không bỏ qua verify path cho project mới.

### Build Order
1. ...
2. ...

### Non-goals
- ...

### Verify Path
- `fvm flutter pub get`
- `fvm dart run build_runner build -d`
- `fvm flutter analyze`
- localization/assets/codegen commands nếu có

### Risks
- ...
```

## Không được làm
- Không biến starter thành bản sao product cũ chỉ đổi tên app.
- Không bỏ qua `Reuse Matrix`; nếu không, repo mới sẽ dính domain debt từ project nguồn.
- Không dựng feature trước khi app shell, DI, navigation và verify path được khóa.
## Output ngắn khuyến nghị
- `Project frame`
- `Architecture family candidates`
- `Bootstrap decision`
- `Folder/package tree`
- `Dependency rules`
- `Day 1 foundations`
- `Deferred foundations`
- `First vertical slice`
- `Scaffold plan for coder`
- `Verify path`
