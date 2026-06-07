// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'video_gen_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VideoGenDto _$VideoGenDtoFromJson(Map<String, dynamic> json) => _VideoGenDto(
  id: json['id'] as String,
  title: json['title'] as String,
  thumbnailUrl: json['thumbnail_url'] as String?,
);

Map<String, dynamic> _$VideoGenDtoToJson(_VideoGenDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'thumbnail_url': instance.thumbnailUrl,
    };

_VideoGenSectionDto _$VideoGenSectionDtoFromJson(Map<String, dynamic> json) =>
    _VideoGenSectionDto(
      id: json['id'] as String,
      title: json['title'] as String,
      items: (json['items'] as List<dynamic>)
          .map((e) => VideoGenDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$VideoGenSectionDtoToJson(_VideoGenSectionDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'items': instance.items,
    };
