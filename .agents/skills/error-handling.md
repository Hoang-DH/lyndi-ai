---
name: "error-handling"
description: "Implement consistent error handling in Cubits, services, and widgets following VNASA Flutter patterns."
---
# Skill: Error Handling Implementation

## Objective
Implement consistent error handling across service → Cubit → widget using `AppErrorDto` and Freezed error states.

## Service layer (BaseApiService)
```dart
// Already handled by BaseApiService.getError(e)
// In your service method:
Future<ProfileDto> getProfile(String id) async {
  try {
    final response = await dio.get('/v1/profile/$id');
    return ProfileDto.fromJson(response.data['data']);
  } catch (e) {
    throw getError(e); // converts DioException → AppErrorDto
  }
}
```

## Cubit layer
```dart
Future<void> loadProfile(String id) async {
  emit(const ProfileState.loading());
  try {
    final profile = await _profileApiService.getProfile(id);
    emit(ProfileState.success(profile: profile));
  } catch (e) {
    emit(ProfileState.error(
      error: e is AppErrorDto ? e : AppErrorDto('Unexpected error', 'unknown'),
    ));
  }
}
```

## Widget layer (BlocListener for one-time side effects)
```dart
BlocListener<ProfileCubit, ProfileState>(
  listener: (context, state) {
    state.whenOrNull(
      error: (error) => ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(error.message ?? S.of(context).errorGeneric)),
      ),
    );
  },
  child: ...,
)
```

## Widget layer (BlocBuilder for persistent error UI)
```dart
BlocBuilder<ProfileCubit, ProfileState>(
  builder: (context, state) {
    return state.when(
      initial: () => const SizedBox.shrink(),
      loading: () => const CircularProgressIndicator(),
      success: (profile) => ProfileView(profile: profile),
      error: (error) => ErrorView(message: error.message),
    );
  },
)
```

## Error display guidelines
| Error type | Display |
|-----------|---------|
| Network / timeout | SnackBar with retry option |
| 4xx (validation) | Inline field error or dialog |
| 401 Unauthorized | Redirect to login (via NavigationService) |
| 500 Server error | SnackBar with generic message |
| Unexpected | SnackBar with generic + log to developer |

## i18n for errors
- All displayed error messages must use `S.of(context).xxx` from ARB files.
- Add generic fallback: `S.of(context).errorGeneric` in `intl_en.arb`.
- API error message from `AppErrorDto.message` may be shown directly when localized by backend.

## Logging
```dart
import 'dart:developer' as developer;
developer.log('Error loading profile: $e', name: 'ProfileCubit', error: e);
```

## Checklist
1. Service: all methods wrapped in try/catch → `throw getError(e)`.
2. Cubit: always emit error state — never swallow exceptions.
3. Widget: `BlocListener` handles one-time error display.
4. i18n: user-visible messages come from ARB files.
5. Logging: use `dart:developer` `log()`, not `print()`.
