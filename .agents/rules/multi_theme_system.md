---
trigger: model_decision
description: Multi-theme architecture rules for Fitrix's Light mode + 5 DarkThemeVariant palettes (classic, midnight, amoled, sunset, forest), ThemeCubit persistence, semantic tokens, WCAG contrast, and theme rebuild efficiency. Apply when building or updating any UI widget, theme token, or ThemeCubit.
---

# Multi-Theme System Rules (Light + 5 Dark Variants)

Fitrix supports **Light mode** plus **5 `DarkThemeVariant` palettes** (`classic`, `midnight`, `amoled`, `sunset`, `forest`) managed by `ThemeCubit` (`lib/core/theming/cubit/theme_cubit.dart`) and `ColorsManager` (`lib/core/theming/app_colors.dart`).

- **THEME-01 (All 6 Theme Coverage)**:
  Every new or refactored screen, dialog, bottom sheet, and reusable widget MUST render cleanly with readable contrast in **Light mode** AND all 5 dark variants (`classic`, `midnight`, `amoled`, `sunset`, `forest`).

- **THEME-02 (Semantic Theme Tokens Only)**:
  Resolve colors via `Theme.of(context)` (`colorScheme`, `textTheme`, or a registered `ThemeExtension`) and `ColorsManager`.
  - **Forbidden** in feature widgets: inline `Color(0x...)`, raw `Colors.black` / `Colors.white` for surfaces/text, or scattered `isDark ? Color(...) : Color(...)` ternaries.
  - Keep variant-to-token mapping centralized inside `lib/core/theming/`.

- **THEME-03 (Safe Enum-Name Persistence)**:
  Persist `AppThemeMode` and `DarkThemeVariant` in `AppPrefs` / `SharedPreferences` by enum **`name`** (e.g., `mode.name`, `variant.name`) with a safe fallback (`orElse`), NEVER by fragile raw integer `.index` that crashes or silently swaps themes when variants are reordered or removed.

- **THEME-04 (Localized Variant Metadata)**:
  Never hardcode inline `isArabic ? '...' : '...'` strings inside `DarkThemeVariantExtension` or theme pickers. Route every variant name and description through `S.of(context)` (`lib/l10n/intl_en.arb` + `lib/l10n/intl_ar.arb`).

- **THEME-05 (Contrast & AMOLED Surface Discipline)**:
  - Maintain WCAG AA contrast (`>= 4.5:1` normal text, `>= 3:1` large text/icons) across all 6 palettes, especially `sunset` accents and `midnight` secondary text.
  - On `DarkThemeVariant.amoled`, preserve true-black (`#000000`) scaffolds and distinguish elevated cards using subtle surface/border tokens rather than heavy drop shadows.

- **THEME-06 (Theme Rebuild Efficiency)**:
  Read active theme properties via `Theme.of(context)` (which scopes rebuilds cleanly) or `BlocSelector<ThemeCubit, ThemeState, T>`. Never wrap unrelated subtrees in an unfiltered `BlocBuilder<ThemeCubit, ThemeState>`.

- **THEME-07 (Multi-Theme Widget Testing)**:
  Widget tests for refactored/new screens must pump at least **Light mode** and one **Dark variant** (e.g., `classic` or `amoled`) to catch hardcoded-color, visibility, and contrast regressions automatically.
