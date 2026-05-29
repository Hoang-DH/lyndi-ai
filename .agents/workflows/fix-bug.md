---
description: "Diagnose and fix a bug in the Flutter app following VNASA conventions"
---
# Fix Bug

Diagnose and fix a bug in the VNASA Flutter app following conventions.

## Steps

1. **Understand the bug**: Read the error message, stack trace, or user-reported behavior.

2. **Locate the source**: Search for relevant code in the affected feature directory.

3. **Read surrounding code**: Understand the existing pattern, flow, and related files before making any changes.

4. **Identify root cause**: Trace the flow `Page → Cubit → Service → DTO`. Check:
   - Error swallowed in service (`catch (e) {}` with no throw).
   - Loading state never resolved (no `success`/`error` emitted after `loading`).
   - Wrong `fromJson` mapping (field name mismatch, wrong JSON key).
   - Null access without null check (`!` on nullable that is actually null).
   - Widget rebuilding when not expected (missing `buildWhen`).
   - Navigation from wrong context (using a disposed context).
   - GetIt not resolving the correct instance (factory vs singleton mismatch).

5. **Fix the issue**:
   - Apply the minimal change that addresses the root cause.
   - Follow existing code style in the feature directory.
   - Maintain `const`, null safety, and naming conventions.

6. **Add/update test**: Write a `blocTest` that reproduces the bug and verifies the fix.

7. **Verify**:
   ```bash
   dart format .
   flutter analyze
   flutter test
   ```
   If model files changed: `flutter pub run build_runner build --delete-conflicting-outputs` first.

8. **Document**: Add a brief comment if the fix addresses a non-obvious edge case or API quirk.
