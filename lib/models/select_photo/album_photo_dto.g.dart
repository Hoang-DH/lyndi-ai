// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'album_photo_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AlbumPhotoDto _$AlbumPhotoDtoFromJson(Map<String, dynamic> json) =>
    AlbumPhotoDto(
      id: json['id'] as String,
      imageUrl: json['image_url'] as String,
      isTemplate: json['is_template'] as bool,
    );

Map<String, dynamic> _$AlbumPhotoDtoToJson(AlbumPhotoDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'image_url': instance.imageUrl,
      'is_template': instance.isTemplate,
    };
