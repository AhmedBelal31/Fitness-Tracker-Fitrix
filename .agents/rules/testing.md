---
trigger: model_decision
description: Unit, repository, Cubit/Bloc, and widget testing rules using plain Dart fakes, Completer, GetIt setup/teardown, regression tests, and characterization tests. Apply when creating, modifying, or running tests or before refactoring untested code.
---

# Testing Rules

- **TEST-01 (Mandatory Scope)**: All NEW features, explicit refactors, and meaningful bug fixes MUST include tests covering behavior and observable outcomes (risk-first). Do not test trivial getters, private details, or framework internals.
- **TEST-02 (Characterization Before Refactor)**: Before modifying logic in an untested existing unit, write characterization tests that pass on current behavior; run them before and after the change.
- **TEST-03 (Regression Tests)**: Every bug fix gets a regression test that fails without the fix and passes with it.
- **TEST-04 (Test Levels)**:
  - **Unit**: repositories (parsing, error mapping, `ServerFailureWithFields`, cancellation), use cases, validators, Cubits/Blocs (state transitions, validation, duplicate/stale/disposal guards), services.
  - **Widget**: screens, dialogs, bottom sheets (loading/`Skeletonizer`, empty, error, success, key interactions, RTL/LTR, long-text overflow).
  - **Integration**: critical end-to-end journeys when warranted.
- **TEST-05 (Plain Dart Fakes)**: Prefer simple in-file or shared helper fakes (e.g., `class _FakeXRepository implements XRepository`) with `Completer` to control async timing. Do NOT add `mocktail`/`mockito` or code-gen mocks without explicit approval (`SYS-06`).
- **TEST-06 (Mirror `lib/` Structure)**: Place tests under `test/core/...`, `test/features/<feature>/...`, and shared fakes/helpers under `test/helpers/`. Name files `<unit>_test.dart`.
- **TEST-07 (DI & Test Hygiene)**: Reset `di` (`GetIt.instance.reset()`) in `tearDown` whenever a test touches `get_it`, close every `Cubit`/`Bloc` created in tests (`addTearDown(cubit.close)`), and pump widget tests inside a localized `MaterialApp` + `ScreenUtilInit`.
- **TEST-08 (Determinism)**: No real network calls, wall clock dependencies, SignalR sockets, or unseeded randomness; inject or fake them.
- **TEST-09 (Behavior Names)**: Name tests after observable behavior (e.g., `emits error state when repository returns ServerFailure`).
- **TEST-10 (Completion Gate)**: A task is not done until relevant tests pass and at least one failure path per tested behavior is exercised.
