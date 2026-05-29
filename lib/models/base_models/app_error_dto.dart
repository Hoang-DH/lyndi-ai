import 'package:json_annotation/json_annotation.dart';
part 'app_error_dto.g.dart';

@JsonSerializable()
class AppErrorDto {
  String? message;
  final String errorType;

  AppErrorDto(this.message, this.errorType);

  factory AppErrorDto.fromJson(Map<String, dynamic> json) =>
      _$AppErrorDtoFromJson(json);

  Map<String, dynamic> toJson() => _$AppErrorDtoToJson(this);
}
