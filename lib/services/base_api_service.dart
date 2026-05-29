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
          return AppErrorDto.fromJson((error).response?.data);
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
