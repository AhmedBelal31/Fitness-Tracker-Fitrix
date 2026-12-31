---
trigger: model_decision
description: Dart and Flutter coding standards: naming, null safety, immutability, async safety, lifecycle/disposal, deprecations, and project Dart pattern conventions. Apply when writing or editing any Dart code.
---

# Flutter & Dart Rules

- **DART-01 (Effective Dart & Naming)**: Follow Effective Dart and `flutter_lints`. Use `UpperCamelCase` for types, `lowerCamelCase` for members/variables/functions, and `lowercase_with_underscores` for files/directories.
- **DART-02 (Null Safety)**: Write sound null-safe Dart. Avoid `!` unless a clear invariant proves non-null in the same scope. Avoid `dynamic` where a concrete type is known.
- **DART-03 (Error Handling & Logging)**: No empty `catch` blocks and no silent fallbacks or swallowed exceptions. Map errors explicitly and log with `Logger` — never `print()` or `debugPrint()`.
- **DART-04 (Immutability & `const`)**: Prefer `final` fields, `const` constructors, and immutable models/entities/states unless mutation is intentional and explicitly owned.
- **DART-05 (One Primary Class Per File)**: Keep one primary custom widget, painter, clipper, or class per file. Place feature UI sub-components under `presentation/widgets/`.
- **DART-06 (Post-Await Safety)**: Do not access `BuildContext` after an `await` without verifying `context.mounted`. In `Cubit`/`Bloc`, check `if (isClosed) return;` before calling `emit(...)`.
- **DART-07 (Resource Disposal)**: Every owned `TextEditingController`, `AnimationController`, `FocusNode`, `ScrollController`, `Timer`, `StreamSubscription`, and `CancelToken` must be disposed/cancelled in `State.dispose()` or `Cubit.close()`.
- **DART-08 (Pure `build()`)**: Keep `build()` declarative, deterministic, and free of side effects. Never trigger network calls, Hive I/O, timers, subscriptions, or Cubit initialization inside `build()`.
- **DART-09 (Async Ordering & Deduplication)**: Treat async calls as potentially out-of-order. Discard stale responses, avoid duplicate in-flight requests, and never blindly retry non-idempotent operations.
- **DART-10 (UI Isolate Budget)**: Offload heavy synchronous CPU work (large JSON parsing, big sorting/filtering) to `compute` / an isolate when workload measurements justify it.
- **DART-11 (Zero Deprecations)**: Do not use deprecated Flutter/Dart APIs in new or modified code (e.g., use `withValues(alpha: ...)` instead of `withOpacity(...)`).
- **DART-12 (Format & Analyze)**: Run `dart format` on every changed Dart file and keep `flutter analyze` free of new warnings or errors.
- **DART-13 (Secrets & Secure Storage)**: Never hardcode secrets, tokens, or server-only keys. Store sensitive credentials in `flutter_secure_storage` via `TokenManager`, never plaintext preferences/Hive. Never log PII or tokens.
- **DART-14 (Clean Imports)**: Remove unused imports immediately and keep imports organized (Dart SDK, package, relative).
