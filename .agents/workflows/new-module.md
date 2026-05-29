---
description: "Create a new feature module following VNASA Flutter conventions"
---
# New Feature Module

Create a complete new feature module following VNASA Flutter conventions.

## Steps

1. **Identify the module name** (e.g., `kpi`, `reward`, `community`).
   Read an existing similar module (e.g., `logic/cubits/login`) to match structure.

2. **Create the directory structure**:
   ```
   lib/
   ├── models/{module}/
   │   ├── {module}_dto.dart
   │   └── enums/
   ├── services/
   │   └── {module}_api_service.dart
   ├── logic/cubits/{module}/
   │   ├── {module}_cubit.dart
   │   ├── {module}_state.dart
   │   └── {module}_cubit.freezed.dart  ← generated
   └── ui/pages/{module}/
       ├── {module}_page.dart
       └── widgets/
   ```

3. **Create models** (`lib/models/{module}/`):
   - Freezed DTO for API response.
   - Request DTO with `toJson` if needed.
   - Enums in `models/{module}/enums/` or `models/enums/`.
   - Export from module barrel or `models/models.dart`.

4. **Create API service** (`lib/services/{module}_api_service.dart`):
   - Extend `BaseApiService`.
   - Methods for each API operation.
   - Export from `services/services.dart`.

5. **Create Cubit** (`lib/logic/cubits/{module}/`):
   - `{Module}Cubit` with constructor-injected service.
   - Freezed state: `initial`, `loading`, `success`, `error`.
   - Export from `logic/cubits/cubits.dart`.

6. **Create Page** (`lib/ui/pages/{module}/`):
   - `{Module}Page` with `BlocProvider` + inner view.
   - `BlocConsumer` or `BlocBuilder`/`BlocListener`.
   - Export from `ui/ui.dart`.

7. **Register in GetIt** (`lib/initialize_dependencies.dart`):
   - Service: `registerSingleton`.
   - Cubit: `registerFactory`.

8. **Add routes** (`lib/navigation/`):
   - Route constant in appropriate navigator.
   - Wire route to page widget.

9. **Add i18n** (`lib/l10n/intl_en.arb` + `intl_vi.arb`):
   - All user-visible strings.
   - Run `flutter pub run intl_utils:generate`.

10. **Run build_runner** for generated files:
    ```bash
    flutter pub run build_runner build --delete-conflicting-outputs
    ```

11. **Verify**:
    ```bash
    dart format .
    flutter analyze
    flutter test
    ```
