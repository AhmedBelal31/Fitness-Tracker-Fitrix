---
trigger: model_decision
description: ApiService (Dio), AuthInterceptor, TokenManager, RepositoryHelper, Either<Failure, T>, plain Dart models, SnackBarManager, caching, and logging rules. Apply when adding or editing endpoints, data sources, repositories, models, or error handling.
---

# Repository, API & Error Handling Rules

- **API-01 (Data Sources & `ApiService`)**: All HTTP calls go through `ApiService` (`lib/core/networking/dio_helper.dart`) inside feature `data/data_sources/`. Keep one remote data source per domain area with HTTP calls only and zero business logic or UI imports.

- **API-02 (Centralized Auth & Network Handling)**: Auth token injection, refresh, single-flight 401 retry/logout, and headers live centrally in `AuthInterceptor` (`lib/core/networking/auth_interceptor.dart`) and `TokenManager` (`lib/core/networking/token_manager.dart`). Never duplicate `Authorization` header injection in individual data sources. Keep network timeouts realistic (e.g., 15–30s connect/receive, longer only for explicit file uploads).

- **API-03 (Endpoints & Storage Constants)**: Register all API paths in `ApiEndpoints` (`lib/core/networking/api_constants.dart`). Never hardcode URLs or hub paths inside services or data sources (e.g., move SignalR hub URL to `ApiEndpoints`). Confirm backend contracts (path, method, params, response/error JSON) before coding; never guess payloads.

- **API-04 (Typed `Either<Failure, T>` via `RepositoryHelper`)**:
  - Repositories extend/use `RepositoryHelper` (`lib/core/helpers/repository_helper.dart`) and return `Future<Either<Failure, T>>`.
  - Map `DioException` and validation errors (`ErrorResponseModel`) to `ServerFailure` / `ServerFailureWithFields` cleanly.
  - Repositories NEVER throw raw exceptions or return raw Dio `Response` objects to Cubits/Blocs.
  - Handle `DioExceptionType.cancel` explicitly so cancelled requests are not surfaced as user-facing error snackbars.

- **API-05 (Plain Dart Models & Safe Parsing)**: Use plain Dart classes with `factory Model.fromJson(Map<String, dynamic> json)` and `toJson()`. Guard nullable fields with `?` and safe defaults/checks. Reject unexpected non-Map/HTML bodies defensively instead of casting blindly (`as String` on untrusted JSON).

- **API-06 (Friendly Localized Error Feedback)**: Show user-facing feedback ONLY through `SnackBarManager` (`lib/core/helpers/snackbar_manager.dart`) using theme tokens (`ColorsManager`) — never raw `ScaffoldMessenger.of(context).showSnackBar` scattered across screens, and never expose raw exceptions, stack traces, status codes, JSON keys, or HTML to users.

- **API-07 (Mutations & Caching)**: Never auto-retry non-idempotent mutations (`POST`/`PUT`/`PATCH`/`DELETE`). Before caching API data in Hive or `AppPrefs`, define source of truth, TTL, and logout invalidation strategy (`offline_cache_resilience.md`).

- **API-08 (Logging & PII Hygiene)**: Never use `print()` or `debugPrint()`. Use `Logger` (package `logger`) wrapped in a shared logger helper. Disable verbose body logging in release builds (`kDebugMode` only). Never log access/refresh tokens, passwords, private keys, or unnecessary PII (names, emails, phone numbers).
