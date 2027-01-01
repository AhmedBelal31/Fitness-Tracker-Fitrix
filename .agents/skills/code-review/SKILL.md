---
name: code-review
description: Perform an 8-pass Staff-level code review or self-review on Fitrix diffs, branches, or files. Verifies correctness, Clean Architecture + flutter_bloc architecture, lifecycle, AR+EN localization, Directionality, Widget _build* invariants, security, performance, and tests with exact command outputs.
---

# Code Review Workflow (`Fitrix`)

Follow `.agents/rules/code_review.md` (`REV-01..05`). Do NOT edit code during a review unless explicitly asked.

## Steps
1. **Inspect Scope**: Run `git status --short`, `git diff --stat`, and `git diff` (or inspect target files). Flag edits outside task scope and any unsolicited refactor of legacy modules (`SYS-02`).
2. **Run the 8 Review Passes**:
   1. **Correctness & Regressions**: Edge cases, null safety (`!`), boundary conditions, error branches.
   2. **Architecture & DI**: Legacy vs New compliance (`SYS-02`), `get_it DI module` order, no cross-controller `di`, no `Navigator.push`, no Cubit/Bloc/`get_it`/Freezed (`ARCH-*`).
   3. **State, Lifecycle & Async**: `isClosed`/`context.mounted` after `await`, `close()`/`dispose()` cleanup, stale-response & double-submit guards (`STATE-*`, `CAN-*`, `DART-06..09`).
   4. **Error Handling & Localization**: `Either<Failure, T>`/`Failure` in new/refactored repos, HTML stripping, `lib/core/helpers/snackbar_manager.dart` friendly messages, zero hardcoded strings, AR + EN keys present in `intl_en.arb`, `intl_ar.arb` (`API-04..06`, `CONST-04`).
   5. **UI, RTL & Modularity**: `Directionality` on screens/dialogs/sheets, `shared app bar widgets in lib/core/common_ui/widgets/`, `ColorsManager` (`kPrimaryRed` flat, `kLightGrey15`), `TextStyles`, English digits/dates, no positive Arabic `letterSpacing`, `Skeletonizer`, zero `Widget _build*()` helpers (especially views > 120 lines — **critical finding**, `REV-05`), `<= 150` line budget (`MOD-01`).
   6. **Security & Privacy**: URL/deep-link validation, input caps, secure storage via `TokenManager / HiveService / AppPrefs`, zero tokens/PII in `Logger (package:logger)` or source.
   7. **Performance**: Minimal `BlocSelector` scope, `const`, pure `build()`, lazy list builders, image cache bounds, no heavy main-isolate work.
   8. **Tests & Simplicity**: Risky/failure paths tested with plain Dart fakes, no unapproved dependencies, minimal comments explaining only WHY (`CMT-01`).
3. **Verify Empirically**:
   ```bash
   dart format --set-exit-if-changed <changed_files>
   flutter analyze
   flutter test <relevant_tests>
   ```
   Never claim a command passed without running it and quoting the real output (`REV-02`).

## Required Output Format
```text
Verdict: APPROVE | CHANGES REQUESTED

[BLOCKER] path/to/file.dart:line — Short title
  Why: ...
  Fix: ...

[MAJOR] ...
[MINOR] ...

Verified: <commands + actual results>
Not verified: <what could not be run and why>
Residual risk: <remaining risks or debt left untouched>
```

## Completion Checklist
- [ ] All 8 passes completed against real diff/files
- [ ] Every `Widget _build*()` helper in views > 120 lines flagged (`REV-05`)
- [ ] Format, analyze, and relevant tests run and quoted
- [ ] Every finding has severity, `file:line`, reason, and concrete fix
