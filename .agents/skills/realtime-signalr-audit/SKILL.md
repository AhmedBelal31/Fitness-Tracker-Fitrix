---
name: realtime-signalr-audit
description: Production audit workflow for Fitrix's SignalR (signalr_netcore), Firebase Cloud Messaging, and local notifications lifecycle. Verifies hub URL constants, fresh accessTokenFactory, reconnect backoff, handler/stream cleanup, logout disconnect, and background handler safety.
---

# Realtime SignalR & Notifications Audit (`Fitrix`)

Audit `lib/core/services/signalr_service.dart`, `lib/core/helpers/notification_service.dart`, `lib/features/chat/`, and `lib/features/notifications/` against `.agents/rules/realtime_signalr_notifications.md` (`RT-01..06`).

## Checks
1. **Hub URL & Dependency Injection**:
   - Zero hardcoded `https://...` hub URLs inside `SignalRService` (must live in `ApiEndpoints`).
   - `TokenManager` injected via constructor (not static `TokenManager.instance` calls) so unit tests stay deterministic.
2. **Fresh Token & Reconnect Safety**:
   - `accessTokenFactory` fetches the freshest valid token on every connect/reconnect rather than capturing a stale string once.
   - Bounded retry delays with no permanent `_connectionFailed = true` latch blocking future reconnects after transient offline states.
   - Explicit connection state enum (`disconnected`, `connecting`, `connected`, `reconnecting`).
3. **Handler & Stream Cleanup**:
   - Verify `.off(...)` is called before re-registering `.on(...)` or on disconnect/dispose so duplicate listeners never stack across reconnects.
   - Verify all owned `StreamController`s and `StreamSubscription`s close cleanly and guard `if (!controller.isClosed)`.
4. **Logout & App Lifecycle**:
   - Logout disconnects SignalR and clears cached chat state.
   - `AppLifecycleState.resumed` reconnects idempotently without opening duplicate connections.
5. **FCM & Local Notifications**:
   - `@pragma('vm:entry-point')` background handler is top-level, minimal, and free of `BuildContext`/UI dependencies.
   - Permission denial fails gracefully without blocking app flows.
   - Notification taps deduplicate and wait until router/navigator is ready.
   - Zero FCM tokens or sensitive message bodies logged in production.

## Deliverable Format
- **Findings Table**: `File:Line | Severity | Rule ID | Issue | Fix`
- **Lifecycle Matrix**: Connect / Reconnect / Duplicate Listener / Background / Logout
