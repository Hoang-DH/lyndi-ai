---
description: "Review Flutter code changes against VNASA Flutter conventions and provide structured feedback"
---
# Code Review

Review Flutter/Dart code changes against VNASA conventions and provide feedback.

## Steps

1. **Read the diff**: Understand what changed and which feature/module is affected.

2. **Check layer boundaries** (rules 03–10, 14):
   - Page/Widget: no business logic in `build()`; no direct service calls.
   - Cubit: contains all use-case logic; emits `loading` → `success`/`error`.
   - Service: extends `BaseApiService`; only HTTP + response parsing; no state.
   - Model/DTO: data structure only; no UI or business logic.

3. **Check Dart/Flutter conventions** (rule 02):
   - Sound null safety; no `!` without justification.
   - `const` on widgets and compile-time values.
   - `final` on single-assignment variables.
   - No `var` where type is clear.
   - No `print()` — use `dart:developer` `log()`.
   - No wildcard imports.

4. **Check state management** (rule 03):
   - Cubit emits `loading` before async operations.
   - Error caught and emitted — not swallowed.
   - `BlocListener` for side effects; `BlocBuilder` for UI rebuild.
   - `buildWhen`/`listenWhen` used to limit unnecessary rebuilds.

5. **Check performance**:
   - No heavy computation in `build()`.
   - `const` widgets used where possible.
   - `ListView.builder` for long lists — not `Column` with mapped children.
   - `ScreenUtil` used for sizing — no hardcoded pixels.

6. **Check naming conventions** (rule 12):
   - Page: `*Page`; Widget: descriptive noun; Cubit: `*Cubit`; State: `*State`; DTO: `*Dto`.
   - Boolean: `is*`, `has*`, `can*`.
   - No magic strings/numbers — use constants or enums.

7. **Check DRY** (rule 12):
   - Duplicated widget subtrees → extract to shared widget.
   - Duplicated logic (≥ 3 places) → utility function in `utils/`.

8. **Check error handling** (rule 10):
   - All service methods wrapped in try/catch → `throw getError(e)`.
   - Error states emitted — not ignored.
   - User-visible errors use i18n (ARB files).

9. **Check GetIt registration** (rule 08):
   - New services registered in `initialize_dependencies.dart`.
   - No `GetIt.instance.get<T>()` in `build()`.

10. **Check testing** (rule 11):
    - State transitions and non-trivial Cubit logic have unit tests.
    - Tests use `blocTest` with `expect`.

11. **Provide feedback**: List issues by severity:
    - **Must-fix**: layer violation, swallowed error, missing null safety.
    - **Should-fix**: missing `const`, hardcoded strings, no loading state.
    - **Suggestion**: naming improvement, extract widget.
