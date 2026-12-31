---
name: request-cancellation
description: Wire Dio CancelToken or GetConnect monotonic request-id stale guards into Fitrix Cubit/Blocs and repositories so in-flight GETs stop or are discarded on close, refresh, search, or filter changes while mutations stay protected. Use when implementing fetch/refresh/search/pagination or fixing stale-response bugs.
---

# Request Cancellation & Stale-Response Workflow (`Fitrix`)

Follow `.agents/rules/request_cancellation.md` (`CAN-01..07`).

## Procedure
1. **Inspect Client & Flow**: Determine whether the feature uses `ApiService` (Dio) or `ApiService` (GetConnect), and classify each call as a **GET/read** vs a **mutation** (POST/PUT/PATCH/DELETE).
2. **Write Failing Test First**: Create a fake repository/provider backed by `Completer`s:
   - Close the controller (`close()`) while a GET is pending → assert no `.obs` mutation or snackbar occurs when the `Completer` finishes (and Dio `CancelToken.isCancelled == true` when using Dio).
   - Start request #1, then superseding request #2, resolve #2 then #1 → assert request #1 does NOT overwrite request #2's state.
3. **Wire Scoped Cancellation / Stale Guard**:
   - **Dio**: Keep a controller-owned `CancelToken? _activeCancelToken;` (never static/shared). Cancel and replace it before starting a superseding GET, and cancel it in `close()`.
   - **GetConnect (`ApiService`)**: Maintain `int _requestId = 0;` in the controller. Capture `final requestId = ++_requestId;` before `await`; after `await`, return immediately if `isClosed || requestId != _requestId`. Increment `_requestId` in `close()`.
4. **Silent Ignore**: Cancelled/stale responses must NOT set error state, show snackbars, or write to cache.
5. **Protect Mutations (`CAN-06`)**: Do NOT cancel POST/PUT/PATCH/DELETE on screen exit; guard against duplicate submissions (`if (isSubmitting.value) return;`) and never auto-retry.
6. **Verify**:
   ```bash
   dart format --set-exit-if-changed <changed_files>
   flutter analyze
   flutter test <controller_test_path>
   ```

## Hard Stops
- Do not modify global timeouts or `AuthInterceptor` inside a feature task.
- Do not cancel non-idempotent mutations on exit.
- Do not share a `CancelToken` across different controllers or screens.

## Completion Checklist
- [ ] In-flight GET disposal test passes (no emit/snackbar after `onClose`)
- [ ] Superseding request discards stale response test passes
- [ ] Mutations guarded against double-submit and left uncancelled
- [ ] Format, analyze, and test output quoted
