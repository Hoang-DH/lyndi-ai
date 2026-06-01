---
description: "Create a new feature screen following VNASA Flutter conventions"
---

# New Screen

Create a new feature screen following VNASA Flutter conventions.

## Steps

1. **Identify the feature** (e.g., `kpi_report`, `reward_catalog`).
   Read an existing similar feature directory to match structure and style.

2. **Create the model/DTO** in `lib/models/{feature}/`:
   ```
   lib/models/{feature}/
   ├── {feature}_dto.dart        ← Freezed + @JsonSerializable
   ├── {feature}_dto.freezed.dart  ← generated
   └── {feature}_dto.g.dart       ← generated
   ```
   Run: `flutter pub run build_runner build --delete-conflicting-outputs`

3. **Create the API service** in `lib/services/{feature}_api_service.dart`:
   - Extend `BaseApiService`.
   - One method per endpoint.
   - Wrap all calls in try/catch → `throw getError(e)`.

4. **Create the Cubit** in `lib/logic/cubits/{feature}/`:
   ```
   {feature}/
   ├── {feature}_cubit.dart     ← Cubit class
   ├── {feature}_state.dart     ← Freezed state (part of cubit)
   └── {feature}_cubit.freezed.dart  ← generated
   ```
   - States: `initial`, `loading`, `success`, `error`.
   - Emit `loading` → `success`/`error`.

5. **Create the Page widget** in `lib/ui/pages/{feature}/`:
   ```
   {feature}/
   ├── {feature}_page.dart      ← StatelessWidget + BlocProvider
   └── {widgets}/               ← extracted sub-widgets if needed
   ```

6. **Register in GetIt** (`lib/initialize_dependencies.dart`):
   - Service: `registerSingleton<{Feature}ApiService>({Feature}ApiService())`.
   - Cubit: `registerFactory<{Feature}Cubit>(() => {Feature}Cubit(...))`.

7. **Add route** in `lib/navigation/`:
   - Add route constant.
   - Register in `MainNavigator` (or `AuthenticationNavigator`).

8. **Add i18n strings** in `lib/l10n/intl_en.arb` and `intl_vi.arb`:
   - Page title, button labels, error messages.
   - Run `flutter pub run intl_utils:generate`.

9. **Verify**:
   ```bash
   dart format .
   flutter analyze
   flutter test
   ```
10. **Update UI context in [design.md](file:///Users/ric.do/Documents/Dev/linhi-dev/Graduation/lyndi-ai/lyndi-mobile/design.md)**:
    - Document the new screen under **2. Screen & UI Page Architectures** (include its Figma Frame Node ID, route configuration, layout details, and custom widget hierarchy).
    - If new vector assets are introduced, register them under **3. Figma Asset Registry**.
    - Update **4. Code & Architecture Organization** if new directories or feature modules are created.
    - This ensures future AI agents can maintain full UI context and adhere to established design tokens.