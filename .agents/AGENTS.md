# AGENTS.md — Fitrix (`Fitness-Tracker-Fitrix`) Agent Entry Point

Flutter fitness tracking app using **Clean Architecture (`data` / `domain` / `presentation`) + `flutter_bloc` (`Cubit` / `Bloc`) + `get_it` DI + `Dio` + `dartz` (`Either<Failure, T>`)**. All detailed rules live in `.agents/rules/`, self-contained workflows live in `.agents/skills/`, and the full-app refactoring roadmap lives in `.agents/specs/`.

## Stack & Context
- **Framework / State / DI**: Flutter (Dart SDK `^3.9.2`), `flutter_bloc: ^9.1.1`, `equatable: ^2.0.7`, `get_it: ^8.2.0` (modular setup in `lib/core/di/modules/`).
- **Networking / Errors**: `ApiService` (`Dio` in `lib/core/networking/dio_helper.dart`) + `AuthInterceptor` + `TokenManager` + `RepositoryHelper` (`dartz` `Either<Failure, T>`).
- **Local / Realtime / Notifications**: `HiveService`, `AppPrefs` (`shared_preferences`), `flutter_secure_storage`, `SignalRService` (`signalr_netcore`), `firebase_messaging` + `flutter_local_notifications`.
- **Theming / L10n**: `ColorsManager`, `TextStyles`, `AppTheme`, `DarkThemeVariant`, `ThemeCubit`, `flutter_screenutil`, `flutter_intl` (`lib/l10n/intl_en.arb`, `lib/l10n/intl_ar.arb`, generated `S.of(context)`).
- **GitHub Identity**: Personal account `AhmedBelal31` (`ahmed belal <ahmedbelal1.exe@gmail.com>`) via SSH alias `github-personal`.

## Before Any Task
1. Read `.agents/rules/engineering_system.md` (`OV-*`, `SYS-*`, `GIT-*`, `CMT-*`) and `.agents/rules/delivery_pipeline.md` (`DEL-01..06`) — both are `always_on`.
2. Check `.agents/specs/README.md` to confirm the active spec, what is done, and what remains.
3. Read the relevant `.agents/rules/*.md` files:
   - `architecture.md` (`ARCH-*`) — Clean Architecture layers, `get_it` DI modules, `AppRouter`, zero cross-Cubit coupling
   - `state_management.md` (`STATE-*`) — `Cubit`/`Bloc`, `Equatable`, `BlocSelector`/`BlocBuilder`/`BlocListener`, `isClosed` guards
   - `repository_api.md` (`API-*`) — `ApiService`, `AuthInterceptor`, `RepositoryHelper`, `Either<Failure, T>`, `SnackBarManager`
   - `flutter_dart.md` (`DART-*`) — null safety, lifecycle, zero deprecations, clean imports
   - `file_modularization.md` (`MOD-*`) — SOLID, 80–120 line target (`<= 150` strict), zero `Widget _build*()`
   - `ui_design_system.md` (`UI-*`) — `ColorsManager`, `TextStyles`, RTL/LTR, `Skeletonizer`, image decode limits
   - `no_hardcoded_values.md` (`CONST-*`) — `ApiEndpoints`, `Routes`, `Assets`, AR+EN `intl_*.arb`
   - `responsive.md` (`RES-*`) — `ScreenUtil`, `LayoutBuilder`, overflow & text-scale `1.3` safety
   - `testing.md` (`TEST-*`) — plain Dart fakes, `Completer`, `di.reset()`, characterization & regression tests
   - `code_review.md` (`REV-*`) — 8-pass review order, severities, `<= 150`-line & `Widget _build*()` invariant
   - `request_cancellation.md` (`CAN-*`) — per-Cubit `CancelToken`, monotonic request-id guards, mutation safety
   - `refactoring.md` (`REF-*`) — spec-driven incremental refactor sequence & scope discipline
   - `observability_logging.md` (`OBS-*`) — `Logger`, zero `print()`/`debugPrint()`, PII-free logs
   - `accessibility.md` (`A11Y-*`) — touch targets, localized `Semantics`, contrast, text scale `1.3`, reduced motion
   - `offline_cache_resilience.md` (`CACHE-*`) — Hive/`AppPrefs` contracts, logout invalidation, corruption recovery
   - `release_and_dependencies.md` (`REL-*`) — SDK parity, dependency governance, secret hygiene
   - `realtime_signalr_notifications.md` (`RT-*`) — SignalR lifecycle, reconnect backoff, FCM/local notification safety
   - `multi_theme_system.md` (`THEME-*`) — Light + 5 `DarkThemeVariant`s, semantic tokens, safe `.name` persistence, WCAG contrast, theme rebuild scope
4. Follow the matching workflow in `.agents/skills/*/SKILL.md`:
   - `feature-development` | `feature-refactoring` | `specification` | `api-integration` | `testing` | `code-review` | `architecture-review` | `bug-investigation` | `post-feature-performance-review` | `post-feature-security-review` | `performance-audit` | `single-responsibility-file-modularization` | `responsive-design` | `request-cancellation` | `release-readiness` | `pre-commit-gate` | `technical-design-rfc` | `dependency-audit` | `localization-audit` | `multi-theme-audit` | `dio-networking-audit` | `realtime-signalr-audit` | `hive-cache-migration` | `bloc-state-audit` | `ci-cd-production-pipeline`
5. Run Stage 3 (`post-feature-performance-review`) and Stage 4 (`post-feature-security-review`) before Stage 5 sign-off, commit, and push (`DEL-04`, `DEL-05`, `DEL-06`).

## Facts Agents Must Not Get Wrong
- **Spec-Driven Refactoring (`SYS-02`, `REF-01`)**: Refactor one spec at a time following `.agents/specs/README.md` (`SPEC-00` core first). Always report what is finished and what remains.
- **No Static Global `CancelToken` (`CAN-01`)**: Replace legacy `CancellableRepo`'s static token with per-Cubit / per-request `CancelToken`s cancelled in `Cubit.close()`.
- **No Hardcoded Colors / Styles / Strings / URLs (`CONST-*`, `UI-*`)**: Always use `ColorsManager`, `TextStyles`, `ApiEndpoints`, `Routes`, and `S.of(context)` (`intl_en.arb` + `intl_ar.arb`).
- **No `Widget _build*()` Helpers (`MOD-05`, `REV-05`)**: Extract complex UI sections into dedicated widget files under `presentation/widgets/` (`<= 150` lines).
- **Zero PII / Tokens in Logs (`OBS-03`)**: Never log access/refresh tokens, emails, phone numbers, or user names. Route logs through `AppLogger` (`lib/core/common_ui/widgets/app_logger.dart` / `package:logger`). Gate `PrettyDioLogger` strictly behind `kDebugMode`.
- **Multi-Theme Coverage (`THEME-01..07`)**: Every refactored/new UI widget must support Light mode + all 5 `DarkThemeVariant`s (`classic`, `midnight`, `amoled`, `sunset`, `forest`) using semantic tokens — zero inline `Color(0x...)` or `isDark ?` ternaries.
- **Mandatory Commit & Push Hygiene (`GIT-01`, `GIT-02`)**: Before every commit, verify local `user.name` is `ahmed belal`, `user.email` is `ahmedbelal1.exe@gmail.com`, and `origin` is `git@github-personal:AhmedBelal31/Fitness-Tracker-Fitrix.git`. Push every completed verified commit so contributions count on GitHub.
- **Mandatory Verification (`SYS-04`)**: Never claim done/fixed/verified without running `dart format --set-exit-if-changed`, `flutter analyze`, and relevant `flutter test` and quoting actual results.

## What NOT to Do

| Don't | Do instead |
| --- | --- |
| Mix GetX / Riverpod / Provider into Fitrix | `flutter_bloc` (`Cubit`/`Bloc`) + `get_it` |
| Put API/Hive calls inside screens or Cubits | DataSources → Repositories (`Either<Failure, T>`) → Cubit |
| Share a static `CancelToken` across screens | Per-Cubit `CancelToken` cancelled in `close()` |
| Use `Widget _build*()` helpers or >150-line files | Dedicated widget files in `presentation/widgets/` |
| Use raw `ScaffoldMessenger.showSnackBar` | `SnackBarManager` (`ColorsManager` tokens) |
| Use `print()`, `debugPrint()`, or PII logs | `Logger` with zero tokens/PII |
| Hardcode URLs, colors, styles, or AR/EN strings | `ApiEndpoints`, `ColorsManager`, `TextStyles`, `S.of(context)` |
| Commit with work email `ahmed.belal@codenesslab.com` | Local `ahmed belal <ahmedbelal1.exe@gmail.com>` + `github-personal` |
