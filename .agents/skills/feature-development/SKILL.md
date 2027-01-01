---
name: feature-development
description: Build a new feature, module, screen, dialog, or flow in Fitrix following Clean Architecture + flutter_bloc, Repository + typed Either<Failure, T>, get_it DI modules, ColorsManager/TextStyles, shared app bar widgets in lib/core/common_ui/widgets/, per-screen Directionality, AR+EN S.of(context) keys, tests, and the 6-stage delivery pipeline. Use when creating something new; for existing code use feature-refactoring.
---

# Feature Development Workflow (`Fitrix`)

Follow `.agents/rules/delivery_pipeline.md` (Stages 0–5) from start to finish so the feature ships production-grade on the first pass.

## Read First
- `.agents/AGENTS.md`, `delivery_pipeline.md`, `architecture.md`, `state_management.md`, `repository_api.md`, `ui_design_system.md`, `no_hardcoded_values.md`, `file_modularization.md`, `testing.md`.
- Reference modern modules for conventions: `lib/features/change_password/` (form + repository + `Either<Failure, T>` + full tests), `lib/features/welcome_party/` (dialog + `Skeletonizer` + widgets), `lib/features/login/` (parser/error mapper split).

## Workflow

```mermaid
flowchart TD
    S0["Stage 0: Spec, Contract & File Map"] --> S1["Stage 1: Data + Repo + Controller + Binding + Route + UI"]
    S1 --> S2["Stage 2: Unit & Widget Tests + dart format + flutter analyze"]
    S2 --> S3["Stage 3: post-feature-performance-review"]
    S3 --> S4["Stage 4: post-feature-security-review"]
    S4 --> S5["Stage 5: Final Sign-Off (no auto commit)"]
```

### Stage 0 — Pre-Code Design & File Map
0. Verify branch (`git branch --show-current`): must be `feature/<name>` created from updated `main` after `git pull` (`GIT-02`; if uncommitted changes exist before switching/pulling, confirm with the user first).
1. Confirm requirement, UI design/states (loading, empty, error, success), and backend API contract (path, method, params, success/error payloads). If unknown, ask and label `"Unknown: needs confirmation"`.
2. Search `lib/core/` and `lib/app/global_widgets/` to reuse existing utilities, colors (`ColorsManager`), styles (`TextStyles`), date formatters (`date_formats.dart`), and snackbars (`lib/core/helpers/snackbar_manager.dart`).
3. Lock the exact file map before coding (one primary class per file, 80–120 lines target, `<= 150` lines strict):
   - `lib/features/<feature>/data/data_sources/<domain>_provider.dart` (extends `ApiService` or uses `ApiService`)
   - `lib/app/data/models/<model>.dart` (plain Dart `fromJson`/`toJson`, nullable `?`)
   - `lib/features/<feature>/enums/<state_enum>.dart` (if needed)
   - `lib/features/<feature>/repositories/<feature>_repository.dart` + `<feature>_repository_impl.dart` (+ optional parser/error-mapper if > 150 lines)
   - `lib/features/<feature>/controllers/<feature>_controller.dart`
   - `lib/features/<feature>/bindings/<feature>_binding.dart`
   - `lib/features/<feature>/views/screens/<feature>_screen.dart`
   - `lib/features/<feature>/views/widgets/<widget>.dart` (one primary widget per file, zero `Widget _build*()`)

### Stage 1 — Clean First-Pass Implementation
1. **Endpoints & Keys**: Add paths to `lib/core/networking/api_constants.dart` (`ApiEndpoints`) and any storage/cache keys to `lib/core/helpers/app_prefs.dart` (`HiveService / AppPrefs keys`; include cache keys in `allCacheKeys`).
2. **Provider & Model**: HTTP calls only in the provider (auth/timeout/401 handled centrally by `ApiService`/`AuthInterceptor`). Plain Dart models with defensive null guards; no Freezed/`build_runner`.
3. **Repository**: Return `Future<Either<Failure, T>>` (`lib/core/helpers/repository_helper.dart`), decode JSON in repo, strip HTML error bodies, catch via `logger.e(...)` + `Failure.fromException(e)` (`lib/core/networking/error/failures.dart`). Never throw or return raw `Response`.
4. **Controller**: Extend `Cubit/Bloc`, inject repository via constructor, separate `Either<Failure, T>` from `Rx<StateEnum>`, guard `isClosed` after `await`, guard duplicate submits and stale responses, show errors via `lib/core/helpers/snackbar_manager.dart`, dispose resources in `close()`.
5. **Binding & Routing**: Register `Provider → Repository → Controller` in `get_it DI module` with `di.registerLazySingleton / registerFactory` (never re-register services from `main_common.dart`). Add route constant in `lib/core/routing/routes.dart` (`Routes`) and `GetPage` in `lib/core/routing/app_router.dart`.
6. **Localization (AR + EN)**: Add every user-facing string via the 4-step workflow in `local_keys.dart`, `lib/l10n/intl_en.arb`, `lib/l10n/intl_ar.arb`, consumed with `S.of(context).<key>`.
7. **UI**:
   - Wrap body in `Directionality(textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr, ...)`.
   - Use `shared app bar widgets in lib/core/common_ui/widgets/(isBackBar: true, isNotificationBar: false, title: S.of(context).<key>)` inside a `Column`.
   - Use `ColorsManager` (`kPrimaryRed` solid/flat without gradients, `kLightGrey15` icon/container bg), `TextStyles`, `arabicFont`/`.fontFamily` (no positive `letterSpacing` on Arabic), English digits/`englishFont`/`TextDirection.ltr` for all numbers & dates, and `Skeletonizer` for complex loading states.
   - Wrap only the smallest reactive widget in `BlocSelector`.

### Stage 2 — Automated Testing & Static Gate
1. Write unit tests under `test/features/<feature>/`: repository (success, empty, malformed, HTML error, `NetworkFailure`, `ServerFailure`, 429/503 if relevant) and controller (transitions, validation, failure snackbar/state, duplicate-submit, stale-response, `close()` disposal).
2. Write widget tests covering loading/empty/error/success, RTL/LTR, long-text overflow, and `textScaler: TextScaler.linear(1.3)`.
3. Run:
   ```bash
   dart format <changed_files>
   flutter analyze
   flutter test test/features/<feature>/
   ```

### Stages 3–5 — Review & Sign-Off
1. Run `.agents/skills/post-feature-performance-review/SKILL.md` and fix every `BLOCKER`/`MAJOR` finding.
2. Run `.agents/skills/post-feature-security-review/SKILL.md`, fix every `BLOCKER`/`MAJOR` finding, and add regression tests.
3. Re-run `dart format --set-exit-if-changed <changed_files>`, `wc -l <changed_lib_dart_files>`, `flutter analyze`, and `flutter test test/features/<feature>/`.

## Hard Stops
- Missing/ambiguous backend API contract: stop and ask.
- Need a new pub package: stop and ask (`SYS-06`).
- Temptation to refactor unrelated legacy modules: stop and note it in your final report (`SYS-02`).
- Never commit/push automatically (`GIT-01`).

## Completion Checklist
- [ ] All layers follow `ARCH-01..11`; `get_it DI module` + `Routes` + `AppPages` wired
- [ ] Every string localized in `intl_en.arb` and `intl_ar.arb`
- [ ] Per-screen `Directionality`, `shared app bar widgets in lib/core/common_ui/widgets/`, `ColorsManager`, `TextStyles`, English digits, `Skeletonizer`
- [ ] Zero `Widget _build*()` helpers; new/modified `lib/` files `<= 150` lines
- [ ] Stage 2 tests, Stage 3 perf review, Stage 4 security review all pass with quoted output
- [ ] No commit made without explicit user approval
