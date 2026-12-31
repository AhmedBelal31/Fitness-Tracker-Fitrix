---
name: api-integration
description: Add or update a backend API endpoint in Fitrix using ApiEndpoints, ApiService (Dio), plain Dart models, Repository returning Either<Failure, T>, safe error/HTML sanitization, localized snackbars, and fake-provider tests. Use when integrating or changing an API call.
---

# API Integration Workflow (`Fitrix`)

Follow `.agents/rules/repository_api.md` (`API-01..08`).

## Flow

```mermaid
flowchart LR
    K["Confirm Contract"] --> E["ApiEndpoints"] --> P["ApiService (Dio)"] --> M["Plain Dart Model"] --> R["Repository -> Either<Failure, T>"] --> C["Controller .when(...)"] --> T["Unit Tests"]
```

## Steps
1. **Confirm Contract**: Verify HTTP method, path, auth requirement, headers, query/body parameters, success shape, and error shapes (401, 422, 429, 503, `success: false`). If anything is unclear, ask the user — never guess payloads (`SYS-05`).
2. **Register Endpoint**: Add named constant(s) in `lib/core/networking/api_constants.dart` (`ApiEndpoints`). If caching is required, define source of truth, TTL, and logout invalidation, and add keys to `HiveService / AppPrefs keys` + `logout cache-clear routine`.
3. **Provider Method**:
   - Extend `ApiService` (`lib/features/<feature>/data/data_sources/cic_provider.dart`) for GetConnect providers, or use `ApiService (lib/core/networking/dio_helper.dart)` (`lib/core/network/authenticated_dio_factory.dart`) where Dio is used.
   - HTTP call only — no JSON business parsing, no snackbars, no duplicated auth header injection (`API-02`).
4. **Model**: Create plain Dart class in `lib/app/data/models/` with `factory Model.fromJson(Map<String, dynamic> json)` and `toJson()`. Nullable fields use `?` with defensive type checks. No Freezed / `build_runner`.
5. **Repository (new/refactored)**:
   - Interface + Impl under `lib/features/<feature>/repositories/` returning `Future<Either<Failure, T>>`.
   - Decode JSON and instantiate models inside the repository; split into parser/error-mapper files if exceeding ~150 lines (see `lib/features/login/repositories/`).
   - Map `connectionError` → `NetworkFailure`, `429` → `RateLimitFailure` (with clamped `Retry-After`), `503`/errors → `ServerFailure` (after rejecting HTML `<html`/`<!DOCTYPE` and raw technical text).
   - Wrap in `try / catch (e, stack)`: log with `logger.e(...)` (no tokens/passwords/PII) and return `Left(ServerFailure(...)) via RepositoryHelper`.
   - Never throw or return raw `Response` to controllers.
6. **Controller**:
   - Use `result.when(success: ..., failure: ...)` (separate from UI state enum/`RxStatus`).
   - Do not duplicate 401 logout handling if `ApiService`/`AuthInterceptor` already handles it.
   - Check `isClosed` after `await`; guard stale responses (`CAN-01..05`) and double-submit on mutations (`CAN-06`).
   - Show friendly localized messages via `lib/core/methods/lib/core/helpers/snackbar_manager.dart` (`showErrorSnackBar`, `showFailureSnackBar`, `showSuccessSnackBar`).
7. **Tests**: Write unit tests with a fake provider exercising: success, empty body, malformed JSON, `success: false`, HTML error body, `connectionError`/`NetworkFailure`, `ServerFailure` (422/503), `429` rate limit (if applicable), and thrown exception fallback.

## Hard Stops
- Unknown backend contract: stop and ask.
- Do not modify `ApiService`, `AuthInterceptor`, or `TokenManager` during a routine feature endpoint task.
- Never log tokens, passwords, or PII (`API-08`).
- Never auto-retry POST/PUT/PATCH/DELETE (`API-07`).

## Completion Checklist
- [ ] Contract confirmed; endpoint registered in `ApiEndpoints`
- [ ] Repository returns `Future<Either<Failure, T>>` with safe HTML/error sanitization
- [ ] Zero raw HTTP/JSON/exception handling in controller (new/refactored)
- [ ] Errors shown via `lib/core/helpers/snackbar_manager.dart` with AR+EN `S.of(context) keys`
- [ ] Unit tests cover success and all failure paths; `flutter analyze` & `flutter test` quoted
