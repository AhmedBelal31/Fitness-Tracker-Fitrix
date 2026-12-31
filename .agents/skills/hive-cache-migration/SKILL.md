---
name: hive-cache-migration
description: Safe production workflow for Fitrix's HiveService, AppPrefs (SharedPreferences), and flutter_secure_storage. Covers unique typeId stability, backward-compatible adapter changes, box corruption recovery, logout invalidation, and PII-free cache logging.
---

# Hive, AppPrefs & Secure Storage Workflow (`Fitrix`)

Use whenever adding, modifying, or auditing cached models, Hive boxes, adapters, or `AppPrefs` keys. Aligns with `.agents/rules/offline_cache_resilience.md` (`CACHE-01..06`).

## Checks & Workflow
1. **Storage Boundary Check**:
   - Tokens, credentials, secrets → `flutter_secure_storage` (`TokenManager`) ONLY.
   - Non-sensitive user preferences/flags (locale, theme mode name, dark variant name) → `AppPrefs` (`SharedPreferences`).
   - Structured offline domain caches → `HiveService`.
2. **Adapter & Schema Safety**:
   - List all `@HiveType(typeId: ...)` across `lib/` and verify zero duplicate `typeId`s.
   - Never reuse or renumber an existing `typeId` or `@HiveField` index; only add new nullable/defaulted fields.
   - Keep generated `*.g.dart` files strictly in sync with `build_runner` (never hand-edit).
3. **Corruption & Startup Resilience**:
   - Wrap `Hive.openBox(...)` and adapter reads defensively: on corruption/schema mismatch, log a PII-free warning, delete & recreate the corrupted box, and fall back to fresh network data without crashing startup.
4. **Logout Invalidation Checklist**:
   - Confirm a single logout cleanup routine clears:
     - All user-scoped Hive boxes (`HiveService.clearAll()` / per-box clear)
     - All user-scoped `AppPrefs` keys (keeping non-user device prefs like locale/theme if intended)
     - `TokenManager` secure tokens
     - `SignalRService` active connection & chat caches
5. **PII-Free Cache Logging**:
   - Never log user names, emails, tokens, or full cached objects (e.g., flag `firstName`/`lastName` in `HiveService`).

## Deliverable Format
- **Storage Inventory**: Key/Box | Store | Sensitive? | Cleared on Logout?
- **Findings Table**: `File:Line | Severity | Rule ID | Risk | Fix`
