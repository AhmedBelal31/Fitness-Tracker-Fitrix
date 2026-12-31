---
trigger: model_decision
description: Mobile accessibility rules covering touch targets, localized Semantics labels, decorative exclusion, WCAG contrast, form ergonomics, text scaling, and reduced motion. Apply when building or updating screens, dialogs, bottom sheets, buttons, or forms.
---

# Accessibility (a11y) Rules

- **A11Y-01 (Touch Targets)**: Every interactive control (icon buttons, close buttons, chips, toggles, back arrows) must maintain at least a `48x48` dp (`kMinInteractiveDimension`) hit area.
- **A11Y-02 (Localized Semantics)**: Icon-only buttons, image actions, and status indicators must provide localized `Semantics(label: ...)` or `tooltip:` backed by `S.of(context)` — never hardcoded strings.
- **A11Y-03 (Decorative Exclusion)**: Mark purely decorative illustrations, background shapes, and dividers with `ExcludeSemantics` or `excludeFromSemantics: true` so TalkBack and VoiceOver remain uncluttered.
- **A11Y-04 (Contrast)**: Maintain WCAG AA contrast (`>= 4.5:1` for normal text, `>= 3:1` for large text and icons) across both light mode and every dark theme variant in `ColorsManager`.
- **A11Y-05 (Form Ergonomics)**: Set `TextInputAction.next` / `TextInputAction.done`, appropriate `autofillHints`, explicit `FocusNode` progression, and accessible show/hide toggles on password fields.
- **A11Y-06 (Text Scaling & Reduced Motion)**: Ensure layouts remain readable with zero clipping/overflow at `TextScaler.linear(1.3)` (`RES-05`). Respect `MediaQuery.disableAnimationsOf(context)` for decorative animations (`lottie`, `confetti`, `gif`).
