---
name: localization-audit
description: Audit AR+EN localization parity across lib/l10n/intl_en.arb and lib/l10n/intl_ar.arb in Fitrix, and scan target UI files for hardcoded user-facing strings, inline language ternaries, positive Arabic letterSpacing, and Eastern Arabic numerals.
---

# Localization, RTL & Digits Audit Workflow (`Fitrix`)

Read-only audit following `.agents/rules/no_hardcoded_values.md` (`CONST-04`) and `.agents/rules/ui_design_system.md` (`UI-02`, `UI-04`, `UI-05`).

## Checks
1. **Key Parity Check (`intl_en.arb` vs `intl_ar.arb`)**:
   ```bash
   python3 - << 'EOF'
   import json, pathlib
   en = json.loads(pathlib.Path("lib/l10n/intl_en.arb").read_text())
   ar = json.loads(pathlib.Path("lib/l10n/intl_ar.arb").read_text())
   en_keys = {k for k in en if not k.startswith("@")}
   ar_keys = {k for k in ar if not k.startswith("@")}
   print(f"EN: {len(en_keys)} | AR: {len(ar_keys)}")
   print("Missing in AR:", sorted(en_keys - ar_keys)[:30], f"(total {len(en_keys - ar_keys)})")
   print("Missing in EN:", sorted(ar_keys - en_keys)[:30], f"(total {len(ar_keys - en_keys)})")
   EOF
   ```
2. **Untranslated Placeholders in `lib/l10n/intl_ar.arb`**: Inspect newly added or suspicious entries in `intl_ar.arb` that contain ASCII-only English sentences.
3. **Target UI Scan** (replace `$TARGET` with the module or changed files):
   ```bash
   TARGET="lib/features/<feature>"

   grep -rnE "isAr\s*\?|languageCode\s*==\s*['\"]ar['\"]\s*\?" "$TARGET" || true
   grep -rnE "[٠-٩]" "$TARGET" "lib/l10n/intl_ar.arb" || true
   grep -rnE "letterSpacing:\s*[0-9]" "$TARGET" || true
   ```

## Deliverable Format
- **Parity Summary**: EN / AR counts + missing keys
- **Findings Table**: `File:Line | Rule ID | Issue | Fix`
- Classify newly introduced issues as `BLOCKER` and untouched legacy items as `Baseline Debt`.
