import 'package:json_annotation/json_annotation.dart';

part 'album_photo_dto.g.dart';

@JsonSerializable()
class AlbumPhotoDto {
  @JsonKey(name: 'id')
  final String id;

  @JsonKey(name: 'image_url')
  final String imageUrl;

  @JsonKey(name: 'is_template')
  final bool isTemplate;

  AlbumPhotoDto({
    required this.id,
    required this.imageUrl,
    required this.isTemplate,
  });

  factory AlbumPhotoDto.fromJson(Map<String, dynamic> json) =>
      _$AlbumPhotoDtoFromJson(json);

  Map<String, dynamic> toJson() => _$AlbumPhotoDtoToJson(this);
}
