---
name: post-feature-performance-review
description: Mandatory Stage 3 post-feature performance review gate for Fitrix. Audits UI isolate CPU work, BlocSelector/BlocBuilder rebuild scope, zero Widget _build* helpers, request stale/cancel/debounce/dedup guards, Cubit/Bloc/widget disposal leaks, Skeletonizer, lazy lists, image decode bounds, and overflow safety before completing any feature or update.
---

# Post-Feature Performance Review (`Fitrix` — Stage 3 Gate)

Execute automatically at **Stage 3** of `.agents/rules/delivery_pipeline.md` (`DEL-04`) after Stage 2 tests pass, BEFORE declaring any new feature or existing-feature update complete.

## Audit Dimensions (Every New or Modified File)

1. **Main Isolate & CPU Budget**:
   - No synchronous heavy `jsonDecode`/`jsonEncode`, large list sorting, or complex regex over unbounded strings on the UI isolate.
   - Zero I/O, timers, subscriptions, controller initialization, or heavy allocations inside `build()`.
2. **Widget Tree & Rebuild Efficiency**:
   - `BlocSelector(() => ...)` / `BlocBuilder<T>` wraps only the smallest reactive leaf — never an entire screen or heavy static layout.
   - Static subtrees use `const` constructors.
   - Zero `Widget _build*()` helper methods (`MOD-05`, `REV-05`); discrete sub-sections are dedicated widget classes under `views/widgets/`.
3. **Network, Debounce, Dedup & Stale/Cancel Guards**:
   - Screen GETs use Dio `CancelToken` (`ApiService`) or monotonic request ID (`ApiService`) to discard stale responses (`CAN-01..05`).
   - Search/free-text inputs debounce typing and skip identical duplicate requests.
   - Mutating actions guard against double-submit (`isSubmitting.value`, cooldown) and never auto-retry (`CAN-06`).
   - `isClosed` checked after every `await` before mutating `.obs`.
4. **Memory & Resource Lifecycle Leaks**:
   - Every owned `TextEditingController`, `FocusNode`, `ScrollController`, `AnimationController`, `Timer`, and `StreamSubscription` has a verified `dispose()` or `close()` owner.
   - `Cubit/Bloc` instances registered via `get_it DI module` (or explicitly deleted/disposed if manually pushed).
5. **Rendering, Lists, Images & Overflows**:
   - Potentially large lists use lazy builders (`ListView.builder`, `SliverList`, `GridView.builder`).
   - Complex loading states use `Skeletonizer` (`UI-06`).
   - Images set decode bounds (`cacheWidth`/`cacheHeight` for `Image.asset`/`Image.file`, `memCacheWidth`/`memCacheHeight` for `CachedNetworkImage`).
   - Avoid unnecessary `Opacity`/`saveLayer` inside scrolling rows; zero `RenderFlex` overflows across phone, tablet, RTL/LTR, long text, and text scale 1.3.

## Hard Rules
- Fix every `BLOCKER` and `MAJOR` finding immediately and re-run `flutter analyze` + affected `flutter test`.
- Output the findings table below even when clean (report `None` if zero issues).

## Deliverable Format
| Severity | File:Line | Finding | Fix / Status |
| --- | --- | --- | --- |
