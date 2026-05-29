---
name: Clean Code — Naming & Functions
globs: ["**/*.dart"]
description: Naming rules expressing intent, maximum nested levels, avoiding magic constants, comments, and DRY rules
---

# Clean Code — Naming & Functions

## Naming (ALWAYS)
- Names **express intent**: `loadUserProfile`, `onLoginPressed` — not `process`, `handle`, `doStuff`.
- Avoid vague names: `data`, `info`, `manager`, `temp`.
- Boolean variables/getters: `is*`, `has*`, `can*` — `isLoading`, `hasError`, `canSubmit`.
- Constants: descriptive `camelCase` (Dart convention) — `defaultPageSize`, `maxRetryCount`.
- Match **domain language**: KPI, profile, authentication, reward catalog.

## Widget naming
| Type | Convention | Example |
|------|-----------|---------|
| Page/Screen | `*Page` | `LoginPage`, `ProfilePage` |
| Reusable widget | Descriptive noun | `AppButton`, `ProfileAvatar`, `LoadingOverlay` |
| Private builder method | `_build*` | `_buildHeader`, `_buildLoginForm` |
| Cubit | `*Cubit` | `LoginCubit`, `ProfileCubit` |
| State | `*State` | `LoginState`, `ProfileState` |
| Service | `*ApiService` or `*Service` | `ProfileApiService`, `LocalService` |
| DTO | `*Dto` | `ProfileDto`, `AuthenticationDto` |

## Functions (PREFER)
- One method does **one thing**; if > ~40 lines → extract a private method or helper widget.
- Max 4–5 parameters — group into an object/class if more.
- No hidden side effects (navigation, dialogs) outside the method's implied purpose — name must reflect.

## Control flow — nesting depth (ALWAYS)
**Maximum 2 levels of nested `if`** in one method.

```dart
// ❌ 3 levels deep
if (isLoggedIn) {
  if (hasProfile) {
    if (profileComplete) { ... }
  }
}

// ✅ guard clauses + early return
if (!isLoggedIn) return;
if (!hasProfile) return;
_handleCompleteProfile();
```

- Use guard clauses / early returns for edge cases.
- Use `switch` expressions / pattern matching for multiple cases on the same variable.
- Extract deeply nested logic into named private methods.

## Constants — no magic values (NEVER)
- No magic numbers/strings in logic: `if (pageSize == 20)`, `'ROLE_ADMIN'`.
- Use named constants in `utils/constants/` or inline `static const`.
- Status enums instead of raw strings: `AuthStatus.authenticated`, not `'authenticated'`.

## DRY (NEVER)
- Copy-paste widget subtrees or validation logic — extract to widget/method.
- **≥ 3 places** with same logic → utility function in `utils/` or shared widget.
- 2 places in the same file → private method.

## Comments (PREFER)
- Code explains itself via naming; comments only for **why** (business rule, workaround).
- No commented-out code in commits.
