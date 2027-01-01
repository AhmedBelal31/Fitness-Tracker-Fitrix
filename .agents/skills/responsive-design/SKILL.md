---
name: responsive-design
description: Make Fitrix screens, dialogs, and bottom sheets responsive, overflow-free, and RTL/LTR-safe across compact phones, tablets, long Arabic/English text, and text scale 1.3 using Breakpoint, ScreenUtil post-init safety, Directionality, and English digits. Use when building or fixing layout responsiveness.
---

# Responsive & RTL/LTR Design Workflow (`Fitrix`)

Follow `.agents/rules/responsive.md` (`RES-01..06`) and `.agents/rules/ui_design_system.md` (`UI-04..05`, `UI-08`).

## Procedure
1. **Audit Layout Constraints**: Check the screen/dialog/sheet under:
   - Compact phone (e.g., 360×640)
   - Wide phone / tablet (using `Breakpoint` / `isTabletView` from `lib/core/utils/adaptive_size_util.dart`)
   - Arabic RTL (`Get.locale = Locale('ar', 'SA')`) and English LTR (`Locale('en', 'US')`)
   - Very long dynamic names/labels and `textScaler: TextScaler.linear(1.3)`
   - Open keyboard (`viewInsets`)
2. **Apply Fixes**:
   - Wrap screen/dialog/sheet body in explicit `Directionality(textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr, ...)`.
   - Keep numbers, phone numbers, IDs, dates, prices, emails, URLs, and version pills strictly `TextDirection.ltr` with `englishFont` (`FuturaStd`) and English digits.
   - Remove fixed heights around parents of dynamic text; wrap dynamic `Text` in `Flexible`/`Expanded` with `maxLines` and `TextOverflow.ellipsis`.
   - Wrap scrollable/form bodies in `SingleChildScrollView`, `ListView.builder`, or slivers to avoid keyboard overflows.
   - Use `.w`, `.h`, `.sp`, `.r` ONLY after `ScreenUtil.init(context)` has run — never on cold-start `Splash` or global startup dialogs.
   - On tablets (`isTabletView(breakpoint)`), cap content width with `ConstrainedBox(maxWidth: ...)` instead of stretching forms/cards across the full screen.
   - Do not cache `MediaQuery`/orientation decisions in `initState`.
3. **Add/Update Widget Tests**: Pump the widget across compact phone, wide/tablet size, RTL Arabic, LTR English, long strings, and `textScaler: TextScaler.linear(1.3)` asserting zero exceptions / `RenderFlex` overflows.
4. **Verify**:
   ```bash
   dart format --set-exit-if-changed <changed_files>
   flutter analyze
   flutter test <widget_test_path>
   ```

## Completion Checklist
- [ ] Explicit `Directionality` wrapper present; numbers/dates forced LTR with English digits
- [ ] No fixed height around dynamic text; `Flexible`/`Expanded` + `maxLines` + ellipsis used
- [ ] `ScreenUtil` not used on cold-start `Splash` / global startup dialogs
- [ ] Widget tests verify zero overflows across compact, tablet, RTL/LTR, long text, and scale 1.3
- [ ] Format, analyze, and test output quoted
