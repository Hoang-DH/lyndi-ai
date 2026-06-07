import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:gal/gal.dart';
import 'package:share_plus/share_plus.dart';

part 'result_state.dart';
part 'result_cubit.freezed.dart';

class ResultCubit extends Cubit<ResultState> {
  final Dio dio;

  ResultCubit({required this.dio}) : super(const ResultState.initial());

  Future<String> _getLocalPath(String imagePath) async {
    if (!imagePath.startsWith('http')) {
      return imagePath;
    }
    // If it's a network URL, download it to the temporary directory.
    final tempDir = Directory.systemTemp;
    
    // Extract extension safely, defaulting to jpg
    String ext = 'jpg';
    try {
      final uri = Uri.parse(imagePath);
      final pathSegments = uri.pathSegments;
      if (pathSegments.isNotEmpty) {
        final lastSegment = pathSegments.last;
        if (lastSegment.contains('.')) {
          final parts = lastSegment.split('.');
          if (parts.length > 1) {
            final segmentExt = parts.last.toLowerCase();
            if (segmentExt == 'png' || segmentExt == 'jpg' || segmentExt == 'jpeg' || segmentExt == 'webp') {
              ext = segmentExt;
            }
          }
        }
      }
    } catch (_) {
      // Keep fallback
    }

    final localPath = '${tempDir.path}/temp_download_${DateTime.now().millisecondsSinceEpoch}.$ext';
    await dio.download(imagePath, localPath);
    return localPath;
  }

  Future<void> downloadImage(String imagePath) async {
    emit(const ResultState.downloading());
    try {
      // Check and request permission first
      final hasAccess = await Gal.hasAccess();
      if (!hasAccess) {
        final request = await Gal.requestAccess();
        if (!request) {
          emit(const ResultState.error(message: 'Permission denied to save images'));
          return;
        }
      }

      final localPath = await _getLocalPath(imagePath);
      await Gal.putImage(localPath);
      emit(const ResultState.downloaded());
    } catch (e) {
      debugPrint('ResultCubit: downloadImage error: $e');
      emit(ResultState.error(message: e.toString()));
    }
  }

  Future<void> shareImage(String imagePath) async {
    try {
      final localPath = await _getLocalPath(imagePath);
      await Share.shareXFiles([XFile(localPath)]);
    } catch (e) {
      debugPrint('ResultCubit: shareImage error: $e');
      emit(ResultState.error(message: e.toString()));
    }
  }
}
