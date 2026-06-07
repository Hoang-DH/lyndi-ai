import 'package:freezed_annotation/freezed_annotation.dart';

part 'crop_photo_dto.freezed.dart';
part 'crop_photo_dto.g.dart';

@freezed
abstract class CropPhotoDto with _$CropPhotoDto {
  const factory CropPhotoDto({
    @JsonKey(name: 'image_path') required String imagePath,
    @JsonKey(name: 'selected_ratio') required String selectedRatio,
    String? prompt,
  }) = _CropPhotoDto;

  factory CropPhotoDto.fromJson(Map<String, dynamic> json) =>
      _$CropPhotoDtoFromJson(json);
}
