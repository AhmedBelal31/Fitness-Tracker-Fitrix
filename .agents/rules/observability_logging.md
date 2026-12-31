---
trigger: model_decision
description: Structured Logger usage, PII-free logging, expected vs unexpected error classification, and release diagnostics hygiene. Apply when adding logging, error handling, or release builds.
---

# Observability & Logging Rules

- **OBS-01 (Structured Logger Only)**: Use a centralized wrapper around `package:logger` (already in `pubspec.yaml`). NEVER use `print()` or `debugPrint()` in production code, and avoid scattered raw `dart:developer` `dev.log(...)` calls in refactored code.
- **OBS-02 (Expected vs Unexpected Errors)**: Expected user, network, or validation failures (`ServerFailure`, `ServerFailureWithFields`, 4xx responses, cancelled requests) are surfaced via UI/state or `SnackBarManager` — never logged as fatal crashes. Log unexpected invariant breaks, corrupted Hive/prefs state, and initialization failures with clear context and stack trace.
- **OBS-03 (Zero PII & Secrets in Logs)**: NEVER log access/refresh tokens, passwords, OTPs, emails, phone numbers, user names (e.g., avoid `Profile saved: ${profile.firstName} ${profile.lastName}` in `HiveService`), raw `Authorization` headers, or full user payloads.
- **OBS-04 (Release Hygiene)**: Gate `PrettyDioLogger` and verbose request/response body logs strictly behind `kDebugMode`.
- **OBS-05 (Signal-to-Noise Discipline)**: Do not emit logs inside `build()`, scroll listeners, SignalR heartbeats, or high-frequency animation/timer ticks.
- **OBS-06 (Crash Reporting Readiness)**: If Firebase Crashlytics is added in the future (requires explicit approval per `SYS-06`), route non-fatal reports through a single `CrashlyticsService` wrapper.
