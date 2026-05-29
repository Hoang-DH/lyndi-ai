import 'package:json_annotation/json_annotation.dart';
part 'app_success_dto.g.dart';

@JsonSerializable()
class AppSuccessDto {
  String? message;
  bool? success;

  AppSuccessDto(this.message, this.success);

  factory AppSuccessDto.fromJson(Map<String, dynamic> json) =>
      _$AppSuccessDtoFromJson(json);

  Map<String, dynamic> toJson() => _$AppSuccessDtoToJson(this);
}
