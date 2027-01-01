---
name: dio-networking-audit
description: Production Staff-level audit for Fitrix's Dio networking stack (ApiService, AuthInterceptor, TokenManager, CancellableRepo, RepositoryHelper). Checks single-flight 401 refresh, retry loops, timeouts, per-Cubit CancelToken, error/HTML sanitization, and debug-only logging.
---

# Dio Networking & Auth Interceptor Audit (`Fitrix`)

Audit `lib/core/networking/`, `lib/core/helpers/repository_helper.dart`, and feature data sources against `.agents/rules/repository_api.md` (`API-*`) and `.agents/rules/request_cancellation.md` (`CAN-*`).

## Checks
1. **`AuthInterceptor` Single-Flight 401 Refresh**:
   - Verify concurrent 401 responses queue behind a **single** refresh call (no refresh stampede).
   - Verify refresh requests themselves bypass token attachment and 401 interception (no infinite loop).
   - Verify login/register/refresh/logout endpoints are handled explicitly.
   - Verify failed refresh clears tokens cleanly via `TokenManager` and routes to auth once (no duplicate navigations).
   - Verify queued waiters are always resolved/rejected in `try / finally` so no request hangs forever.
2. **Timeouts & Status Handling (`ApiService`)**:
   - Confirm `connectTimeout`, `sendTimeout`, and `receiveTimeout` are realistic (15–30s default; longer only for explicit media uploads).
   - Confirm `validateStatus` matches `RepositoryHelper` expectations (no silent 4xx swallowed as 200 success).
   - Confirm zero auto-retry on non-idempotent mutations (`POST`/`PUT`/`PATCH`/`DELETE`).
3. **Cancellation Hygiene**:
   ```bash
   grep -rnE "static\s+CancelToken|CancellableRepo" lib/ || true
   ```
   - Zero static/shared `CancelToken`s across screens or repositories.
   - Every screen GET accepts an optional `CancelToken? cancelToken`.
   - `DioExceptionType.cancel` is returned distinctly and ignored silently (never shown as an error snackbar).
4. **Payload Validation & Logging Security**:
   - Verify `PrettyDioLogger` is strictly gated by `enabled: kDebugMode` (never logs headers/bodies in release).
   - Verify zero access/refresh tokens logged in `AuthInterceptor`, `TokenManager`, or `AppLogger`.
   - Verify non-JSON / HTML / 5xx error bodies are sanitized before mapping to `ServerFailure`.
5. **Commented-Out / Dead Code**:
   - Flag large commented-out legacy implementations (e.g., old `AuthInterceptor` blocks) for removal in `SPEC-00`.

## Deliverable Format
- **Findings Table**: `File:Line | Severity | Rule ID | Risk | Fix`
- **Test Gaps**: missing interceptor queue, 401 failure, timeout, and cancel tests
