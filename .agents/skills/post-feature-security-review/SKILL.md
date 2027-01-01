---
name: post-feature-security-review
description: Mandatory Stage 4 post-feature security review gate (OWASP MASVS) for Fitrix. Audits deep links/URLs/WebViews, input caps and HTML/payload sanitization, centralized auth (ApiService/AuthInterceptor/TokenManager), TokenManager / HiveService / AppPrefs secure storage, Logger (package:logger) PII/secret hygiene, secure runtime checks, and Android/iOS manifest safety before completing any feature or update.
---

# Post-Feature Security Review (`Fitrix` — Stage 4 Gate)

Execute automatically at **Stage 4** of `.agents/rules/delivery_pipeline.md` (`DEL-05`) after `post-feature-performance-review` passes, BEFORE declaring any new feature or update complete.

## Audit Dimensions (Every New or Modified File)

1. **Untrusted Input, URLs, Deep Links & WebViews**:
   - Enforce `https://` allowlists and exact host/path validation for external URLs (`open_url.dart`), deep links, and `flutter_inappwebview` navigation.
   - Reject `file://`, `javascript:`, `data:`, plain `http://`, and embedded URL credentials (`uri.userInfo.isNotEmpty`).
   - Apply input length caps before regex or parsing (prevents ReDoS / memory DoS).
2. **Defensive Deserialization & Output Sanitization**:
   - Validate response types/shapes; guard null/missing keys; clamp numeric ranges (`Retry-After`, pagination, durations) and cap collection lengths where unbounded.
   - Strip/reject HTML bodies (`<html`, `<!DOCTYPE`) and raw backend error details before surfacing messages in UI/snackbars (`API-05..06`).
   - Validate server-returned URLs/redirects before launching, copying, or sharing.
3. **Auth, Session & Mutation Safety**:
   - Auth headers injected centrally via `ApiService` / `AuthInterceptor` — zero manual token interpolation in feature code (`API-02`).
   - Verify auth/session guards on any newly reachable route or notification deep link (`AuthenticationService`).
   - Non-idempotent mutations (POST/PUT/PATCH/DELETE) never auto-retry (`API-07`, `CAN-06`).
4. **Secrets, Storage & Logging Hygiene**:
   - Zero hardcoded secrets, private keys, passwords, or tokens in source or test code (`DART-13`).
   - Sensitive credentials/tokens persisted ONLY via `TokenManager / HiveService / AppPrefs` secure storage — never plaintext `GetStorage` / `SharedPreferences`.
   - Zero tokens, passwords, OTPs, private keys, or unnecessary PII logged via `Logger (package:logger)` or sent in shared payloads (`API-08`).
5. **Runtime Protection & Platform Config** (when touched):
   - Keep `secure runtime checks` checks intact; never bypass certificate/TLS validation in production code (`dev_http_overrides.dart` strictly dev/debug only).
   - Inspect `AndroidManifest.xml` (`android:exported`, narrow `pathPrefix`, `android:autoVerify`) and iOS `Info.plist`/entitlements for minimal exposure.

## Hard Rules
- Fix every `BLOCKER` and `MAJOR` finding immediately and add a dedicated **regression test** for each fix.
- Re-run `flutter analyze` and relevant `flutter test` after fixes.

## Deliverable Format
| Severity | File:Line | Finding | Fix / Regression Test |
| --- | --- | --- | --- |
