import 'package:freezed_annotation/freezed_annotation.dart';

part 'video_gen_dto.freezed.dart';
part 'video_gen_dto.g.dart';

@freezed
abstract class VideoGenDto with _$VideoGenDto {
  const factory VideoGenDto({
    @JsonKey(name: 'id') required String id,
    @JsonKey(name: 'title') required String title,
    @JsonKey(name: 'thumbnail_url') String? thumbnailUrl,
  }) = _VideoGenDto;

  factory VideoGenDto.fromJson(Map<String, dynamic> json) =>
      _$VideoGenDtoFromJson(json);
}

@freezed
abstract class VideoGenSectionDto with _$VideoGenSectionDto {
  const factory VideoGenSectionDto({
    @JsonKey(name: 'id') required String id,
    @JsonKey(name: 'title') required String title,
    @JsonKey(name: 'items') required List<VideoGenDto> items,
  }) = _VideoGenSectionDto;

  factory VideoGenSectionDto.fromJson(Map<String, dynamic> json) =>
      _$VideoGenSectionDtoFromJson(json);
}
