import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:vnasa/lib.dart';
import 'package:get_it/get_it.dart';
import 'dart:developer' as developer;

class BaseApiService {
  Dio dio = GetIt.instance.get();

  AppErrorDto getError(dynamic error) {
    try {
      if (error is DioException) {
        if (error.type == DioExceptionType.connectionError) {
          return AppErrorDto(
            'Connection Error',
            DioExceptionType.connectionError.toString(),
          );
        }
        if (error.type == DioExceptionType.badResponse) {
          final data = error.response?.data;
          if (data is Map<String, dynamic>) {
            return AppErrorDto.fromJson(data);
          } else if (data is List<int>) {
            try {
              final decodedString = utf8.decode(data);
              final decodedJson = json.decode(decodedString);
              if (decodedJson is Map<String, dynamic>) {
                return AppErrorDto.fromJson(decodedJson);
              }
            } catch (_) {}
          } else if (data is String) {
            try {
              final decodedJson = json.decode(data);
              if (decodedJson is Map<String, dynamic>) {
                return AppErrorDto.fromJson(decodedJson);
              }
            } catch (_) {}
          }
          return AppErrorDto(
            'Something went wrong',
            DioExceptionType.badResponse.toString(),
          );
        }
        if (error.type == DioExceptionType.connectionTimeout) {
          return AppErrorDto(
            'Connection Timeout',
            DioExceptionType.connectionTimeout.toString(),
          );
        }
        if (error.type == DioExceptionType.receiveTimeout) {
          return AppErrorDto(
            'Receive Timeout',
            DioExceptionType.connectionTimeout.toString(),
          );
        }
        return AppErrorDto(
          'Something went wrong',
          DioExceptionType.unknown.toString(),
        );
      } else {
        return AppErrorDto(
          'Something went wrong',
          DioExceptionType.unknown.toString(),
        );
      }
    } catch (errorTransform) {
      developer.log('errorTransform $errorTransform', name: 'BaseApiService');
      throw error;
    }
  }
}
