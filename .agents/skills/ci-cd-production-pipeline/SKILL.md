---
name: ci-cd-production-pipeline
description: Production CI/CD and release pipeline audit workflow aligned with Fitrix's .github/workflows/flutter.yml. Verifies format, analyze, tests with coverage, secret/env hygiene, obfuscated release build flags, and branch/push discipline.
---

# CI/CD & Production Pipeline Workflow (`Fitrix`)

Audit and maintain Fitrix's CI/CD gates in `.github/workflows/flutter.yml` (pinned Flutter `3.44.8`, Java 17, Fastlane Firebase App Distribution) and pre-release checks against `.agents/rules/release_and_dependencies.md` (`REL-*`).

Note: `.github/workflows/flutter.yml` currently runs `flutter test` and Fastlane distribution without `dart format` or `flutter analyze` gates — recommend adding both during `SPEC-00` CI hardening.

## Standard Production Gates
1. **Formatting**:
   ```bash
   dart format --output=none --set-exit-if-changed lib test
   ```
2. **Static Analysis**:
   ```bash
   flutter analyze --fatal-infos=false
   ```
   (Treat errors and new warnings as blocking; aim for 0 warnings/infos on refactored modules.)
3. **Tests & Coverage**:
   ```bash
   flutter test --coverage
   ```
   Confirm `coverage/lcov.info` is generated and critical core/domain/Cubit paths are covered as specs progress.
4. **Obfuscated Release Builds** (when preparing releases):
   ```bash
   flutter build appbundle --release --obfuscate --split-debug-info=build/app/outputs/symbols/android
   flutter build ipa --release --obfuscate --split-debug-info=build/app/outputs/symbols/ios
   ```
5. **Secret & Artifact Hygiene**:
   - Confirm `.env*`, `android/key.properties`, `*.jks`, `*.keystore`, and `build/app/outputs/symbols/` are gitignored and never committed.
   - Confirm `PrettyDioLogger` is disabled in release builds (`kDebugMode`).

## Deliverable Format
- **Pipeline Table**: `Gate | Command | Status | Notes`
- **Gaps / Recommendations**: minimal high-impact CI improvements aligned with `SYS-06`
