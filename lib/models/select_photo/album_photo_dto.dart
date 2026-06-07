import 'package:json_annotation/json_annotation.dart';
import 'package:photo_manager/photo_manager.dart';

part 'album_photo_dto.g.dart';

@JsonSerializable()
class AlbumPhotoDto {
  @JsonKey(name: 'id')
  final String id;

  @JsonKey(name: 'image_url')
  final String imageUrl;

  @JsonKey(name: 'is_template')
  final bool isTemplate;

  @JsonKey(includeFromJson: false, includeToJson: false)
  final AssetEntity? assetEntity;

  AlbumPhotoDto({
    required this.id,
    required this.imageUrl,
    required this.isTemplate,
    this.assetEntity,
  });

  AlbumPhotoDto copyWith({
    String? id,
    String? imageUrl,
    bool? isTemplate,
    AssetEntity? assetEntity,
  }) {
    return AlbumPhotoDto(
      id: id ?? this.id,
      imageUrl: imageUrl ?? this.imageUrl,
      isTemplate: isTemplate ?? this.isTemplate,
      assetEntity: assetEntity ?? this.assetEntity,
    );
  }

  factory AlbumPhotoDto.fromJson(Map<String, dynamic> json) =>
      _$AlbumPhotoDtoFromJson(json);

  Map<String, dynamic> toJson() => _$AlbumPhotoDtoToJson(this);
}
