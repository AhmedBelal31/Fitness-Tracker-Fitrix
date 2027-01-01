---
trigger: model_decision
description: Hive, AppPrefs (SharedPreferences), flutter_secure_storage caching contracts, logout invalidation, corruption recovery, and app lifecycle resilience rules. Apply when adding/modifying cached data, Hive boxes, prefs, or app resume handling.
---

# Offline, Caching & Lifecycle Resilience Rules

- **CACHE-01 (Explicit Cache Contract)**: Before caching any API response in `HiveService` or `AppPrefs`, state clearly: source of truth, TTL/staleness window, invalidation trigger, and offline fallback behavior.
- **CACHE-02 (Logout Invalidation)**: Maintain a single logout-cleanup routine clearing all user-scoped Hive boxes, `AppPrefs` user keys, secure tokens (`TokenManager`), and SignalR chat state so switching accounts never leaks stale user data.
- **CACHE-03 (Corruption & Upgrade Safety)**: Treat persisted Hive/SharedPreferences payloads as untrusted across app upgrades. Wrap box opening and JSON decoding defensively; if a box or entry is corrupted, evict/recreate it, log a PII-free warning, and fall back to a fresh network fetch — never crash on startup.
- **CACHE-04 (Sensitive Data Boundary)**: NEVER cache access/refresh tokens, passwords, or sensitive credentials in plaintext `Hive` or `SharedPreferences`. Sensitive tokens live strictly in `flutter_secure_storage` via `TokenManager`.
- **CACHE-05 (Schema & Adapter Discipline)**: Keep Hive adapter `typeId`s unique and registered once at startup before opening boxes; never reuse or renumber an existing `typeId`.
- **CACHE-06 (App Lifecycle & Process Death)**: Handle `AppLifecycleState.resumed` without firing duplicate concurrent refreshes, and never assume in-memory Cubit/Bloc state survives OS background process death.
