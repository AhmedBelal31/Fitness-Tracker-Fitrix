---
name: multi-theme-audit
description: Audit Fitrix's Light mode + 5 DarkThemeVariant palettes (classic, midnight, amoled, sunset, forest) for hardcoded colors, isDark ternaries, fragile ThemeCubit index persistence, inline AR/EN theme labels, contrast risks, and unnecessary theme rebuilds.
---

# Multi-Theme Audit Workflow (`Fitrix`)

Audit target features or `lib/core/theming/` against `.agents/rules/multi_theme_system.md` (`THEME-01..07`) and `.agents/rules/ui_design_system.md` (`UI-01..02`).

## Checks
1. **Hardcoded Color & Inline Ternary Scan** (replace `$TARGET` with feature or `lib/core/theming`):
   ```bash
   TARGET="lib/features/<feature>"
   grep -rnE "Color\(0x|Colors\.(black|white|grey|green|red|blue|orange)" "$TARGET" || true
   grep -rnE "isDark\s*\?|Brightness\.dark\s*\?" "$TARGET" || true
   ```
2. **Theme Persistence Safety (`ThemeCubit`)**:
   - Verify `AppThemeMode` and `DarkThemeVariant` are persisted by `.name` with `orElse` fallback — flag any raw `.values[index]` lookup or unbounded `prefs.getInt(...)` indexing.
   - Verify `ThemeCubit` handles `isClosed` after `await` and has unit tests for persistence & corruption recovery.
3. **Hardcoded Theme Labels**:
   - Scan `dark_theme_variant.dart` and theme picker widgets for `isArabic ?` or hardcoded English/Arabic literals instead of `S.of(context)`.
4. **Rebuild Scope Check**:
   ```bash
   grep -rn "BlocBuilder<ThemeCubit" lib/ || true
   ```
   Confirm only `MaterialApp` root (or dedicated selector/picker widgets) listens directly to `ThemeCubit`; feature screens read `Theme.of(context)`.
5. **Visual & Contrast Matrix**:
   Verify key surfaces, primary buttons, disabled controls, borders, and secondary text across:
   - Light mode
   - `DarkThemeVariant.classic`
   - `DarkThemeVariant.midnight`
   - `DarkThemeVariant.amoled` (true `#000000` scaffold + visible card borders)
   - `DarkThemeVariant.sunset`
   - `DarkThemeVariant.forest`

## Deliverable Format
- **Findings Table**: `File:Line | Severity | Rule ID | Issue | Fix`
- **Coverage Summary**: Light + 5 dark variants verified / gaps remaining
- Flag any inline `Color(0x...)` or fragile `.index` lookup in refactored code as `BLOCKER`.
