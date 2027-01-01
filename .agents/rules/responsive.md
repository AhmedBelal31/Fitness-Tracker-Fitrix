---
trigger: model_decision
description: Responsive layout rules, ScreenUtil safety, overflow prevention, RTL/LTR adaptation, and text-scale 1.3 verification. Apply when building or adjusting screen/dialog/sheet layouts.
---

# Responsive & Overflow-Safety Rules

- **RES-01 (Constraint-Driven Layouts)**: Adapt to viewport/window constraints using `LayoutBuilder` / `MediaQuery.sizeOf(context)`, never hardcoded device-model assumptions.
- **RES-02 (Dynamic Text Protection)**: Never put fixed heights around parents of dynamic text. Wrap dynamic `Text` widgets inside `Row`/`Column` with `Flexible` or `Expanded`, set `maxLines`, and specify `overflow: TextOverflow.ellipsis`.
- **RES-03 (`ScreenUtil` Post-Init Safety & Tablets)**: Use `flutter_screenutil` (`.w`, `.h`, `.sp`, `.r`) ONLY after `ScreenUtilInit` has initialized. On wider viewports (tablets/landscape), constrain content width (e.g., `ConstrainedBox(maxWidth: ...)`) to prevent awkward linear stretching.
- **RES-04 (Scroll & Keyboard Safety)**: Use `SingleChildScrollView`, `ListView.builder`, `CustomScrollView`/slivers, `Wrap`, or `FittedBox` so small phones and open soft keyboards never trigger `RenderFlex` overflows.
- **RES-05 (Multi-Condition Verification)**: Verify every refactored or new screen against: compact phone, wide phone/tablet, Arabic RTL, English LTR, extremely long names/labels, and `textScaler: TextScaler.linear(1.3)`.
- **RES-06 (Window & Orientation Changes)**: Do not cache layout dimensions or orientation decisions inside `initState`; compute them from constraints/`MediaQuery` in `build()`.
