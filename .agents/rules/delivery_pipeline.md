---
trigger: always_on
---

# First-Time-Right Delivery Pipeline (always on)

Applies to **every new feature, refactoring spec, and update** in Fitrix. Goal: ship production-grade, clean code on the **first pass** — no monolithic prototypes that need rewrites later.

```mermaid
flowchart TD
    S0["Stage 0: Spec, Scope & File Map<br/>Active SPEC + Rules + Contracts + Line Budget"]
    S1["Stage 1: Clean First-Pass Implementation<br/>Clean Arch + BLoC + Tokens + AR/EN L10n + Zero _build*"]
    S2["Stage 2: Automated Testing & Static Gate<br/>Fakes + Unit + Widget + Analyze"]
    S3["Stage 3: Post-Feature Performance Review<br/>BlocSelector Scope + Isolate CPU + CancelToken + Leaks"]
    S4["Stage 4: Post-Feature Security Review<br/>OWASP MASVS + Auth/SecureStorage + SignalR/Logs"]
    S5["Stage 5: Final Sign-Off, Commit & Push<br/>Format + <=150 + Analyze + Tests + Spec Update + Push"]

    S0 --> S1 --> S2 --> S3 --> S4 --> S5
    S3 -. "Fix BLOCKER/MAJOR" .-> S2
    S4 -. "Fix + Regression Test" .-> S2
```

## Mandatory 6-Stage Execution Scenario

- **DEL-01 (Stage 0 — Spec, Scope & File Map Gate)**:
  Before editing code, open/create the feature spec under `.agents/specs/`, read the relevant `.agents/rules/*`, confirm backend/UI contracts (label gaps `"Unknown: needs confirmation"`), and lock an explicit file map. For high-risk cross-cutting changes (core networking, auth/token refresh, Hive migrations, SignalR lifecycle, or new dependencies), write a brief RFC using `.agents/skills/technical-design-rfc/SKILL.md` first:
  1. **Boundaries & DI**: Register dependencies in `lib/core/di/modules/<feature>_module.dart` in order `DataSource → Repository → UseCase → Cubit/Bloc` (`ARCH-03`). Never cross-reference unrelated Cubits directly (`ARCH-08`).
  2. **State**: `Cubit`/`Bloc` with `Equatable` states, distinct loading/empty/error/success states (`STATE-02`), `isClosed` guards after `await` (`STATE-08`), and duplicate/stale request guards (`STATE-09`).
  3. **File Budget**: One primary class per file (`DART-05`), target **80–120 lines** (strictly `<= 150`, `MOD-01`), zero `Widget _build*()` helper methods (`MOD-05`, `REV-05`).
  4. **Design & L10n**: `ColorsManager`, `TextStyles`, `Assets`, `Skeletonizer` for complex loading, `SnackBarManager` for feedback, and AR+EN keys in `lib/l10n/intl_en.arb` + `intl_ar.arb` via `S.of(context)`.

- **DEL-02 (Stage 1 — Clean First-Pass Implementation)**:
  Implement directly against the Stage 0 file map. Never prototype in one large file to split later. Run `dart format` and `wc -l` as files are created.

- **DEL-03 (Stage 2 — Automated Testing & Static Gate)**:
  Add/update unit tests (repository, model parsing, Cubit/Bloc with plain Dart fakes + `Completer`, covering success/failure/empty, duplicate-submit, stale-response, and disposal guards) and widget tests (loading/empty/error/success, RTL/LTR, long-text overflow). For bug fixes, add a failing regression test first. Run `flutter analyze` (0 new issues) and `flutter test` (all pass).

- **DEL-04 (Stage 3 — Post-Feature Performance Review Gate)**:
  Immediately after Stage 2 passes, execute `.agents/skills/post-feature-performance-review/SKILL.md` across all changed files. Fix every `BLOCKER`/`MAJOR` finding and re-verify before moving on.

- **DEL-05 (Stage 4 — Post-Feature Security Review Gate)**:
  Immediately after Stage 3 passes, execute `.agents/skills/post-feature-security-review/SKILL.md` across all changed files. Fix every `BLOCKER`/`MAJOR` finding and add a regression test for each fix.

- **DEL-06 (Stage 5 — Final Sign-Off, Spec Update, Commit & Push)**:
  Run `.agents/skills/pre-commit-gate/SKILL.md` (and `.agents/skills/localization-audit/SKILL.md` whenever strings changed): verify `dart format --set-exit-if-changed`, `wc -l <= 150` on all new/modified Dart files (excluding generated files and documented exceptions), `flutter analyze`, and relevant `flutter test`. Update `.agents/specs/README.md` with what is done and what remains. Verify personal git identity (`ahmed belal <ahmedbelal1.exe@gmail.com>` and `github-personal`), commit with a conventional commit message, and push to `origin` (`GIT-01`, `GIT-02`).
