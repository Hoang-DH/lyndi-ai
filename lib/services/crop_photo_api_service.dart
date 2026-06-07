import 'dart:io';
import 'package:dio/dio.dart';
import 'package:vnasa/lib.dart';

abstract class CropPhotoApiService {
  Future<String> generatePhoto(CropPhotoDto cropSettings);
}

class CropPhotoApiServiceImpl extends BaseApiService
    implements CropPhotoApiService {
  @override
  Future<String> generatePhoto(CropPhotoDto cropSettings) async {
    try {
      MultipartFile multipartFile;
      if (cropSettings.imagePath.startsWith('http')) {
        // Download the network image to bytes
        final response = await dio.get<List<int>>(
          cropSettings.imagePath,
          options: Options(responseType: ResponseType.bytes),
        );
        final bytes = response.data!;
        multipartFile = MultipartFile.fromBytes(bytes, filename: 'image.jpg');
      } else {
        multipartFile = await MultipartFile.fromFile(
          cropSettings.imagePath,
          filename: cropSettings.imagePath.split('/').last,
        );
      }

      final promptToSend = cropSettings.prompt != null && cropSettings.prompt!.isNotEmpty
          ? cropSettings.prompt!
          : 'Make he cry';

      final formData = FormData.fromMap({
        'file': multipartFile,
        'prompt': promptToSend,
      });

      final response = await dio.post<List<int>>(
        'v1/images/process',
        data: formData,
        options: Options(
          responseType: ResponseType.bytes,
          receiveTimeout: const Duration(minutes: 2),
          sendTimeout: const Duration(minutes: 2),
        ),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final bytes = response.data;
        if (bytes != null && bytes.isNotEmpty) {
          final tempDir = Directory.systemTemp;
          final tempFile = File(
            '${tempDir.path}/processed_${DateTime.now().millisecondsSinceEpoch}.jpg',
          );
          await tempFile.writeAsBytes(bytes);
          return tempFile.path;
        }
      }
      throw AppErrorDto(
        'Failed to generate image from AI service',
        'API_ERROR',
      );
    } catch (error) {
      throw getError(error);
    }
  }
}
