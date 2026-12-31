---
name: feature-refactoring
description: Safely update or refactor an existing Fitrix feature or module. Enforces the Legacy Minimal Update vs Explicit Full Refactor decision gate, characterization tests, incremental changes, and the 6-stage delivery pipeline. Use when modifying existing code rather than building a brand-new feature.
---

# Feature Modification & Refactoring Workflow (`Fitrix`)

## Decision Gate (Mandatory First Step — `SYS-02`)
Before editing any existing module, classify the request explicitly:

1. **Legacy Minimal Update** (bug fix, small UI tweak, single field addition on a legacy `UI → Controller → Provider` module where refactor was NOT requested):
   - Keep the existing `UI → Controller → Provider` architecture.
   - Make the **smallest safe edit** that solves the root cause.
   - Do NOT introduce `Repository`, `Either<Failure, T>`/`Failure`, or rename/move files.
2. **Explicit Full Refactor** (user explicitly asked to refactor/modernize a module):
   - Upgrade to `UI → Controller → Repository → Provider → Model` using typed `Either<Failure, T>`/`Failure`, constructor-injected controller, modular `views/widgets/` (`<= 150` lines, zero `Widget _build*()`), and comprehensive unit + widget tests.

## Procedure

```mermaid
flowchart TD
    G{"Explicitly asked to refactor?"}
    G -- "No (Legacy module)" --> L["Smallest safe patch in existing flow"]
    G -- "Yes" --> R1["Analyze + Characterization Tests"]
    R1 --> R2["File Map + Incremental Refactor"]
    L --> T["Targeted / Regression Tests"]
    R2 --> T
    T --> Q["Stages 3-5: Perf + Security + Final Sign-Off"]
```

1. **Orient & Inspect**: Verify branch (`git branch --show-current` — must be `feature/<name>` or `fix/<name>` from updated `main`, `GIT-02`). Read the module's screens, widgets, controller, binding, provider/repository, and routes (`app_routes.dart`, `app_pages.dart`). Search callers (`grep -rn`) before changing any shared signature.
2. **Safety Net**:
   - Bug fix: write a failing regression test first (`TEST-03`).
   - Refactor of untested logic: write characterization tests capturing current behavior (`TEST-02`); run and confirm green before editing.
3. **Plan File Map**: Keep pure file moves/renames separate from behavior changes (`REF-03`). Preserve route names, route arguments, and public contracts unless requested.
4. **Implement**:
   - Respect `ui_design_system.md`, `no_hardcoded_values.md` (AR+EN `S.of(context) keys`), `flutter_dart.md`, and `file_modularization.md` on every new/modified file.
   - Keep unrelated files untouched (`REF-04`).
5. **Verify**:
   ```bash
   dart format --set-exit-if-changed <changed_files>
   wc -l <changed_lib_dart_files>
   flutter analyze
   flutter test <relevant_tests>
   ```
6. **Mandatory Gates**: Execute `post-feature-performance-review` (Stage 3), `post-feature-security-review` (Stage 4), and Stage 5 sign-off from `delivery_pipeline.md`. Run `architecture-review` checks A–H on the touched module.
7. **Report**: Summarize changed files, behavior preserved/changed, test & analyze output, and any unrelated debt discovered (left untouched).

## Hard Stops
- Refactoring a legacy module without explicit user request: stop and switch to Legacy Minimal Update.
- Scope expands into unrelated modules or auth/interceptor infrastructure: stop and report before editing.
- A check/test fails and root cause is unclear: stop and investigate; never weaken tests or analyzer rules.
- Never commit/push/reset without explicit approval (`GIT-01`).

## Completion Checklist
- [ ] Legacy vs Full Refactor gate explicitly stated
- [ ] Characterization or regression test written and passing
- [ ] Diff scoped strictly to the target module (`git diff --stat`)
- [ ] Format, analyze, tests, perf review, and security review completed and quoted
- [ ] Unrelated debt recorded, not silently modified
