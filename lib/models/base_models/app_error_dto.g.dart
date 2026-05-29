// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_error_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AppErrorDto _$AppErrorDtoFromJson(Map<String, dynamic> json) =>
    AppErrorDto(json['message'] as String?, json['errorType'] as String);

Map<String, dynamic> _$AppErrorDtoToJson(AppErrorDto instance) =>
    <String, dynamic>{
      'message': instance.message,
      'errorType': instance.errorType,
    };
