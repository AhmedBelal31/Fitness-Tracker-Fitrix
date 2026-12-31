---
name: testing
description: Write deterministic unit, repository, controller, service, and widget tests for Fitrix using plain Dart fakes, Completer async control, Get.testMode, AR/EN translation setup, RTL/LTR overflow checks, and regression/characterization testing. Use when adding tests or before refactoring untested logic.
---

# Testing Workflow (`Fitrix`)

Follow `.agents/rules/testing.md` (`TEST-01..10`). Reference examples: `test/features/change_password/` and `test/helpers/in_memory_storage_helpers.dart`.

## Steps
1. **List & Rank Behaviors**: Prioritize auth/session, payments/fees, form submissions/mutations, then read/display flows. Include success, empty, malformed data, every `Failure` variant, stale/duplicate requests, and disposal while in flight.
2. **Choose Test Level**:
   - **Repository / Parser / Validator**: unit test with fake provider returning crafted `Response` / throwing exceptions.
   - **Controller**: unit test with fake repository (`class _FakeXRepository implements XRepository`) using `Completer<Either<Failure, T>>` for timing control.
   - **Widget / Screen / Dialog**: `testWidgets` checking loading (`Skeletonizer`), empty, error, success, tap flows, RTL (`Directionality.rtl`) + LTR, long names, and `textScaler: TextScaler.linear(1.3)`.
3. **Follow `Fitrix` Test Hygiene**:
   - Mirror `lib/` under `test/features/<feature>/`, `test/app/services/`, `test/app/core/`.
   - Name files `<unit>_test.dart`; name tests by observable behavior.
   - In `setUp`: set `GetIt test reset in tearDown` and register needed translations with `Get.addTranslations({'en_US': {...}, 'ar_SA': {...}})`.
   - In `tearDown`: call `controller.close()` and `di.reset()`.
   - Do NOT add `mocktail` or code-gen mocks without approval (`SYS-06`).
4. **Characterization Mode (Before Refactor)**: Assert exact current behavior before moving or modifying untested code; confirm green before AND after.
5. **Regression Mode (Bug Fix)**: Write a test reproducing the bug and confirm it **fails before** the fix and **passes after** (`TEST-03`).
6. **Mutation Check**: For critical new logic, mentally or temporarily break the guarded branch to ensure the test actually catches regressions (revert immediately).
7. **Run & Quote Output**:
   ```bash
   flutter test <target_test_path>
   ```

## Hard Stops
- No real network requests, real wall clock, or unseeded randomness.
- Never delete, skip, or weaken a failing test to pass a check.
- Never add test dependencies without explicit user approval.

## Completion Checklist
- [ ] Failure paths exercised alongside success paths
- [ ] GetX test hygiene (`Get.testMode`, `addTranslations`, `onClose`, `Get.reset`)
- [ ] Widget tests cover RTL/LTR and long-text overflow when UI changed
- [ ] Actual `flutter test` output quoted
