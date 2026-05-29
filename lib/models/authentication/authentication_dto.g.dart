// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'authentication_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AuthenticationDto _$AuthenticationDtoFromJson(Map<String, dynamic> json) =>
    AuthenticationDto(
      json['access_token'] as String,
      json['refresh_token'] as String,
      (json['expired_time'] as num?)?.toInt(),
    );

Map<String, dynamic> _$AuthenticationDtoToJson(AuthenticationDto instance) =>
    <String, dynamic>{
      'access_token': instance.accessToken,
      'refresh_token': instance.refreshToken,
      'expired_time': instance.expiredTime,
    };
