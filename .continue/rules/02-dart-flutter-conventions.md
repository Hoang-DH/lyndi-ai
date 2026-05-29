---
name: Dart & Flutter Conventions
globs: ["**/*.dart"]
description: Sound null safety, const, final, relative imports, and coding styles for Dart/Flutter
---

# Dart & Flutter Conventions

## Null safety (ALWAYS)
- All new code must be sound null-safe.
- Prefer non-nullable types; use `?` only when absence is meaningful.
- Use `!` (bang operator) only when nullability is impossible — prefer `??`, `?.`, or explicit null checks.

## `const` and `final` (ALWAYS)
- Use `const` for widgets and values known at compile time: `const Text('label')`, `const EdgeInsets.all(8)`.
- Use `final` for variables that are assigned once and not reassigned.
- Avoid `var` when the type can be inferred clearly or declared explicitly.

## Constructor injection (DI via GetIt)
- Cubits and services receive dependencies via constructor parameters.
- Resolve from GetIt at the composition root (`initialize_dependencies.dart`) — not inside widgets or methods.
- Never call `GetIt.instance.get<T>()` inside a widget `build()` method.

## Imports
- Use relative imports within the same package only when in the same directory.
- Use `package:vnasa/...` imports for cross-directory references.
- No wildcard/barrel imports beyond the provided `lib.dart` barrel — add explicitly.

## Naming conventions

| Element | Convention | Example |
|---------|-----------|---------|
| Files | `snake_case.dart` | `login_cubit.dart` |
| Classes | `PascalCase` | `LoginCubit`, `ProfilePage` |
| Variables / functions | `camelCase` | `onLoginPressed`, `isLoading` |
| Constants | `camelCase` (Dart convention) | `defaultTimeout` |
| Enums | `PascalCase` enum, `camelCase` values | `AuthStatus.authenticated` |
| Private members | `_camelCase` | `_handleError` |

## Widget structure (PREFER)
- Prefer `StatelessWidget` + Cubit over `StatefulWidget` for pages.
- Split large `build()` methods into private `_buildXxx()` helper methods or extract to separate widget classes.
- Keep `build()` methods under ~60 lines — extract when larger.

## Format
- Run `dart format .` after editing Dart files.
- Run `flutter analyze` before committing — fix all warnings.

## Do NOT
- Use `print()` for logging — use `dart:developer`'s `log()`.
- Leave `TODO` comments without a ticket reference.
- Use `dynamic` types when a concrete type is available.
