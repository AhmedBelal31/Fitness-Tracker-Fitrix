---
trigger: model_decision
description: flutter_bloc Cubit/Bloc, Equatable states, BlocBuilder/BlocSelector/BlocListener rebuild scoping, isClosed safety, and lifecycle rules. Apply when creating or editing a Cubit, Bloc, State, or reactive Flutter widget.
---

# State Management Rules (`flutter_bloc`)

- **STATE-01 (`Cubit` vs `Bloc`)**: Use `Cubit` for straightforward state transitions and async CRUD flows; use `Bloc` when event transformation (debounce, throttle, `droppable`, `restartable`) or complex event auditing adds clear value. Inject repositories/use cases via the constructor.

- **STATE-02 (Immutable `Equatable` States)**: Represent state with immutable `final` fields (or dedicated subclasses) extending `Equatable` with accurate `props`. Model `initial`, `loading`, `success`, `empty`, and `error` states explicitly.

- **STATE-03 (Data Result vs UI State)**: Keep `Either<Failure, T>` (repository return type) separate from UI state classes. Fold the `Either` inside the Cubit/Bloc into explicit UI state fields (e.g., `status`, `items`, `errorMessage`, `fieldErrors`).

- **STATE-04 (Minimal Rebuild Scope)**:
  - Use `BlocSelector<C, S, T>` when a widget depends on a single slice of state.
  - Use `buildWhen` on `BlocBuilder` and `listenWhen` on `BlocListener` when wrapping multiple fields.
  - NEVER wrap an entire `Scaffold` in an unfiltered `BlocBuilder` when only one subsection changes.
  - Use `BlocListener` for one-off side effects (snackbars, navigation, dialogs) — never inside `builder`.

- **STATE-05 (`setState` Scope)**: Use `setState` only for ephemeral local UI state (animation toggle, password obscure flag, local focus/page controller index) — never for business or API data.

- **STATE-06 (Consuming `Either<Failure, T>`)**: Handle repository responses with `.fold((failure) => ..., (data) => ...)`. Map `ServerFailureWithFields` cleanly to field-level validation errors in state, and show user-friendly feedback via `SnackBarManager`.

- **STATE-07 (No Cross-Cubit Coupling)**: Do not pass or look up unrelated Cubits inside a Cubit. Coordinate through shared services/repositories or UI `BlocListener` callbacks.

- **STATE-08 (Post-Await Disposal Safety)**: ALWAYS check `if (isClosed) return;` after every `await` inside a `Cubit`/`Bloc` before calling `emit(...)`. In `StatefulWidget` callbacks after `await`, check `if (!context.mounted) return;`.

- **STATE-09 (Duplicate & Stale Guards)**:
  - Guard mutating actions against double submission (`if (state.isSubmitting) return;`).
  - Guard repeatable GETs/searches/pagination against out-of-order stale responses using a monotonic request ID and/or a per-Cubit `CancelToken` (see `request_cancellation.md`).

- **STATE-10 (Resource Disposal)**: Cancel owned `CancelToken`s, `StreamSubscription`s, and `Timer`s inside `Cubit.close()`. Dispose owned `TextEditingController`, `FocusNode`, `ScrollController`, and `AnimationController` inside `State.dispose()`.
