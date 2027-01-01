---
name: single-responsibility-file-modularization
description: Decompose oversized Fitrix Dart files into cohesive SOLID-compliant modules targeting 80-120 lines (strict <= 150 lines) without breaking routes, bindings, or public contracts. Use when files exceed line budgets, contain Widget _build* helpers, or mix multiple responsibilities.
---

# Single Responsibility & File Modularization (`Fitrix`)

Follow `.agents/rules/file_modularization.md` (`MOD-01..06`).

## Core Rules
- **Line Budget**: Target **80–120 lines**; strictly `<= 150` lines per Dart file (exceptions listed in `MOD-01`: `intl_en.arb`, `intl_ar.arb`, `app_routes.dart`, `app_pages.dart`, comprehensive test files, untouched legacy files).
- **One Primary Class Per File (`DART-05`)**: Separate widgets, clippers, painters, enums, parsers, mappers, and coordinators into dedicated files.
- **Zero `Widget _build*()` Helpers (`MOD-05`, `REV-05`)**: Extract sub-trees into dedicated `StatelessWidget`/`StatefulWidget` classes under `views/widgets/`.
- **Decomposition Patterns (Real `Fitrix` Examples)**:
  - **Repository**: split JSON parsing & error mapping into `<domain>_response_parser.dart` and `<domain>_error_mapper.dart` (see `lib/features/login/repositories/`).
  - **Controller**: offload validation & coordination into utils/services (see `lib/core/utils/password_validator.dart`, `lib/features/splash/services/`).
  - **Service**: split into single-purpose coordinators (see `token_refresh_service.dart`, `proactive_refresh_scheduler.dart`, `fcm_token_coordinator.dart`).
  - **UI**: split into `views/screens/<name>_screen.dart` + `views/widgets/<section>.dart` (see `lib/features/welcome_party/views/widgets/`).

## Step-by-Step Workflow
```mermaid
flowchart TD
    A["1. Measure with wc -l & list responsibilities"] --> B["2. Ensure characterization/unit tests exist"]
    B --> C["3. Extract one cohesive collaborator at a time"]
    C --> D["4. Keep get_it DI module, Routes & public APIs intact"]
    D --> E["5. Verify format, wc -l <= 150, analyze & tests"]
```

1. Run `wc -l` on target files and list distinct responsibilities.
2. Verify existing tests (or add characterization tests first for untested logic, `TEST-02`).
3. Extract one cohesive responsibility at a time into a properly named `snake_case.dart` file.
4. Preserve route constants (`Routes`), `GetPage` bindings, and public method signatures unless asked to change them.
5. Run:
   ```bash
   dart format --set-exit-if-changed <changed_files>
   wc -l <changed_lib_dart_files>
   flutter analyze
   flutter test <relevant_tests>
   ```

## Completion Checklist
- [ ] Every new/refactored `lib/` file is `<= 150` lines (target 80–120) or documented exception
- [ ] Zero `Widget _build*()` helper methods remain
- [ ] Public routes, bindings, and behavior preserved
- [ ] Format, analyze, and tests quoted
