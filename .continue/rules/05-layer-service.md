---
name: Service Layer — API Services (Dio)
globs: ["**/services/**/*.dart"]
description: API communication via Dio, BaseApiService extension, response parsing, and LocalService rules
---

# Service Layer — API Services (Dio)

## Structure
```dart
class ProfileApiService extends BaseApiService {
  Future<ProfileDto> getProfile(String userId) async {
    try {
      final response = await dio.get('/v1/profile/$userId');
      return ProfileDto.fromJson(response.data['data']);
    } catch (e) {
      throw getError(e);
    }
  }
}
```

## Base class
- All API services extend `BaseApiService`.
- Use `dio` instance from `BaseApiService` (resolved via `GetIt`).
- Use `getError(e)` from `BaseApiService` to normalize errors to `AppErrorDto`.

## Endpoint conventions
- API calls map to backend paths: `/v1/{module}/...`
- Use `dio.get`, `dio.post`, `dio.put`, `dio.delete` — not custom `http` package.
- Always `await` async calls; wrap in try/catch and convert to `AppErrorDto`.

## Response parsing
- Parse `response.data` using model `fromJson` factories.
- Use `BaseDataDto<T>` wrapper for single-item responses.
- Use `BaseDataListDto<T>` for list/paginated responses.
- Never access raw `response.data` map inline in Cubit — parse in service.

## Responsibilities
- HTTP communication only — no UI logic, no state emission.
- Map raw API response to typed model objects.
- Convert Dio exceptions to `AppErrorDto` via `getError()`.
- Hold no app state — stateless service class.

## Local service
- `LocalService` wraps `SharedPreferences` for local persistence.
- Call `LocalService` from Cubits — never from widgets.
- Keys: use constants, not raw string literals.

## NEVER
- UI navigation or `context` usage in services.
- Emit Cubit states from services.
- Handle business rules in service — delegate to Cubit.
- Catch and swallow errors silently — always rethrow as `AppErrorDto`.
