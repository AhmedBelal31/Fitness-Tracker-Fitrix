---
name: architecture-review
description: Audit a Fitrix module, directory, or diff for Clean Architecture + flutter_bloc architectural compliance using concrete checks A-H covering prohibited patterns, Navigator.push, print/debugPrint, inline colors/styles, Widget _build* helpers, line budget, cross-controller coupling, Either<Failure, T> repo boundaries, Directionality, and AR+EN S.of(context) keys parity.
---

# Architecture Review Workflow (`Fitrix`)

Read-only audit (do not fix unless explicitly asked). Set `TARGET` to the module folder (e.g., `lib/features/change_password`).

## Checks A–H (zsh-safe)
Run each check against `$TARGET` and classify findings as **New (BLOCKER)** vs **Existing Legacy Baseline (Debt)**:

```bash
TARGET="lib/features/<feature>"

# A. Prohibited frameworks/patterns (Cubit/Bloc/get_it/Freezed/sealed class)
grep -rnE "flutter_bloc|Cubit|GetIt|get_it|@freezed|sealed class" "$TARGET" || true

# B. Raw Navigator.push instead of Navigator / NavigationHelper(Routes.X)
grep -rn "Navigator\.push" "$TARGET" || true

# C. Raw print/debugPrint instead of Logger (package:logger)
grep -rnE "\b(print|debugPrint)\(" "$TARGET" || true

# D. Inline Color(0x...) or ad-hoc TextStyle(...)
grep -rnE "Color\(0x|TextStyle\(" "$TARGET" || true

# E. Private Widget _build*() helpers & line budget (target 80-120, strict <= 150)
grep -rnE "Widget _build|List<Widget> _build" "$TARGET" || true
find "$TARGET" -name "*.dart" -print0 | xargs -0 wc -l | sort -n

# F. Cross-controller di<*Controller>() coupling
grep -rnE "Get\.find<[A-Za-z0-9_]*Controller>" "$TARGET" || true

# G. Raw HTTP/JSON or SnackBarManager inside controllers (new/refactored modules)
find "$TARGET/controllers" -name "*.dart" 2>/dev/null | xargs -r grep -rnE "GetConnect|http\.|Dio\(|jsonDecode|jsonEncode|NetworkException|Get\.snackbar" || true

# H. Directionality wrapper present in screens/dialogs/sheets
find "$TARGET/views" -name "*screen*.dart" -o -name "*dialog*.dart" -o -name "*sheet*.dart" 2>/dev/null | xargs -r grep -L "Directionality" || true
```

Also verify manually:
- New/refactored repositories return `Future<Either<Failure, T>>` and use `Failure.fromException(e)`.
- get_it DI module register `Provider → Repository → Controller` and do NOT re-register app-wide services from `main_common.dart`.
- Every newly introduced `S.of(context) keys.k*` exists in `local_keys.dart`, `lib/l10n/intl_en.arb`, and `lib/l10n/intl_ar.arb` (with real Arabic text, not English placeholders).

## Output Format
| Check | Result | `file:line` | New vs Legacy Baseline | Recommended Fix |
| --- | --- | --- | --- | --- |

End with `Verdict: PASS | FAIL`. Any **new** violation in checks A–H is a `BLOCKER`.

## Completion Checklist
- [ ] All checks A–H executed with real output
- [ ] Each finding classified New vs Legacy Baseline
- [ ] Verdict clearly stated
