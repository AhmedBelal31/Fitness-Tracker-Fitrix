---
trigger: model_decision
description: Safe spec-driven incremental refactoring rules for Fitrix modules, characterization tests, scope control, and commit/push hygiene. Apply when updating or refactoring existing code.
---

# Refactoring & Existing-Feature Update Rules

- **REF-01 (Spec-Driven Discipline)**: Refactor strictly one spec at a time following `.agents/specs/README.md` (`SPEC-00` core first, then feature by feature). Never silently refactor unrelated features in the same commit.
- **REF-02 (Full Refactor Sequence)**:
  `Analyze → Spec & File Map → Characterization Tests → Incremental Implement (Clean Arch + BLoC + Modular Widgets) → Unit/Widget Tests → Performance & Security Review → Format/Analyze/Test Gate → Update Specs Tracker → Commit & Push`.
- **REF-03 (Separate Moves from Logic)**: When possible, separate pure file moves/renames from behavioral changes. Preserve route names (`Routes`), route arguments, and public API contracts unless the spec explicitly changes them.
- **REF-04 (Strict Scope)**: Keep the diff focused on the active spec. Log unrelated tech debt discovered along the way inside the relevant future spec file or `.agents/specs/README.md`.
- **REF-05 (Quality Gates)**: Every refactored feature must pass `dart format --set-exit-if-changed`, `flutter analyze`, characterization + new unit/widget tests, Stage 3 performance review (`DEL-04`), and Stage 4 security review (`DEL-05`).
- **REF-06 (Commit & Push Hygiene)**: After each verified atomic step/spec, confirm local git identity is `ahmed belal <ahmedbelal1.exe@gmail.com>` with remote `github-personal`, commit cleanly, and push (`GIT-01`, `GIT-02`).
