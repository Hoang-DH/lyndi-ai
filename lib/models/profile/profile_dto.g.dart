// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProfileDto _$ProfileDtoFromJson(Map<String, dynamic> json) => ProfileDto(
  (json['id'] as num).toInt(),
  (json['user_status'] as num).toInt(),
  json['user_name'] as String,
  json['user_kana'] as String,
  json['user_code'] as String,
  json['user_login_id'] as String,
  json['grade_code'] as String?,
);

Map<String, dynamic> _$ProfileDtoToJson(ProfileDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_status': instance.userStatus,
      'user_name': instance.userName,
      'user_kana': instance.userKana,
      'user_code': instance.userCode,
      'user_login_id': instance.userLoginId,
      'grade_code': instance.gradeCode,
    };
