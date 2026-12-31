---
trigger: model_decision
description: SOLID principles, 80-120 line target (<= 150 strict budget), and modular decomposition of widgets, Cubits/Blocs, repositories, and services. Apply when creating files or modifying files approaching 120-150 lines.
---

# File Size & Single Responsibility Rules (SOLID)

- **MOD-01 (Line Budget)**: Target **80–120 lines** per Dart file; strictly **do not exceed 150 lines**.
  - Explicit exceptions: generated files (`lib/generated/**`, `*.g.dart`), route registries (`routes.dart`, `app_router.dart`), comprehensive test files, and untouched legacy files outside the active spec scope.
- **MOD-02 (Single Responsibility)**: Every class, widget, Cubit/Bloc, repository, service, and file has one cohesive responsibility and one reason to change.
- **MOD-03 (Repository & DataSource Modularization)**: When a repository or data source exceeds ~150 lines or handles multiple sub-domains/response shapes, split parsing, error mapping, or sub-domain calls into focused collaborators.
- **MOD-04 (Cubit/Bloc Modularization)**: Keep `Cubit`/`Bloc` focused on state orchestration. Delegate validation rules, formatting, mapping, and multi-step side effects to dedicated domain use cases, validators, or helpers.
- **MOD-05 (Widget Decomposition)**: Every UI screen, dialog, or bottom sheet must be decomposed into focused custom widget files under `presentation/widgets/` (one primary widget per file). Do NOT use private helper methods returning `Widget` (e.g., `Widget _buildHeader()`). Small private non-widget helpers for value formatting/resolution are acceptable.
- **MOD-06 (Service & Theme Modularization)**: Split multi-purpose services or oversized token files (like `app_colors.dart` / `styles.dart` during `SPEC-00`) into focused, cohesive files with zero duplication.
