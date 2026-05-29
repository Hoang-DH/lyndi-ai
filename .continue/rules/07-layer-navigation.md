---
name: Navigation Layer
globs: ["**/navigation/**/*.dart"]
description: Context-free navigation via NavigationService, route definitions, arguments, and auth routing rules
---

# Navigation Layer

## NavigationService
- Use `NavigationService` for navigation triggered outside widget context (e.g., from Cubit listeners).
- Register `NavigationService` in GetIt and inject where needed.
- Use `navigatorKey` for context-free navigation.

## Route definitions
- Define named routes in `navigation/` — one file per navigator scope.
- `AuthenticationNavigator` handles unauthenticated routes.
- `MainNavigator` handles authenticated routes.

## Navigation conventions
- Use `Navigator.pushNamed` / `pushReplacementNamed` with defined route constants.
- Prefer typed arguments over raw `Object` — define argument classes when needed.
- `Navigator.popUntil` for clearing the back stack on auth transitions.

## Auth flow
- `auth_navigation.dart` / `AuthNavigationCubit` manages the authenticated vs unauthenticated state.
- After login success: navigate to main navigator; after logout: navigate to auth navigator.
- Never hard-code route strings in pages — use constants from `navigation/`.

## NEVER
- `Navigator.of(context)` inside Cubit or service — use `NavigationService`.
- Route logic in widgets (decide which page to go to based on data) — put in Cubit.
- Deeply nested navigation pushes without considering back-stack management.
