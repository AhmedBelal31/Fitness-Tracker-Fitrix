---
trigger: model_decision
description: Prohibition of hardcoded URLs, storage keys, routes, assets, colors, styles, magic numbers, and mandatory dual-language AR+EN intl ARB workflow. Apply whenever adding strings, snackbars, keys, endpoints, routes, assets, or constants.
---

# No Hardcoded Values & Dual-Language Localization Rules

- **CONST-01 (Identifiers, Keys & Paths)**:
  - **API & SignalR Endpoints**: Always in `ApiEndpoints` (`lib/core/networking/api_constants.dart`).
  - **Storage & Hive Keys**: Always in dedicated constant classes (e.g., `lib/core/helpers/app_prefs.dart` / `HiveService` constants) and registered for logout invalidation.
  - **Routes**: Always in `Routes` (`lib/core/routing/routes.dart`).
  - **Assets**: Always in `Assets` (`lib/generated/assets.dart`) or `lib/core/theming/app_images.dart` (consolidate duplicates cleanly during `SPEC-00`).

- **CONST-02 (Visual Tokens)**:
  - Zero inline `Color(0x...)` — always use `ColorsManager` (`lib/core/theming/app_colors.dart`).
  - Zero inline `TextStyle(...)` — always use `TextStyles` (`lib/core/theming/styles.dart`).

- **CONST-03 (Named Constants for Magic Numbers)**:
  Define descriptive `const` values for timeouts, retry/cooldown durations, debounce intervals, max lengths, and pagination sizes instead of bare literals.

- **CONST-04 (Mandatory Dual-Language AR & EN Localization)**:
  - **ZERO hardcoded user-facing strings**: Every label, title, hint, button text, validation message, dialog message, and snackbar shown to the user MUST be localized in BOTH English and Arabic via `flutter_intl` (`S.of(context)` / `S.current`).
  - **ZERO inline language ternaries** such as `isAr ? 'نص' : 'text'`.
  - **ZERO English placeholders** left inside `lib/l10n/intl_ar.arb`.
  - **Required 4-step workflow for every new string**:
    1. Add key + English translation in `lib/l10n/intl_en.arb`.
    2. Add the same key + Arabic translation in `lib/l10n/intl_ar.arb`.
    3. Regenerate `lib/generated/l10n.dart` and `lib/generated/intl/*.dart` (never hand-edit generated files).
    4. Consume in UI via `S.of(context).<key>` (and pass localized keys/codes from Cubit rather than holding `BuildContext` inside Cubit).
