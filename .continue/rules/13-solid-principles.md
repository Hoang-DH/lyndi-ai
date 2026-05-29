---
name: SOLID Principles — Flutter/Dart
globs: ["**/*.dart"]
description: SOLID design principles applied to BLoC/Cubit, BaseApiService, and Widget layers
---

# SOLID Principles — Flutter/Dart

## S — Single Responsibility
- One class, one reason to change:
  - **Page**: render UI from state
  - **Cubit**: manage state + use-case logic
  - **Service**: HTTP communication
  - **Model/DTO**: data structure only
- Cubit > ~200 lines → split into focused Cubits or extract a use-case helper class.

## O — Open/Closed
- Extend behavior via new widgets, new Cubits, or new service methods — do not modify stable base classes.
- `BaseApiService`: extend by subclassing, not by modifying.
- Use polymorphism and Freezed sealed unions instead of long `if/else` on type strings.

## L — Liskov Substitution
- Service subclasses must honor the contract of `BaseApiService`.
- Mock services in tests must behave consistently with real ones — same method signatures, same return types.

## I — Interface Segregation
- Services expose only the methods needed by the Cubit that uses them.
- Avoid a single "mega service" with 20+ methods — split by feature domain.
- Cubits should only depend on the service method they need; use abstract classes or focused interfaces when testability requires.

## D — Dependency Inversion
- Cubits depend on **service abstractions** (injectable via constructor), not concrete `Dio` or `SharedPreferences`.
- Pages depend on **Cubit** (via BlocProvider), not on service directly.

```dart
// ❌ Widget depends on service directly
class ProfilePage extends StatelessWidget {
  final ProfileApiService _service = ProfileApiService();
}

// ✅ Widget depends on Cubit; Cubit depends on service via constructor
BlocProvider(
  create: (_) => ProfileCubit(profileApiService: getIt.get()),
  child: const ProfileView(),
)
```

## Layer boundaries
Layer details: rules 03–10. Cross-feature: 14.
