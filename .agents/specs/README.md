# Fitrix Full-App Refactoring Specs Roadmap

Every refactoring step is executed one spec at a time following `.agents/rules/delivery_pipeline.md` (Stages 0–5), verified with `dart format`, `flutter analyze`, and `flutter test`, then committed and pushed via the personal GitHub account (`AhmedBelal31` / `github-personal`).

## Status Legend
- `[ ]` Remaining
- `[~]` In Progress
- `[x]` Done (verified, committed, and pushed)

## Phase 0 — Engineering Foundation
- [x] **`.agents/` Setup**: Rules (20, incl. `multi_theme_system.md` & `realtime_signalr_notifications.md`), Skills (25, incl. `multi-theme-audit`, `dio-networking-audit`, `realtime-signalr-audit`, `hive-cache-migration`, `bloc-state-audit`, `ci-cd-production-pipeline`), `AGENTS.md`, personal git identity, and this specs roadmap.

## Ordered Refactoring Specs

| ID | Scope | Files (approx.) | Status | Key Focus / Known Debt to Fix |
| --- | --- | ---: | :---: | --- |
| `SPEC-00` | Core Infrastructure (`lib/core/`) | ~70 | `[~]` | **Parts 1–3 Done**: Flutter `3.47.4` CI parity + analyzer gate, `AppLogger`, `CancellableRepo`, `ApiService` 30s timeouts, `ApiEndpoints.chatHubUrl`, `HiveService`, `SignalRService`, `ThemeCubit` (`EnumName`), `SnackBarManager`, `AuthInterceptor` single-flight `Completer` refresh + retry-once guard, `RepositoryHelper` cancel handling, `ServerFailure` HTML sanitization & `AppLogger`, **`TokenManager` migrated to `flutter_secure_storage` (`SecureTokenStore`) with legacy plaintext migration & zero raw token logging**, 22 passing unit tests. **Part 4 Remaining**: localize `DarkThemeVariant`, split oversized `dio_helper.dart`, `app_colors.dart`, `styles.dart`, `app_theme.dart`, audit unused `pubspec.yaml` deps. |
| `SPEC-01` | App Entry & Splash (`main.dart`, `fitrix_app.dart`, `features/splash`) | 6 | `[ ]` | Clean startup orchestration, safe init error handling, `ScreenUtilInit` boundary, splash routing & tests. |
| `SPEC-02` | Auth (`features/auth`) | 62 | `[ ]` | Clean layer boundaries, secure token handling, form validators, `Either<Failure, T>`, modular widgets (`<= 150L`), AR+EN L10n, Cubit + widget tests. |
| `SPEC-03` | Host & Navigation Shell (`features/host`) | 10 | `[ ]` | Bottom nav shell, route-scoped `BlocProvider`s, lifecycle hygiene, widget decomposition & tests. |
| `SPEC-04` | Home (`features/home`) | 37 | `[ ]` | Remove business logic from UI, `Skeletonizer` loading, `BlocSelector` scoping, modular widgets, stale/cancel guards & tests. |
| `SPEC-05` | Exercises (`features/exercises`) | 44 | `[ ]` | Search/filter request cancellation + monotonic ID guard, lazy lists, image decode memory bounds, modular widgets & tests. |
| `SPEC-06` | Workout (`features/workout`) | 25 | `[ ]` | Timer/controller disposal, state immutability, audio/confetti/animation lifecycle, unit & widget tests. |
| `SPEC-07` | Progress (`features/progress`) | 29 | `[ ]` | Chart widget isolation, date/number formatting, empty/error states, modular widgets & tests. |
| `SPEC-08` | Profile (`features/profile`) | 52 | `[ ]` | Split oversized screens, image picker/cropper error handling, Hive cache sync & logout clearing, tests. |
| `SPEC-09` | Notifications (`features/notifications`) | 10 | `[ ]` | FCM/local notification dedup, permission handling, list pagination/cancel safety, tests. |
| `SPEC-10` | Chat & SignalR (`features/chat`) | 8 | `[ ]` | SignalR stream cleanup, reconnect resilience, message deduplication, disposal safety, tests. |
| `SPEC-11` | Trainer & Trainees (`features/trainer`, `features/trainees`) | 39 | `[ ]` | Merge/clarify boundaries, Clean Arch + DI module hygiene, modular widgets, tests. |
| `SPEC-12` | Trainer Requests (`features/trainer_requests`) | 12 | `[ ]` | Double-submit mutation guards, status transitions, AR+EN L10n, tests. |
| `SPEC-13` | User Requests (`features/user_requests`) | 15 | `[ ]` | Double-submit mutation guards, status transitions, AR+EN L10n, tests. |

## Progress Tracker
- **Completed**: `.agents/` Setup + `SPEC-00` Parts 1–3 (0 / 14 full specs closed; `SPEC-00` In Progress)
- **Next Up**: `SPEC-00` Part 4 (`DarkThemeVariant` L10n, theming splits, `dio_helper.dart` split, unused deps audit)
- **Remaining**: `SPEC-00` (Part 4) + `SPEC-01` through `SPEC-13`
