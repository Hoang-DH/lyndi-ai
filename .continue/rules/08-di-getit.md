---
name: Dependency Injection — GetIt
globs: ["**/initialize_dependencies.dart", "**/*_dependencies*.dart"]
description: GetIt DI registration, singleton vs factory choices, composition root, and testing overrides
---

# Dependency Injection — GetIt

## Registration (initialize_dependencies.dart)
```dart
void initializeDependencies() {
  final getIt = GetIt.instance;

  // Core
  getIt.registerSingleton<Dio>(_createDio());

  // Services — singleton (stateless HTTP services)
  getIt.registerSingleton<ProfileApiService>(ProfileApiService());
  getIt.registerSingleton<LocalService>(LocalService());

  // Cubits — factory (new instance per page)
  getIt.registerFactory<LoginCubit>(
    () => LoginCubit(profileApiService: getIt.get()),
  );
}
```

## Registration types
| Type | Use | Example |
|------|-----|---------|
| `registerSingleton` | Shared, stateless services | `Dio`, `ProfileApiService` |
| `registerLazySingleton` | Shared, initialized on first use | `LocalService` |
| `registerFactory` | New instance per use | Cubits, per-screen services |

## Resolution
- Resolve at composition root (`initialize_dependencies.dart` or page `BlocProvider.create`).
- In `BlocProvider.create`: `create: (_) => getIt.get<LoginCubit>()` — preferred.
- Do NOT resolve `GetIt.instance.get<T>()` inside widget `build()` methods.
- Do NOT resolve inside Cubit or service methods.

## Testing
- Override registrations with `getIt.registerSingleton<T>(mockInstance)` in tests.
- Call `GetIt.instance.reset()` in test `tearDown`.

## NEVER
- Call `GetIt.instance.get<T>()` inside `build()` — it defeats testability.
- Create services with `new` inside Cubits — inject via constructor.
- Register mutable singletons that hold UI state — use Cubits for that.
