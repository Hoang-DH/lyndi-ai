import 'package:json_annotation/json_annotation.dart';

part 'home_dto.g.dart';

@JsonSerializable()
class StyleCardDto {
  @JsonKey(name: 'id')
  final String id;

  @JsonKey(name: 'title')
  final String title;

  @JsonKey(name: 'image_url')
  final String imageUrl;

  StyleCardDto({required this.id, required this.title, required this.imageUrl});

  factory StyleCardDto.fromJson(Map<String, dynamic> json) =>
      _$StyleCardDtoFromJson(json);

  Map<String, dynamic> toJson() => _$StyleCardDtoToJson(this);
}

@JsonSerializable()
class StyleSectionDto {
  @JsonKey(name: 'id')
  final String id;

  @JsonKey(name: 'title')
  final String title;

  @JsonKey(name: 'items')
  final List<StyleCardDto> items;

  StyleSectionDto({required this.id, required this.title, required this.items});

  factory StyleSectionDto.fromJson(Map<String, dynamic> json) =>
      _$StyleSectionDtoFromJson(json);

  Map<String, dynamic> toJson() => _$StyleSectionDtoToJson(this);
}
