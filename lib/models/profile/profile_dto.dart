import 'package:json_annotation/json_annotation.dart';

part 'profile_dto.g.dart';

@JsonSerializable()
class ProfileDto {
  @JsonKey(name: 'id')
  final int id;

  @JsonKey(name: 'user_status')
  final int userStatus;

  @JsonKey(name: 'user_name')
  final String userName;

  @JsonKey(name: 'user_kana')
  final String userKana;

  @JsonKey(name: 'user_code')
  final String userCode;

  @JsonKey(name: 'user_login_id')
  final String userLoginId;

  @JsonKey(name: 'grade_code')
  final String? gradeCode;

  ProfileDto(
    this.id,
    this.userStatus,
    this.userName,
    this.userKana,
    this.userCode,
    this.userLoginId,
    this.gradeCode,
  );

  factory ProfileDto.fromJson(Map<String, dynamic> json) =>
      _$ProfileDtoFromJson(json);

  Map<String, dynamic> toJson() => _$ProfileDtoToJson(this);
}
