---
name: performance-audit
description: Run an evidence-based performance audit on a Fitrix screen or flow using Flutter DevTools profile-mode measurements before and after any optimization. Use when a screen janks, startup slows down, lists stutter, or memory grows.
---

# Performance Audit Workflow (`Fitrix`)

Evidence first: never optimize based on guesswork.

## Steps
1. **Define Scenario & Metric**: State the exact flow, flavor (`main_dev.dart` / `main_prod.dart`), device, and target metric (build/raster frame ms, dropped frames, parse ms, peak RSS/image memory, duplicate request count).
2. **Baseline Measurement**: Profile in `--profile` mode on a real device (avoid debug-mode timings). Record exact baseline numbers.
3. **Inspect Likely Bottlenecks**:
   - Over-broad `BlocSelector(() => ...)` wrapping large widget trees
   - Eager `Column` / `ListView(children: ...)` for large data instead of `ListView.builder` / `SliverList`
   - Unbounded image decoding (missing `cacheWidth`/`cacheHeight` or `memCacheWidth`/`memCacheHeight`)
   - Main-isolate JSON parsing or heavy list sorting
   - Duplicate API calls (missing dedup / cache / `isSubmitting` guard)
   - Uncancelled timers/subscriptions or leaked `Cubit/Bloc`s
4. **Apply Smallest Fix**: Change only what measurements justify; do not mix unrelated refactors (`SYS-03`).
5. **Re-Measure & Verify**: Re-run the exact same scenario in `--profile` mode and record before/after numbers. Run `dart format`, `flutter analyze`, and relevant `flutter test` to confirm unchanged behavior.

## Hard Stops
- No optimization without a measured baseline.
- Do not trade correctness or readability for unmeasured micro-optimizations.
- If nothing measurable is wrong, report that explicitly.

## Deliverable Table
| Finding | Evidence | Fix | Before | After |
| --- | --- | --- | --- | --- |

## Completion Checklist
- [ ] Scenario and metric defined
- [ ] Profile-mode baseline and post-fix numbers recorded
- [ ] Behavior unchanged (`flutter analyze` + `flutter test` quoted)
