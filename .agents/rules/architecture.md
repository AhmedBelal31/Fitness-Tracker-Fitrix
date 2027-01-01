---
trigger: model_decision
description: Clean Architecture layer boundaries, folder structure, get_it DI modules, routing, core services, enums, and Fitrix architecture rules. Apply when creating or moving files, wiring DI/routes, adding repositories, or touching lib/core/.
---

# Architecture Rules (Clean Architecture + BLoC + get_it)

- **ARCH-01 (Dependency Flow)**:
  `Presentation (Screens / Widgets / Cubit-Bloc) → Domain (Entities / UseCases / Repo Interfaces) → Data (Models / DataSources / Repo Impls)`.
  - Domain MUST have zero Flutter UI, Dio, or Hive imports (pure Dart business contracts).
  - Presentation MUST NOT import DataSources, raw Dio `Response`, or Hive boxes directly.
  - Data implements Domain repository interfaces and maps Models → Entities (or shared DTOs only where explicitly documented in the spec).

- **ARCH-02 (Project Layout)**:
  ```text
  lib/
  ├── core/
  │   ├── common_ui/widgets/  ← App-wide shared widgets
  │   ├── di/
  │   │   ├── get_it.dart     ← setupServiceLocator()
  │   │   └── modules/        ← One file per feature/area
  │   ├── enums/              ← App-wide enums
  │   ├── helpers/            ← AppPrefs, RepositoryHelper, SnackBarManager, spacing, regex
  │   ├── networking/         ← ApiService (Dio), ApiEndpoints, AuthInterceptor, TokenManager, error/
  │   ├── routing/            ← AppRouter, Routes, NavigationHelper, page_transitions
  │   ├── services/           ← HiveService, SignalRService, SoundService
  │   └── theming/            ← ColorsManager, TextStyles, AppTheme, DarkThemeVariant, ThemeCubit
  ├── features/{feature}/
  │   ├── data/
  │   │   ├── data_sources/   ← Remote / Local data sources (HTTP / Hive only)
  │   │   ├── models/         ← Plain Dart models (fromJson / toJson)
  │   │   └── repos/          ← Repository implementations (extending RepositoryHelper)
  │   ├── domain/
  │   │   ├── entities/       ← Pure Dart domain entities (when distinct from models)
  │   │   ├── repos/          ← Abstract repository contracts
  │   │   └── usecases/       ← Focused single-responsibility use cases (optional for simple CRUD)
  │   └── presentation/
  │       ├── manager/ or cubit/ ← Cubit / Bloc + State classes (Equatable)
  │       ├── screens/        ← Page/Screen widgets
  │       └── widgets/        ← Dedicated custom widgets, clippers, painters
  ├── generated/              ← Generated intl & assets (never hand-edit)
  └── l10n/                   ← intl_en.arb, intl_ar.arb
  ```

- **ARCH-03 (`get_it` Modular DI)**: Register each feature's dependencies in `lib/core/di/modules/<feature>_module.dart` using `di` (`GetIt.instance`) in order: `DataSource → Repository → UseCase → Cubit/Bloc`.
  - Use `registerLazySingleton` for stateless DataSources, Repositories, UseCases, and app-wide Services.
  - Use `registerFactory` for feature `Cubit`/`Bloc` instances whose lifecycle belongs to a route/screen.
  - Never call `GetIt.instance` inside widgets or business logic; inject dependencies via constructors and provide Cubits with `BlocProvider`.

- **ARCH-04 (App-Wide Singletons)**: Register core services (`ApiService`, `TokenManager`, `AppPrefs`, `HiveService`, `SignalRService`, `NotificationService`, `SoundService`) once in `lib/core/di/modules/core_module.dart`. Prefer constructor injection over `MyService.instance` static accessors in refactored code so services stay testable.

- **ARCH-05 (UI Purity)**: Screens and widgets must contain ZERO business logic, API calls, validation rules, collection queries, or data transformations. Delegate to Cubit/Bloc methods and state getters.

- **ARCH-06 (Data Boundary)**: Cubits/Blocs never perform raw Dio HTTP calls, JSON decoding, or direct Hive box reads. Repositories return `Future<Either<Failure, T>>` and NEVER throw exceptions to presentation.

- **ARCH-07 (Routing)**: Register route names in `lib/core/routing/routes.dart` (`Routes`) and route builders in `lib/core/routing/app_router.dart` (`AppRouter`). Provide route-scoped `BlocProvider(create: (_) => di<MyCubit>())` at the route boundary. Prefer `NavigationHelper` / named routes over scattered raw `MaterialPageRoute`.

- **ARCH-08 (No Cross-Cubit Coupling)**: Cubits/Blocs MUST NOT directly depend on or call unrelated Cubits. Coordinate cross-feature events through shared domain services, repositories, streams, or route callbacks.

- **ARCH-09 (Enum Separation)**: Domain or feature state enums live in dedicated files under `core/enums/` or `features/<feature>/domain/enums/`.

- **ARCH-10 (Shared Code)**: Reusable code used in 2+ features belongs in `lib/core/`. Search `lib/core/` before writing any new helper, extension, or widget.

- **ARCH-11 (Stack Discipline)**: Do not mix in GetX, Riverpod, or Provider alongside `flutter_bloc` + `get_it`. Use plain Dart models (`fromJson`/`toJson`) unless the feature already uses a generator.
