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
- **Completed**: Phase 0 (`.agents/` Setup) + Phase 1 (`SPEC-00` through `SPEC-13`, 14 / 14 specs closed) + Phase 2 (Production Hardening, Security, SOLID & Performance Refactoring Waves 1–7)
- **Next Up**: None (all baseline & Phase 2 hardening waves verified, tested, committed, and pushed)
- **Remaining**: Optional incremental UI polish (legacy `Colors.*` / `isDark ?` multi-theme token migration & remaining `>150`-line file splits)

## Phase 2 — Production Hardening, Security, SOLID & Performance Waves

| Wave | Commit | Status | Summary |
| --- | --- | :---: | --- |
| Wave 1 | `9d9fe2b` | `[x]` | Fixed `AuthInterceptor.onResponse` 401 refresh bug (under `validateStatus < 500`), refactored `ApiService` DI & hardened `PrettyDioLogger`, bounded `NTP.now()` timeout, registered core singletons in DI, extracted `FirebaseTokenService`, fixed `NotificationService` daily cancel ID bug & listener leak/dispose, cleared SignalR handlers on disconnect, unified `ApiEndpoints.serverBaseUrl`, removed duplicate `ServerFailureWithFields`, hardened `AndroidManifest.xml` (`allowBackup=false`, `fullBackupContent=false`, `usesCleartextTraffic=false`). |
| Wave 2 | `4fd8432` | `[x]` | Eliminated all 197 raw/PII `dev.log`/`log`/`print` calls across `lib/`, added `AuthRepository.refreshSession()`, refactored `AuthRepositoryImpl` to extend `RepositoryHelper`, decoupled `AuthCheckCubit` from `Dio`, added `auth_check_cubit_test.dart`. |
| Wave 3 | `c93b4a6` | `[x]` | Fixed singleton Cubit lifecycle crashes (`ChangePasswordCubit`, profile `NotificationsCubit`, `AchievementsCubit` -> `registerFactory`), fixed `TrainerHomeScreen` & `Routes.selectSection` provider leaks, hardened `AppRouter` with `_readArg<T>` fallback to `ErrorScreen`, hardened `SnackBarManager` (`context.mounted` + localized dismiss label), added `app_router_test.dart`. |
| Wave 4 | `f8f098f` | `[x]` | Added pure-Dart `CancelSignal` + `CancelSignalDioX` + `SafeEmitMixin` (`cancelToken`, `cancelSignal`, `nextRequestId`, `isCurrentRequest`, `safeEmit`, `close`), added `Equatable` to all 11 Cubit state files, hardened all async Cubits with `isClosed`/stale-response/duplicate-submit/`CancelledFailure` guards, added `cubit_safety_mixin_test.dart` & `chat_cubit_test.dart`. |
| Wave 5 | `7ee2fe6` | `[x]` | Moved all 12 `*_repository_impl.dart` files from `domain/` to `data/repositories/` and updated all DI module imports (0 infra imports remaining in `domain/`). |
| Wave 6 | `4c6fcfd` | `[x]` | Added `memCacheWidth`/`memCacheHeight` bounds on `CachedNetworkImage`, added `RepaintBoundary` around animated overlays/painters/charts, DRYed `TrainerRepositoryImpl`, `TrainerRequestsRepositoryImpl`, and `ChatRepositoryImpl` via `RepositoryHelper`, eliminated all 39 `Widget _build*()` helpers across 21 files. |
| Wave 7 | `4e140dd` | `[x]` | Full static audit (0 raw logs, 0 repo impls in domain, 0 infra imports in domain, 0 missing `Equatable`, 0 missing `isClosed`, 0 `Widget _build*()`, 1 canonical `ServerFailureWithFields`, 862/862 ARB parity), `dart format` clean (739 files), `flutter analyze` (0 issues), all tests passing. |
| Wave 8 | `HEAD` | `[x]` | Release hardening: Android `namespace = "com.fitrix.gym"` + moved `MainActivity.kt`, Gradle `8.14` / AGP `8.11.1` / Kotlin `2.2.20`, R8/ProGuard (`isMinifyEnabled`, `isShrinkResources`, `proguard-rules.pro`), strict release signing guard, global `AppErrorHandler` + tests, strict CI format+analyze gates, obfuscated release APK built & verified (`77.7MB`). Chat (`lib/features/chat/`) excluded per user request. |
