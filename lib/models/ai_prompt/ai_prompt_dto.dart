import 'package:freezed_annotation/freezed_annotation.dart';

part 'ai_prompt_dto.freezed.dart';
part 'ai_prompt_dto.g.dart';

@freezed
abstract class AIPromptDto with _$AIPromptDto {
  const factory AIPromptDto({
    @JsonKey(name: 'id') required String id,
    @JsonKey(name: 'title') required String title,
    @JsonKey(name: 'description') required String description,
    @JsonKey(name: 'image_url') String? imageUrl,
  }) = _AIPromptDto;

  factory AIPromptDto.fromJson(Map<String, dynamic> json) =>
      _$AIPromptDtoFromJson(json);
}
