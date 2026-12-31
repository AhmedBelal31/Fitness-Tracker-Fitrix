---
name: specification
description: Perform read-only analysis of an existing or planned Fitrix feature and produce a grounded technical specification covering routes, bindings, services, providers, API contracts, models, controller states, localization keys, rule violations, test gaps, and a Stage 0 file map. Use before building or refactoring a complex feature.
---

# Specification & Feature Analysis Workflow (`Fitrix`)

Read-only analysis for `lib/` and `test/`. Ground every statement in actual files you inspected.

## Rules
- Tag every claim as `[CURRENT]` (exists in code), `[INTENDED]` (requested requirement), or `[PROPOSED]` (recommended design).
- Never invent API paths, JSON fields, or behavior. Mark anything unverified as `"Unknown: needs confirmation"`.
- Cite exact `file:line` references for existing code and rule IDs (`ARCH-*`, `STATE-*`, `UI-*`, `MOD-*`, `CONST-*`, etc.) for violations.

## Procedure
1. **Locate Entry Points**: Search `lib/core/routing/routes.dart`, `lib/core/routing/app_router.dart`, and the module directory under `lib/features/<feature>/` or `lib/app/services_requests/<feature>/`.
2. **Trace Layers**: Inspect binding (`bindings/` or `binding/`), controller(s), repository (if present), provider(s), models, enums, views/widgets, and any `lib/app/services/` singletons used.
3. **Audit API & Storage**: Check `ApiEndpoints`, `HiveService / AppPrefs keys`, and error/snackbar handling. Identify whether the module is **Legacy** (`UI → Controller → Provider`) or **Modern** (`Repository + Either<Failure, T>`).
4. **Audit UI & L10n**: Check `Directionality`, `shared app bar widgets in lib/core/common_ui/widgets/`, `ColorsManager`, `TextStyles`, English digits/dates, `Skeletonizer`, `Widget _build*()` helpers, line counts (`wc -l`), and AR/EN keys across `intl_en.arb`, `intl_ar.arb`.
5. **Audit Tests**: Check matching files under `test/features/<feature>/` and list untested risky paths (failures, empty, stale responses, disposal, RTL/overflow).

## Required Output Sections
1. Summary & classification (`Legacy` vs `Modern` / `New`)
2. Scope & non-goals
3. Routes, arguments & bindings
4. Layer & file map (with line counts)
5. API contracts & payloads (mark unverified fields `"Unknown: needs confirmation"`)
6. Models & storage/cache keys (TTL + logout invalidation if cached)
7. Controller state & async/cancellation lifecycle
8. Services & external dependencies
9. UI structure, RTL/LTR, English digits & localization keys
10. Rule violations found (`file:line` + Rule ID + severity)
11. Security & performance risks
12. Test coverage & gaps
13. Open questions for the user
14. Proposed implementation plan / Stage 0 file map

## Completion Checklist
- [ ] Read-only (zero code edits during analysis)
- [ ] Every `[CURRENT]` claim traces to a real inspected file
- [ ] Unknowns explicitly labeled `"Unknown: needs confirmation"`
- [ ] Violations tagged with rule IDs from `.agents/rules/`
