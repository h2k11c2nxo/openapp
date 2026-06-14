# DriverPlus Flutter MVVM

DriverPlus uses a pragmatic MVVM structure without a Clean Architecture
`domain` or `usecase` layer.

## Structure

```text
lib/
  config/                 # Flavor, navigation and styles
  core/                   # Shared services, storage and MVVM primitives
    mvvm/
      base_state.dart
      base_view_model.dart
  data/
    datasources/          # Local and remote data access
    graphql_documents/    # GraphQL queries and mutations
  models/
    entities/             # Models consumed by views and view models
    request/              # API request DTOs
    response/             # API response DTOs
  repositories/           # Repository contracts and implementations
  presentation/
    ui/                   # Views, immutable states and view models by feature
    widgets/              # Shared widgets
```

The dependency flow is:

```text
View -> ViewModel -> Repository -> Datasource
```

`BaseViewModel` uses `flutter_bloc` as its state engine. A new screen should
contain a `*_page.dart`, `*_view_model.dart`, and `*_state.dart` file. View
models call repositories directly. Do not add a `domain` or `usecase` layer.

## Generate Code

```sh
dart run build_runner build --delete-conflicting-outputs
```

## Run

```sh
flutter run --flavor dev -t lib/main_dev.dart
flutter run --flavor sit -t lib/main_sit.dart
flutter run --flavor uat -t lib/main_uat.dart
flutter run --flavor prod -t lib/main_prod.dart
```
