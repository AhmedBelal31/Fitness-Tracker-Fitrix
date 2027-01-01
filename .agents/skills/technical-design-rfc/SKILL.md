---
name: technical-design-rfc
description: Draft a concise 1-page Staff-level technical design / RFC before implementing high-risk or cross-cutting Fitrix changes such as auth/token refresh, payments, offline caching, notifications/deep links, multi-module refactors, or new dependencies.
---

# Technical Design / RFC Workflow (`Fitrix`)

Run **before** writing code at Stage 0 (`DEL-01`) when a change is high-risk, irreversible, or spans multiple modules.

## When to Trigger
- Authentication, session, OTP, `ApiService`, `AuthInterceptor`, or `TokenManager`
- Payments, fees, or financial requests
- New caching/offline persistence strategy (`HiveService / AppPrefs keys`)
- Push notifications, deep links, or WebView changes
- Explicit multi-module refactor or adding/replacing a pub dependency (`SYS-06`)

## Required 1-Page RFC Sections
1. **Context & Goal**: Problem statement and measurable success criteria.
2. **Non-Goals**: What is explicitly out of scope (e.g., untouched legacy modules).
3. **Options Considered** (at least 2 options + trade-offs table: simplicity, risk, testability, maintenance, compatibility).
4. **Chosen Design**:
   - Clean Architecture + flutter_bloc flow (`get_it DI module → Controller → Repository → Provider → Model`)
   - State transitions & error/retry/cancellation semantics (`Either<Failure, T>`, `Failure`, `CAN-*`)
   - Backward compatibility & migration plan for already-installed versions (`REL-05`)
   - Rollback plan (how to revert safely if production metrics degrade)
5. **Cross-Cutting Impact**:
   - Security & privacy (`post-feature-security-review`)
   - Performance (`post-feature-performance-review`)
   - Observability (`OBS-01..06`: `Logger`, `Logger (package:logger)`, zero PII)
   - Accessibility & RTL/LTR (`A11Y-01..06`, `UI-04..05`)
6. **Stage 0 File Map**: Exact files to add/modify (each `<= 150` lines, one primary class).
7. **Test Strategy**: Unit, controller, widget, and regression/characterization coverage.
8. **Open Questions**: Unknowns labeled `"Unknown: needs confirmation"`.

## Hard Stop
Wait for explicit user approval of the chosen option and file map before modifying production code.
