---
trigger: model_decision
description: SignalR (signalr_netcore) real-time connection lifecycle, reconnect backoff, stream cleanup, Firebase Cloud Messaging, and local notifications rules. Apply when editing SignalRService, chat, or notifications.
---

# Realtime (SignalR) & Notifications Rules

- **RT-01 (No Hardcoded Hub URLs)**: Define SignalR hub URLs in `ApiEndpoints` (`lib/core/networking/api_constants.dart`). Never hardcode `https://...` inside `SignalRService`.

- **RT-02 (Injected Lifecycle & Token Refresh)**: Inject `TokenManager` into `SignalRService` (avoid hardwired `TokenManager.instance` calls) and fetch the freshest valid access token inside `accessTokenFactory` on every connect/reconnect rather than capturing a stale string once at initial connect.

- **RT-03 (State & Reconnect Safety)**:
  - Model connection state explicitly (`disconnected`, `connecting`, `connected`, `reconnecting`).
  - Use bounded automatic reconnect delays (exponential backoff + jitter where supported).
  - Never permanently latch a `_connectionFailed = true` flag that blocks future manual/lifecycle reconnect attempts after transient offline states.

- **RT-04 (Handler & Stream Cleanup)**:
  - Unregister hub handlers (`hubConnection.off(...)`) and close owned `StreamController`s / `StreamSubscription`s when the chat feature or service stops/disposes.
  - Guard all emitted events against closed controllers (`if (!controller.isClosed) controller.add(...)`).
  - Never leave duplicate `.on(...)` listeners registered across reconnects.

- **RT-05 (Logout & App Lifecycle)**:
  - Disconnect SignalR cleanly on logout and clear cached chat state.
  - Pause or reconcile connections cleanly when the app moves to background/foreground (`WidgetsBindingObserver`) when appropriate.

- **RT-06 (Firebase Messaging & Local Notifications)**:
  - Keep the `@pragma('vm:entry-point')` background message handler top-level, minimal, and free of UI/`BuildContext` assumptions.
  - Handle notification permission denial gracefully without blocking core app flows.
  - Never log FCM tokens or sensitive notification payloads in production.
  - Deduplicate foreground/background notification taps and guard navigation until the router/navigator is ready.
