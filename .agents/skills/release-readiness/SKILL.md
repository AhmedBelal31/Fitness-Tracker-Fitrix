---
name: release-readiness
description: Run a GO / NO-GO pre-release readiness audit for Fitrix before building a development APK or production AAB/IPA. Checks version bump, release notes, secrets hygiene, CI parity (format/analyze/test), flavor & FreeRASP isolation, AR/EN localization parity, and obfuscated build + Crashlytics symbol upload commands.
---

# Release Readiness Workflow (`Fitrix`)

Follow `.agents/rules/release_and_dependencies.md` (`REL-01..06`) and `.agents/rules/observability_logging.md` (`OBS-05`). Do NOT run production builds, uploads, or git tags unless explicitly requested.

## Checklist Procedure
1. **Version & Release Notes**: Inspect `pubspec.yaml` (`version: x.y.z+build`) and `release_notes.txt` — confirm version and build number were bumped intentionally.
2. **Git, Branch & Secret Hygiene**: Verify branch (`git branch --show-current` — expect `version/<name>` from updated `main`, `GIT-02`). Run `git status --short` and verify `.gitignore` excludes `.env`, `.env.*`, `android/key.properties`, `*.jks`, `*.keystore`, and `build/app/outputs/symbols/`. Confirm no uncommitted secrets or debug artifacts.
3. **CI Parity Gate** (mirroring `.github/workflows/ci.yml`):
   ```bash
   flutter analyze --no-fatal-infos --no-fatal-warnings
   flutter test --reporter expanded
   ```
4. **Flavor & Security Isolation**:
   - Confirm `lib/main_dev.dart` (`com.cic.mycic.dev`) and `lib/main_prod.dart` (`com.cic.mycic`) configs are intact.
   - Confirm `secure runtime checks.shouldEnforceSecurity` still enforces `!AppConfig.isDev && _isReleaseMode`.
   - Confirm `dev_http_overrides.dart` is never activated in production release builds.
5. **Localization Parity**: Run the checks in `.agents/skills/localization-audit/SKILL.md` to confirm zero missing AR/EN keys.
6. **Build & Symbol Upload Reference** (only run when explicitly requested):
   - Dev APK: `scripts/build_dev_apk.sh` or `flutter build apk --flavor development -t lib/main_dev.dart --obfuscate --split-debug-info=build/app/outputs/symbols/development` + upload symbols per `RELEASE_BUILD_GUIDE.md`.
   - Prod AAB: `scripts/build_prod_bundle.sh` or `flutter build appbundle --flavor production -t lib/main_prod.dart --obfuscate --split-debug-info=build/app/outputs/symbols/production` + upload symbols per `RELEASE_BUILD_GUIDE.md`.
7. **Post-Release Monitoring Plan**: Note key Crashlytics/Analytics signals to watch after rollout (startup crashes, login/refresh errors, `secure runtime checks` events).

## Hard Stops
- Any failing analyzer error, failing test, leaked secret, or unverified production override is a **NO-GO**.
- Never trigger store uploads, Firebase distributions, or git tags without explicit approval (`GIT-01`).

## Deliverable Format
| Check | Status (`PASS` / `FAIL` / `MANUAL`) | Evidence / Command Output |
| --- | --- | --- |

End with `Release Decision: GO | NO-GO` and list manual follow-ups.
