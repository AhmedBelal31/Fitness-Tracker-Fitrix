---
trigger: model_decision
description: Staff-level code review criteria, severity classifications, and Fitrix view invariants. Apply when reviewing a diff/PR/spec and for self-review before completing any task.
---

# Code Review Rules

- **REV-01 (Review Order)**:
  1. Correctness & regressions
  2. Architecture & Clean Architecture boundary compliance (`ARCH-*`)
  3. `flutter_bloc` state, disposal & async lifecycle (`STATE-*`, `DART-06..09`, `CAN-*`)
  4. Error handling (`Either<Failure, T>`) & AR+EN localization (`API-04..06`, `CONST-04`)
  5. UI design system, RTL/LTR Directionality & responsiveness (`UI-*`, `RES-*`)
  6. Security, secrets & PII-free logs (`API-02`, `API-08`, `DART-13`, `RT-*`)
  7. Performance (rebuild scope, UI isolate CPU, lazy lists, image memory)
  8. Tests (`TEST-*`) and modularity/simplicity (`MOD-*`)

- **REV-02 (Verify, Never Infer)**: Always run and quote `dart format --set-exit-if-changed`, `flutter analyze`, and relevant `flutter test`.
- **REV-03 (Severity Levels)**:
  - **BLOCKER**: Bug, data loss, security vulnerability, layer violation, missing AR/EN localization, missing verification.
  - **MAJOR**: Likely defect, untested risky logic, lifecycle/memory leak, missing error/empty/`Skeletonizer` state, unbounded dynamic text.
  - **MINOR**: Naming polish, small clarity/simplification improvement.
  Always cite `file:line`, explain why, and give a concrete fix.
- **REV-04 (Scope & Token Blockers)**: Any unapproved pub dependency (`SYS-06`), inline `Color(0x...)`, ad-hoc `TextStyle(...)`, or hardcoded user-facing string in refactored/new code is a **BLOCKER**.
- **REV-05 (Critical View Invariant)**: Always check screens/widgets for private helper methods returning `Widget` (e.g., `Widget _buildHeader()`). Any new/refactored view file containing `Widget`-returning helpers or exceeding 150 lines without a documented `MOD-01` exception is a **BLOCKER**.
