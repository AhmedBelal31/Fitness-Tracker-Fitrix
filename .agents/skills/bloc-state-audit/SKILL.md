---
name: bloc-state-audit
description: Staff-level flutter_bloc audit workflow for Fitrix Cubits, Blocs, States, BlocObserver, and UI listeners/selectors. Checks Equatable props, rebuild scoping, isClosed safety, disposal, duplicate/stale guards, and zero cross-Cubit coupling.
---

# BLoC / Cubit State Audit Workflow (`Fitrix`)

Audit feature state management against `.agents/rules/state_management.md` (`STATE-01..10`) and `.agents/rules/request_cancellation.md` (`CAN-01..07`).

## Checks
1. **State Immutability & `Equatable`**:
   - Every state class uses `final` fields, extends `Equatable`, and includes **every** rendered field in `props` (missing fields silently suppress rebuilds).
   - Distinct `initial`, `loading`, `empty`, `success`, and `error` states are modeled explicitly.
   - `Either<Failure, T>` is folded in the Cubit/Bloc and never stored inside UI state.
2. **Rebuild & Side-Effect Scoping**:
   ```bash
   grep -rnE "BlocBuilder<|BlocConsumer<" lib/features/<feature> || true
   ```
   - Use `BlocSelector` for single-field slices and `buildWhen`/`listenWhen` for multi-field widgets.
   - Side effects (snackbars via `SnackBarManager`, navigation, dialogs) live strictly inside `BlocListener`, never inside `builder`.
   - Never wrap an entire `Scaffold` in an unfiltered `BlocBuilder`.
3. **Async Lifecycle & Guards**:
   - Every `emit(...)` after an `await` is preceded by `if (isClosed) return;`.
   - Repeatable GETs use per-Cubit `CancelToken` and/or monotonic `_requestId`.
   - Mutations guard double-submit (`if (state.isSubmitting) return;`).
   - `close()` cancels owned `CancelToken`s, `Timer`s, and `StreamSubscription`s.
4. **Isolation & `BlocObserver`**:
   - Zero unrelated Cubit references inside Cubits (`ARCH-08`).
   - Zero `BuildContext` held inside Cubit/Bloc fields or methods.
   - Verify `BlocObserver` logs state transitions without printing PII/tokens and is gated cleanly in release builds.

## Deliverable Format
- **Findings Table**: `File:Line | Severity | Rule ID | Issue | Fix`
- **State Test Coverage**: success / error / empty / stale / duplicate / close-in-flight
