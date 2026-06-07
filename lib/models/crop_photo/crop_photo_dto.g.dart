// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'crop_photo_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CropPhotoDto _$CropPhotoDtoFromJson(Map<String, dynamic> json) =>
    _CropPhotoDto(
      imagePath: json['image_path'] as String,
      selectedRatio: json['selected_ratio'] as String,
      prompt: json['prompt'] as String?,
    );

Map<String, dynamic> _$CropPhotoDtoToJson(_CropPhotoDto instance) =>
    <String, dynamic>{
      'image_path': instance.imagePath,
      'selected_ratio': instance.selectedRatio,
      'prompt': instance.prompt,
    };
