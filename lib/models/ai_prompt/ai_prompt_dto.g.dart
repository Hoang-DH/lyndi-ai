// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ai_prompt_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AIPromptDto _$AIPromptDtoFromJson(Map<String, dynamic> json) => _AIPromptDto(
  id: json['id'] as String,
  title: json['title'] as String,
  description: json['description'] as String,
  imageUrl: json['image_url'] as String?,
);

Map<String, dynamic> _$AIPromptDtoToJson(_AIPromptDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'image_url': instance.imageUrl,
    };
