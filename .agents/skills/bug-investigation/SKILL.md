---
name: bug-investigation
description: Investigate a Fitrix bug systematically from reproduction to root cause, failing regression test, minimal safe fix (respecting legacy vs modern flow), and verification. Use for crashes, wrong API data, 401/token-refresh issues, stale state, lifecycle errors, RTL/overflow bugs, or unexpected behavior.
---

# Bug Investigation Workflow (`Fitrix`)

Follow `.agents/rules/engineering_system.md` (`SYS-02`, `SYS-03`, `SYS-04`) and `.agents/rules/testing.md` (`TEST-03`).

```mermaid
flowchart TD
    R["1. Reproduce"] --> L["2. Trace Path"] --> H["3. Form >= 2 Hypotheses"]
    H --> E["4. Test Against Code/Logs"] --> RC["5. Root Cause + Evidence"]
    RC --> T["6. Failing Regression Test"] --> F["7. Smallest Safe Fix"] --> V["8. Verify + Report"]
```

## Steps
1. **Reproduce**: Record steps, flavor (`main_dev.dart` / `main_prod.dart`), platform, locale (`ar` / `en`), account type (student/parent/instructor/applicant), and connectivity state. If not reproducible, report what is known — never ship a guess.
2. **Trace Failing Path**: Check stack traces, `Logger (package:logger)` / Crashlytics logs, and runtime errors (`get_runtime_errors` if attached). Trace `View → Controller → (Repository) → Provider → ApiService / AuthInterceptor / TokenManager / TokenManager / HiveService / AppPrefs`.
3. **List >= 2 Hypotheses** and test the cheapest first. Common `Fitrix` suspects:
   - Missing `isClosed` or `context.mounted` check after `await`
   - Out-of-order response overwriting newer `.obs` state
   - Disposed/uninitialized controller or missing route binding in `app_pages.dart`
   - Token expiry / proactive NTP refresh / 401 retry race (`TokenManager`, `NtpTimeService`, `AuthInterceptor`)
   - Stale cache key in `TokenManager / HiveService / AppPrefs` / `HiveService / AppPrefs keys`
   - Null/malformed API payload or raw HTML error body
   - Missing `Directionality`, `ScreenUtil` used pre-init, or unbounded dynamic text causing `RenderFlex` overflow
   - Missing key in `intl_ar.arb` or `intl_en.arb`
4. **State Root Cause**: One clear sentence backed by `file:line`, log, or test evidence.
5. **Regression Test First**: Write a targeted unit or widget test reproducing the defect and confirm it **fails before** the fix.
6. **Minimal Safe Fix**: Ensure work is on a `fix/<name>` or `hotfix/<name>` branch from updated `main` (`GIT-02`). Fix at the root cause in the right layer. On legacy modules, follow existing `UI → Controller → Provider` flow — do NOT refactor unrelated code (`SYS-02`).
7. **Verify**:
   ```bash
   dart format --set-exit-if-changed <changed_files>
   flutter analyze
   flutter test <regression_and_related_tests>
   ```

## Hard Stops
- No fix without a confirmed root cause and evidence.
- No unrelated refactoring bundled into the bug fix.
- No silent catches or swallowed exceptions to hide symptoms.

## Report Template
`Symptom / Root Cause / Evidence (file:line) / Fix / Regression Test (fail -> pass) / Verified Commands / Residual Risk`
