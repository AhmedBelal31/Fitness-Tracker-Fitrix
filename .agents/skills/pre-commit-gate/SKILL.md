---
name: pre-commit-gate
description: Run a Staff-level pre-commit verification gate on current Fitrix changes. Checks git identity (AhmedBelal31), remote alias (github-personal), diff scope, secrets hygiene, dart format, <=150 line budget, flutter analyze, relevant tests, and prohibited patterns on changed lines before committing and pushing.
---

# Pre-Commit & Push Gate (`Fitrix`)

Run before committing and pushing any completed refactoring step or feature (`GIT-01`, `GIT-02`).

## Verification Steps
1. **Git Identity, Remote & Scope Check**:
   ```bash
   git config --local user.name
   git config --local user.email
   git remote -v
   git status --short
   git diff --stat
   ```
   Confirm:
   - `user.name` is `ahmed belal`
   - `user.email` is `ahmedbelal1.exe@gmail.com`
   - `origin` points to `git@github-personal:AhmedBelal31/Fitness-Tracker-Fitrix.git`
   - Zero unrelated files, scratch files, `.env*`, `*.jks`, `*.keystore`, `key.properties`, or hardcoded tokens/keys.
2. **Format Check** (on changed Dart files only):
   ```bash
   dart format --set-exit-if-changed <changed_dart_files>
   ```
3. **Line Budget Check** (on new/modified `lib/` Dart files, excluding `MOD-01` exceptions):
   ```bash
   wc -l <changed_lib_dart_files> | sort -n
   ```
4. **Changed-Line Hygiene Scan**: Check `git diff -- '*.dart'` for added lines (`^+`) introducing:
   - `print(` or `debugPrint(`
   - inline `Color(0x` or ad-hoc `TextStyle(`
   - `Widget _build` / `List<Widget> _build`
   - raw `ScaffoldMessenger.of(context).showSnackBar` (use `SnackBarManager`)
   - hardcoded user-facing strings or `isAr ? ... : ...`
5. **Static Analysis & Tests**:
   ```bash
   flutter analyze
   flutter test <relevant_tests>
   ```
6. **Commit & Push** (after all checks pass):
   - Update `.agents/specs/README.md` status.
   - Commit with a conventional commit message (`refactor(<scope>): ...`, `test(<scope>): ...`, `chore(<scope>): ...`).
   - Verify `git log -n 1 --format="%an <%ae>"` shows `ahmed belal <ahmedbelal1.exe@gmail.com>`.
   - Push to `origin` (`github-personal`).

## Hard Stops
- Any analyzer error, failing test, formatting mismatch, secret hit, wrong git author/email, or scope leak blocks commit/push.

## Deliverable Format
- **Gate Verdict**: `READY | BLOCKED`
- **Checks Table**: `Check | Result | Notes`
- **Commit / Push Summary**: commit hash, author, remote, branch
- **Residual Risks / Follow-ups**: any untouched legacy debt logged in future specs
