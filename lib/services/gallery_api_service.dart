import 'package:vnasa/lib.dart';

abstract class GalleryApiService {
  Future<List<String>> getImages();
}

class GalleryApiServiceImpl extends BaseApiService
    implements GalleryApiService {
  @override
  Future<List<String>> getImages() async {
    try {
      final response = await dio.get('v1/images');

      final data = BaseDataListDto<String>.fromJson(
        response.data,
        (json) => json as String,
      );

      return data.data ?? [];
    } catch (error) {
      throw getError(error);
    }
  }
}
