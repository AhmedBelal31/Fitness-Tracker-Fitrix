---
trigger: always_on
---

# Engineering System (always on)

Normative rules carry IDs (`OV-*`, `SYS-*`, `GIT-*`, `CMT-*`). Entry point: `.agents/AGENTS.md`.

## Architecture Override
- **OV-01** Fitrix uses **Clean Architecture (`data` / `domain` / `presentation`) + `flutter_bloc` (`Cubit` / `Bloc`) + `get_it` DI + `Dio` + `dartz` (`Either<Failure, T>`)**. All rules in `.agents/rules/` reflect the actual Fitrix stack and override generic templates that conflict with it.

## Process & Change Discipline
- **SYS-01** Before editing, read `.agents/AGENTS.md`, `.agents/rules/delivery_pipeline.md`, and the `.agents/rules/*` files relevant to the task.
- **SYS-02** **Spec-Driven Refactoring Rule**:
  - When refactoring a feature, follow its spec under `.agents/specs/` strictly — one feature/spec at a time (`core` first, then features in roadmap order).
  - Do NOT perform unrelated refactors outside the active spec. Keep pure file moves/renames separate from logic changes.
  - Every refactored or new feature MUST use clean `data → domain → presentation` boundaries, typed `Either<Failure, T>` via `RepositoryHelper`, modular widgets (`<= 150` lines, zero `Widget _build*()`), and unit/widget tests.
- **SYS-03** Preserve behavior on bug fixes and refactors unless a behavior change is explicitly approved in the spec.
- **SYS-04** Verification is mandatory. Never claim code is fixed, complete, tested, verified, or production-ready without running `dart format`, `flutter analyze`, and relevant `flutter test` commands and quoting the actual results.
- **SYS-05** Inspect the actual codebase before assuming names, endpoints, APIs, or behaviors. Never invent contracts or package capabilities. Label unknowns `"Unknown: needs confirmation"`.
- **SYS-06** Do not add a new pub dependency without explicit user approval and a stated reason. Check SDK capabilities and existing packages in `pubspec.yaml` first.

## Git Identity, Commit & Push Hygiene
- **GIT-01** Before every commit, verify local git identity is the personal account (`AhmedBelal31`) so GitHub contributions are counted:
  - `git config --local user.name` → `ahmed belal`
  - `git config --local user.email` → `ahmedbelal1.exe@gmail.com`
  - `git remote -v` → `git@github-personal:AhmedBelal31/Fitness-Tracker-Fitrix.git`
- **GIT-02 (Commit & Push Per Completed Unit)** After completing and verifying each atomic refactoring step/spec, commit with a clear conventional commit message (`chore(agents): ...`, `refactor(core): ...`, `refactor(auth): ...`, `test(auth): ...`) and push to `origin` (`github-personal`) right away.
- **GIT-03** Never run destructive git commands (`reset --hard`, `push --force`, `clean -fd`, `branch -D`) or discard uncommitted user changes without explicit approval.
- **GIT-04** Always update `.agents/specs/README.md` status (Done / In Progress / Remaining) as each spec progresses.

## Comments
- **CMT-01** Comment only the non-obvious WHY (domain constraint, platform/framework workaround, security/performance invariant). Never add structural comments (`// Container`, `// Header`, `// CustomPaint`) or comments that merely restate the code.
