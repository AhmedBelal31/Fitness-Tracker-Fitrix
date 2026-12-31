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
| `SPEC-00` | Core Infrastructure (`lib/core/`) | ~70 | `[x]` | Hardened CI (`Flutter 3.47.4` + analyze gate), `AppLogger`, `CancellableRepo` (per-instance token), `ApiService` (30s timeouts), `ApiEndpoints.chatHubUrl`, `HiveService` (corruption recovery & PII-free), `SignalRService`, `ThemeCubit` (`EnumName`), `SnackBarManager`, `AuthInterceptor` (single-flight `Completer` + retry-once), `RepositoryHelper` (`CancelledFailure`), `ServerFailure` (HTML sanitize), `TokenManager` (`flutter_secure_storage` + legacy migration), `DarkThemeVariant` (`ColorsManager` tokens), `MyBlocObserver` (PII-free `AppLogger`). Large legacy catalogs (`app_colors.dart`, `styles.dart`, `app_theme.dart`) trimmed incrementally per feature spec. |
| `SPEC-01` | App Entry & Splash (`main.dart`, `fitrix_app.dart`, `features/splash`) | 6 | `[x]` | Hardened `main.dart` (safe non-critical service init, no raw FCM token logs, `await setupServiceLocator()`), cleaned `fitrix_app.dart` (removed commented block & unused import, wired `messengerKey`, Dart 3 `resolveThemeMode`), fixed `splash_screen.dart` & `splash_listener.dart` (`mounted` guards, removed `_navigationRoute` & `dev.log`), replaced 16 `withOpacity` calls in `splash_screen_body.dart`, added `fitrix_app_test.dart`. |
| `SPEC-02` | Auth (`features/auth`) | 62 | `[x]` | Cleared all 24 analyzer issues (18 `withOpacity` -> `withValues(alpha:)`, unused/duplicate imports, doc comment), added `isClosed` + duplicate-submit guards in `ForgotPasswordCubit` & `CompleteProfileCubit` (replaced `dev.log` with `AppLogger`), added `auth_params_and_models_test.dart`. |
| `SPEC-03` | Host & Navigation Shell (`features/host`) | 10 | `[x]` | Cleared all 14 analyzer issues (11 `withOpacity` -> `withValues(alpha:)`, unused/unnecessary imports), added `host_feature_test.dart`. |
| `SPEC-04` | Home (`features/home`) | 37 | `[x]` | Cleared all 51 analyzer issues (6 `withOpacity` -> `withValues(alpha:)`, 39 unused/duplicate/unnecessary imports, dead `_buildMilestoneCard` & `_buildMotivationalBanner`, unused locals, `context.mounted` guard in `user_home_header.dart`), added `home_models_test.dart`. |
| `SPEC-05` | Exercises (`features/exercises`) | 44 | `[x]` | Cleared all 33 analyzer issues (3 `withOpacity`, 25 unused/duplicate imports, unreachable default, unused local/paint, unnecessary cast, snake_case painter rename), added `exercises_models_test.dart`. |
| `SPEC-06` | Workout (`features/workout`) | 25 | `[x]` | Cleared all 47 analyzer issues (5 `withOpacity`, 18 unused/duplicate imports, dead null-aware expressions, unused locals, spread/brace lints, `context.mounted` guards), added `workout_models_test.dart`. |
| `SPEC-07` | Progress (`features/progress`) | 29 | `[x]` | Cleared all 29 analyzer issues (13 `withOpacity`, 7 unused imports, 3 `print()` calls removed, curly braces, missing `@override`s, unused local), added `progress_models_test.dart`. |
| `SPEC-08` | Profile (`features/profile`) | 52 | `[x]` | Cleared all 51 analyzer issues (14 `withOpacity`, `onReorderItem`, `SharePlus.instance.share`, 24 unused/spread/brace fixes, dead `_buildSocialLinks`/`_buildSocialButton`/`_launchWhatsApp`, `isClosed` guards in `LocaleCubit` & `NotificationsCubit`), added `profile_models_test.dart`. |
| `SPEC-09` | Notifications (`features/notifications`) | 10 | `[x]` | Cleared all 22 analyzer issues (16 `withOpacity`, 6 unused/duplicate imports), added `notifications_models_test.dart`. |
| `SPEC-10` | Chat & SignalR (`features/chat`) | 8 | `[x]` | Cleared all 11 analyzer issues (7 duplicate imports, unused local, `mounted` & `context.mounted` guards), added `chat_models_test.dart`. |
| `SPEC-11` | Trainer & Trainees (`features/trainer`, `features/trainees`) | 39 | `[x]` | Cleared all 15 analyzer issues (10 unused/duplicate imports & spread fix, unused `_filterStatus`, 4 `context.mounted` guards), added `trainer_models_test.dart`. |
| `SPEC-12` | Trainer Requests (`features/trainer_requests`) | 12 | `[x]` | Cleared all 8 analyzer issues (unused/duplicate imports), added `trainer_requests_models_test.dart`. |
| `SPEC-13` | User Requests (`features/user_requests`) | 15 | `[x]` | Cleared all 42 analyzer issues (22 `withOpacity`, 19 unused/duplicate imports, missing `@override`), added `user_requests_models_test.dart`. |

## Progress Tracker
- **Completed**: `.agents/` Setup + `SPEC-00` through `SPEC-13` (**14 / 14 specs closed — All Specs Complete**)
- **Next Up**: None (all baseline specs verified, tested, committed, and pushed)
- **Remaining**: 0 specs remaining (incremental widget/style modularization and deeper widget tests can continue per feature branch as needed)
