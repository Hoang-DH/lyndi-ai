// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StyleCardDto _$StyleCardDtoFromJson(Map<String, dynamic> json) => StyleCardDto(
  id: json['id'] as String,
  title: json['title'] as String,
  imageUrl: json['image_url'] as String,
);

Map<String, dynamic> _$StyleCardDtoToJson(StyleCardDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'image_url': instance.imageUrl,
    };

StyleSectionDto _$StyleSectionDtoFromJson(Map<String, dynamic> json) =>
    StyleSectionDto(
      id: json['id'] as String,
      title: json['title'] as String,
      items: (json['items'] as List<dynamic>)
          .map((e) => StyleCardDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$StyleSectionDtoToJson(StyleSectionDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'items': instance.items,
    };
