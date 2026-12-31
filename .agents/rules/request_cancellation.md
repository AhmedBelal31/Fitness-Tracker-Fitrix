---
trigger: model_decision
description: Request cancellation (Dio CancelToken), stale-response request-id guards, disposal safety, and mutation protection. Apply when adding or updating API calls, refresh/search/filter logic, or async Cubit/Bloc flows.
---

# Request Cancellation & Async Ordering Rules

- **CAN-01 (Per-Cubit / Per-Request `CancelToken` Scope)**: Screen-scoped GET requests pass a Cubit-owned or request-owned `CancelToken`. **NEVER** share a static global `CancelToken` across repositories or screens (the legacy `CancellableRepo` static token is an anti-pattern to eliminate in `SPEC-00`).
- **CAN-02 (Monotonic Request-ID Guard)**: For repeatable GETs (search, filter, tabs, pagination), also guard out-of-order responses with a monotonic counter (`int _requestId = 0; final id = ++_requestId;`) and discard results when `id != _requestId`.
- **CAN-03 (Cancel / Invalidate on Lifecycle & Supersede)**: Cancel active `CancelToken`s (and increment `_requestId`) inside `Cubit.close()` and before starting a superseding refresh, search, or filter request.
- **CAN-04 (Silent Ignore)**: Cancelled (`DioExceptionType.cancel`) or stale responses are ignored silently: no error state, no snackbar, and no cache write.
- **CAN-05 (No Post-Close State Updates)**: Always check `if (isClosed) return;` after every `await` inside a Cubit/Bloc before calling `emit(...)` or emitting navigation/snackbar side effects.
- **CAN-06 (Mutation Protection)**: Non-idempotent mutations (`POST`/`PUT`/`PATCH`/`DELETE`) are NOT cancelled on screen exit, MUST be guarded against double submission (e.g., `if (state.isSubmitting) return;`), and are NEVER auto-retried (`API-07`).
- **CAN-07 (Tests Required)**: Test disposal while a request is in flight (using `Completer`), superseding request discarding a stale response, and double-submit prevention on mutations.
