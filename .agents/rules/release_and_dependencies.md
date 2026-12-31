---
trigger: model_decision
description: Flutter/Dart SDK compatibility, dependency governance, Firebase/platform hygiene, and backward-compatible storage upgrades. Apply when touching pubspec.yaml, release builds, CI, or persisted schemas.
---

# Release Engineering & Dependency Governance Rules

- **REL-01 (SDK Parity)**: Keep code and package constraints compatible with Fitrix's Dart SDK (`^3.9.2`) and `flutter_lints: ^6.0.0`.
- **REL-02 (Dependency Governance)**: Never add or upgrade a pub package without explicit user approval (`SYS-06`). Check SDK/existing-package alternatives first. During `SPEC-00`, audit unused or commented-out dependencies in `pubspec.yaml` (e.g., `awesome_dialog`, `auto_size_text`, `tutorial_coach_mark`, `rename` in runtime deps) and remove unused ones only in a dedicated dependency commit.
- **REL-03 (Environment & Secret Hygiene)**: Never commit `.env*`, `android/key.properties`, `*.jks`, `*.keystore`, or raw service-account credentials. Load environment values cleanly via `flutter_dotenv` only for non-secret runtime config.
- **REL-04 (Backward-Compatible Upgrades)**: Changes to Hive adapter `typeId`s, `AppPrefs` keys, notification payloads, or deep-link arguments must remain backward-compatible with older installed app versions.
- **REL-05 (Separate Dependency Changes)**: Never bundle package upgrades or removals into feature refactoring diffs.
- **REL-06 (Platform Build Checks)**: For native/plugin-touching changes, verify the affected platform configuration (Android Gradle / iOS Podfile / permissions / Firebase config) remains consistent.
