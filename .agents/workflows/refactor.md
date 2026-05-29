---
description: "Refactor existing Flutter code to improve quality, following VNASA conventions"
---
# Refactor

Refactor existing Flutter/Dart code to improve quality following VNASA conventions.

## Steps

1. **Understand the scope**: Confirm what to refactor and why — do not refactor beyond the requested scope.

2. **Read surrounding code**: Read the entire file and related files before changing anything.

3. **Identify targets** (based on code smells — rule 14):
   - God Widget or God Cubit (> 200 lines of logic).
   - Business logic in widget `build()`.
   - Direct service calls from widgets.
   - Swallowed exceptions.
   - Missing `loading`/`error` states.
   - Hardcoded strings instead of i18n.
   - Duplicate widget subtrees (≥ 3 places) → extract.
   - Deep nesting (`if` > 2 levels) → guard clause + extract method.
   - Missing `const`, `final`, null safety.

4. **Refactor incrementally**:
   - Extract private methods or widgets one at a time.
   - Move business logic from widgets into Cubit.
   - Replace service calls in widgets with Cubit methods.
   - Add Freezed states if Cubit uses raw booleans for state.

5. **Keep backward compatibility**: Do not break existing navigation or DI registrations.

6. **Run build_runner** if Freezed models were changed:
   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```

7. **Verify**:
   ```bash
   dart format .
   flutter analyze
   flutter test
   ```

8. **Add missing tests** for logic moved into Cubits during refactor.

## What NOT to refactor (unless requested)
- Working, stable widgets with no quality issues.
- Legacy patterns in untouched files.
- Entire modules just because a single method was changed.
