---
name: "flutter-screen"
description: "Implement a new feature screen following VNASA Flutter guidelines: thin Page widget, Cubit-based logic, service call, typed states, error handling."
---
# Skill: Flutter Screen Implementation

## Goal
Implement a complete feature screen: Page widget + Cubit + Service call + Freezed states + error handling.

## Steps

1. **Identify the feature** and read neighboring pages/cubits in the same directory for style reference.

2. **Create the model/DTO** in `lib/models/{feature}/`:
   - Use `@freezed` + `@JsonSerializable` for API response models.
   - Run `flutter pub run build_runner build --delete-conflicting-outputs` after.

3. **Create or extend the API service** in `lib/services/`:
   - Extend `BaseApiService`.
   - One method per API call; wrap in try/catch → `getError(e)`.
   - Parse response with `XxxDto.fromJson(response.data['data'])`.

4. **Create the Cubit** in `lib/logic/cubits/{feature}/`:
   - `{Feature}Cubit` extends `Cubit<{Feature}State>`.
   - State with Freezed: `initial`, `loading`, `success({required XxxDto data})`, `error({required AppErrorDto error})`.
   - Emit `loading` before async; emit `success` or `error` after.
   - Constructor injection for services.

5. **Create the Page widget** in `lib/ui/pages/{feature}/`:
   - Page: `StatelessWidget` wrapping `BlocProvider` + inner view.
   - Inner view: `BlocConsumer` — `listener` for navigation/snackbar; `builder` for UI.
   - No business logic in `build()`.

6. **Register in GetIt** (`initialize_dependencies.dart`):
   - Service: `registerSingleton` (if stateless).
   - Cubit: `registerFactory`.

7. **Add route** in `navigation/` and update the appropriate navigator.

8. **Add i18n strings** in `lib/l10n/intl_en.arb` (and `intl_vi.arb`).
   - Run `flutter pub run intl_utils:generate`.

9. **Verify**:
   ```bash
   dart format .
   flutter analyze
   flutter test
   ```

## Short checklist
- Thin Page widget (no logic in `build()`).
- Cubit emits `loading` → `success`/`error`.
- Error caught and emitted — not swallowed.
- DTO uses Freezed + `fromJson`.
- i18n strings for user-visible text.
- Registered in GetIt.
- Route added to navigator.
