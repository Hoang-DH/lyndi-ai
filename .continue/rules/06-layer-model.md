---
name: Model Layer — DTOs & Freezed Models
globs: ["**/models/**/*.dart"]
description: Data models, API response DTOs, Freezed generation, and snake_case mapping rules
---

# Model Layer — DTOs & Freezed Models

## Freezed model (ALWAYS for new state models)
```dart
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:json_annotation/json_annotation.dart';

part 'profile_dto.freezed.dart';
part 'profile_dto.g.dart';

@freezed
class ProfileDto with _$ProfileDto {
  const factory ProfileDto({
    required String id,
    required String fullName,
    @JsonKey(name: 'avatar_url') String? avatarUrl,
  }) = _ProfileDto;

  factory ProfileDto.fromJson(Map<String, dynamic> json) =>
      _$ProfileDtoFromJson(json);
}
```

## JsonSerializable model (for simpler DTOs)
```dart
@JsonSerializable()
class AppErrorDto {
  final String? message;
  final String errorType;

  AppErrorDto(this.message, this.errorType);

  factory AppErrorDto.fromJson(Map<String, dynamic> json) =>
      _$AppErrorDtoFromJson(json);

  Map<String, dynamic> toJson() => _$AppErrorDtoToJson(this);
}
```

## Naming
| Type | Pattern | Example |
|------|---------|---------|
| API response model | `*Dto` | `ProfileDto`, `AuthenticationDto` |
| Internal model | `*Model` | `UserModel` |
| Enum | `PascalCase` | `AuthStatus`, `KpiType` |
| Enums location | `models/enums/` | `models/enums/auth_status.dart` |

## JSON key mapping
- Backend uses `snake_case` JSON fields — map with `@JsonKey(name: 'snake_case_field')`.
- Dart fields remain `camelCase`.
- Use `@JsonSerializable(fieldRename: FieldRename.snake)` on class to rename all fields automatically.

## fromJson / toJson
- Always provide `fromJson` factory for API models.
- Provide `toJson()` only when the model is sent to the API (request body).
- Never write manual JSON parsing — always use code generation.

## Code generation
After any model change, run:
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

## NEVER
- Manual JSON map access (`json['key']`) without codegen — use `fromJson`.
- Mutable state in models — prefer `final` fields and `copyWith` (Freezed).
- Business logic in models — put in Cubit.
- UI-specific fields (`isSelected`, `isExpanded`) in API DTOs — use a separate UI model.
