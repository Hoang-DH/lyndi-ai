---
name: "api-service"
description: "Implement an API service class extending BaseApiService using Dio, following VNASA Flutter patterns."
---
# Skill: API Service Implementation

## Purpose
Implement an HTTP API service class extending `BaseApiService` using Dio, following VNASA Flutter patterns.

## Pattern
```dart
// lib/services/{feature}_api_service.dart
import 'package:vnasa/lib.dart';

class {Feature}ApiService extends BaseApiService {
  Future<{Feature}Dto> get{Feature}(String id) async {
    try {
      final response = await dio.get('/v1/{feature}/$id');
      return {Feature}Dto.fromJson(response.data['data']);
    } catch (e) {
      throw getError(e);
    }
  }

  Future<List<{Feature}Dto>> get{Feature}List() async {
    try {
      final response = await dio.get('/v1/{feature}');
      return (response.data['data'] as List)
          .map((e) => {Feature}Dto.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw getError(e);
    }
  }

  Future<void> create{Feature}({Feature}RequestDto request) async {
    try {
      await dio.post('/v1/{feature}', data: request.toJson());
    } catch (e) {
      throw getError(e);
    }
  }
}
```

## Steps
1. Identify the API endpoint from backend (`/v1/{module}/...`).
2. Create service in `lib/services/{feature}_api_service.dart`.
3. Extend `BaseApiService` — do not create a new `Dio` instance.
4. Wrap every call in try/catch → `throw getError(e)`.
5. Parse responses with `fromJson` — never access raw maps inline in Cubit.
6. Register in GetIt as `registerSingleton<{Feature}ApiService>`.
7. Inject into Cubit via constructor.

## Request DTO (when sending body)
```dart
@JsonSerializable()
class {Feature}RequestDto {
  @JsonKey(name: 'field_name')
  final String fieldName;

  const {Feature}RequestDto({required this.fieldName});

  Map<String, dynamic> toJson() => _${Feature}RequestDtoToJson(this);
}
```

## Best practices
- One method per API operation (GET, POST, PUT, DELETE).
- Use `BaseDataDto<T>` / `BaseDataListDto<T>` wrappers when API uses standard envelope.
- Never add navigation, UI, or state logic in services.
- API paths must match backend routes exactly.

## Checklist
1. Extends `BaseApiService`.
2. All methods `async` with try/catch → `throw getError(e)`.
3. Response parsed with typed `fromJson`.
4. Registered in GetIt.
5. Injected into Cubit via constructor.
6. `build_runner` run if new DTO was added.
