---
name: "freezed-model"
description: "Create a Freezed + JsonSerializable data model for API responses and internal data transfer in the VNASA Flutter app."
---
# Skill: Freezed Model Implementation

## Purpose
Create a Freezed + JsonSerializable data model for API responses and internal data in the VNASA Flutter app.

## Steps

1. **Create the model file** in `lib/models/{feature}/{model_name}_dto.dart`.

2. **Add required parts**:
```dart
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:json_annotation/json_annotation.dart';

part '{model_name}_dto.freezed.dart';
part '{model_name}_dto.g.dart';
```

3. **Define the class**:
```dart
@freezed
class {Model}Dto with _${Model}Dto {
  const factory {Model}Dto({
    required String id,
    required String name,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'is_active') @Default(false) bool isActive,
    String? description,
  }) = _{Model}Dto;

  factory {Model}Dto.fromJson(Map<String, dynamic> json) =>
      _${Model}DtoFromJson(json);
}
```

4. **Run code generation**:
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

5. **Export** from the module barrel file if applicable.

## Field conventions
| Field type | Annotation | Example |
|-----------|-----------|---------|
| Snake_case JSON key | `@JsonKey(name: 'snake_key')` | `@JsonKey(name: 'user_id')` |
| Optional field | `Type?` | `String? avatarUrl` |
| Default value | `@Default(value)` | `@Default(false) bool isActive` |
| Nested model | Direct type | `required ProfileDto profile` |
| List | `@Default([])` | `@Default([]) List<String> tags` |

## Class-level field rename (alternative to per-field @JsonKey)
```dart
@freezed
@JsonSerializable(fieldRename: FieldRename.snake)
class {Model}Dto with _${Model}Dto {
  // All fields auto-mapped snake_case ↔ camelCase
}
```

## Request DTOs (sent to API)
- Use `@JsonSerializable()` (not `@freezed`) for request bodies that need `toJson`.
- Include `Map<String, dynamic> toJson() => _$XxxToJson(this);`.

## Best practices
- Use `required` for mandatory fields — fail fast at deserialization.
- Use `@Default` for optional fields with known defaults — avoids null checks.
- Keep DTOs flat where possible — only nest when API structure is nested.
- Separate API DTOs from UI state models.

## Checklist
1. File has `part` declarations for `.freezed.dart` and `.g.dart`.
2. `fromJson` factory provided.
3. `toJson` provided only for request DTOs.
4. `build_runner` run after creation.
5. Exported from feature barrel if applicable.
