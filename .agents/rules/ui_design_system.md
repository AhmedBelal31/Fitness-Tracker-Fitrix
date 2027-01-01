---
trigger: model_decision
description: Design system tokens (ColorsManager, TextStyles, Assets), ThemeCubit/DarkThemeVariant, RTL/LTR Directionality, Skeletonizer, image memory caching, and widget structure. Apply when building or updating any UI screen, dialog, bottom sheet, or widget.
---

# Design System & UI Architecture Rules

- **UI-01 (Colors — `ColorsManager`)**:
  - Use `ColorsManager` (`lib/core/theming/app_colors.dart`) exclusively. Zero inline `Color(0x...)` and zero duplicate hex entries (check `ColorsManager` before adding).
  - Support light and active dark variants via `AppTheme` / `DarkThemeVariant` / `ThemeCubit`. Never hardcode dark/light scaffold backgrounds when a theme token exists.

- **UI-02 (Typography — `TextStyles`)**:
  - Register all text styles in `TextStyles` (`lib/core/theming/styles.dart`) using clear size-color-weight descriptors (e.g., `font16PrimaryTextSemiBold`, `font14WhiteW500`). Never declare ad-hoc `TextStyle(...)` inside widgets.
  - Use `FontWeightHelper` and avoid duplicating identical styles.
  - NEVER apply positive `letterSpacing` to Arabic text.

- **UI-03 (Shared App Bars & Common UI)**:
  Reuse shared widgets in `lib/core/common_ui/widgets/` and `lib/core/helpers/spacing.dart` before creating new common chrome, buttons, text fields, or empty/error states.

- **UI-04 (Directionality & RTL/LTR Safety)**:
  Use `EdgeInsetsDirectional`, `AlignmentDirectional`, `BorderRadiusDirectional`, and `TextAlign.start`/`end` so Arabic (RTL) and English (LTR) layouts mirror cleanly without hardcoded left/right assumptions.

- **UI-05 (Numbers & Dates Formatting)**:
  Use shared `intl` formatters and consistent numerals/units across metrics, workout timers, reps, weights, dates, and charts. Keep numeric/ID/email/URL inputs and pills properly formatted in `TextDirection.ltr` when inside RTL layouts.

- **UI-06 (Explicit States & `Skeletonizer`)**:
  Handle `loading`, `empty`, `error`, and `success` states explicitly in every data-driven screen. Use `Skeletonizer` (already in `pubspec.yaml`) for structured skeleton loading states on complex lists and cards.

- **UI-07 (Widget Structure & Image Memory)**:
  - Keep `build()` concise and pure; decompose sections into dedicated widget files under `presentation/widgets/` with zero `Widget _build*()` helpers (`MOD-05`).
  - Never create `TextEditingController`, `AnimationController`, or `FocusNode` inside `build()`.
  - Constrain image decode memory (`cacheWidth` / `cacheHeight` on `Image.asset`/`Image.file`, `memCacheWidth` / `memCacheHeight` on `CachedNetworkImage`) to prevent unnecessary RAM spikes.

- **UI-08 (`flutter_screenutil` Sizing)**:
  Use `.w`, `.h`, `.sp`, `.r` ONLY after `ScreenUtilInit` has initialized inside `FitrixApp`. Avoid `.w`/`.h`/`.sp`/`.r` on pre-init widgets or cold-start failure fallbacks.
