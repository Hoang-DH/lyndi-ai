---
name: Error Handling
globs: ["**/models/**/*.dart", "**/cubits/**/*.dart"]
description: Standard error flow from Service to Cubit and Widget, AppErrorDto properties, network error types, and logging
---

# Error Handling

## Standard flow
1. Service throws `AppErrorDto` (via `getError()` in `BaseApiService`).
2. Cubit catches in try/catch and emits error state.
3. Widget's `BlocListener` reacts to error state (shows snackbar, dialog, etc.).

## AppErrorDto
- `message`: user-facing error message from API or client-side description.
- `errorType`: machine-readable error type (e.g., `DioExceptionType.connectionError`).

## Cubit error handling
```dart
Future<void> loadProfile(String userId) async {
  emit(const ProfileState.loading());
  try {
    final data = await _profileApiService.getProfile(userId);
    emit(ProfileState.success(profile: data));
  } catch (e) {
    emit(ProfileState.error(
      error: e is AppErrorDto ? e : AppErrorDto('Unknown error', 'unknown'),
    ));
  }
}
```

## Widget error display
- Show errors via `SnackBar`, `AlertDialog`, or inline error widget — never `print()`.
- Use `BlocListener` for one-time side effects (show error).
- Use `BlocBuilder` for persistent error UI (inline error text).

## Network error types (BaseApiService)
| Error | Display |
|-------|---------|
| `connectionError` | "No internet connection" |
| `connectionTimeout` | "Request timed out" |
| `receiveTimeout` | "Server is slow, try again" |
| `badResponse` | Use API error message |
| `unknown` | "Something went wrong" |

## i18n for errors
- User-facing error messages go in `l10n/*.arb` — not hardcoded in service.
- Reference via `S.of(context).errorNetworkConnection`.

## Logging
- Use `dart:developer` `log()` with `name:` for structured logging — not `print()`.
- Log unexpected errors at error level; expected API errors at info/debug.

## NEVER
- Swallow errors silently (`catch (e) { }` with no emit).
- Show raw stack traces to the user.
- Hardcode error strings in widgets or services.
- Use `print()` for error logging.
