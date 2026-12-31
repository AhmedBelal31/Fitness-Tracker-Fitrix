---
name: dependency-audit
description: Evaluate or plan safe pub dependency additions and upgrades in Fitrix while respecting CI's pinned Flutter version (3.47.4), SDK constraint (>=3.0.0 <4.0.0), documented version caps (e.g. syncfusion_flutter_pdfviewer), and iOS Swift Package Manager compatibility.
---

# Dependency Audit & Upgrade Workflow (`Fitrix`)

Follow `.agents/rules/release_and_dependencies.md` (`REL-01`, `REL-03`, `REL-06`) and `SYS-06`.

## Procedure
1. **Check Constraints First**:
   - Inspect `.github/workflows/ci.yml` (`FLUTTER_VERSION: "3.47.4"`).
   - Inspect `pubspec.yaml` SDK constraint (`>=3.0.0 <4.0.0`), `enable-swift-package-manager: true`, `dependency_overrides`, and inline version-cap comments (e.g., `syncfusion_flutter_pdfviewer`).
2. **Read-Only Audit**:
   ```bash
   flutter pub outdated
   ```
   Classify updates into: patch/minor safe updates, major breaking updates, and blocked updates (incompatible with CI Dart/Flutter or SPM).
3. **Evaluate Risk (For Any New or Major Package)**:
   - Can existing Dart/Flutter SDK or already-installed packages solve the need?
   - Last release freshness, license, Android AGP/Gradle impact, iOS SPM support, binary size impact.
   - Compatibility with sensitive clusters: Firebase (`firebase_core`, `firebase_crashlytics`, `firebase_messaging`, `firebase_analytics`), `freerasp`, `dio`/`get`, `camera`/MLKit.
4. **Propose Incremental Plan & Get Approval**:
   - Group related packages into small standalone changes (never mixed with feature code, `REL-06`).
   - Stop and ask explicit user approval before editing `pubspec.yaml` (`SYS-06`).
5. **Verify After Approved Upgrade**:
   ```bash
   flutter pub get
   flutter analyze
   flutter test
   flutter build apk --debug --flavor development -t lib/main_dev.dart
   ```
   (Run iOS build smoke check on macOS when native/SPM packages changed.)

## Hard Stops
- Never edit `pubspec.yaml` or run `flutter pub upgrade` without explicit user approval.
- Never remove documented version caps without verifying against CI's pinned Flutter version.
