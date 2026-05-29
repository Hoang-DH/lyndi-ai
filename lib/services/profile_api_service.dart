import 'package:vnasa/lib.dart';

abstract class ProfileApiService {
  Future<ProfileDto?> profile();
  Future<void> deleteUser();
}

class ProfileApiServiceImpl extends BaseApiService
    implements ProfileApiService {
  @override
  Future<ProfileDto?> profile() async {
    try {
      final response = await dio.get('api/users/profile');

      final data = BaseDataDto.fromJson(
        response.data,
        (json) => ProfileDto.fromJson(json as Map<String, dynamic>),
      );

      return data.data;
    } catch (error) {
      throw getError(error);
    }
  }

  @override
  Future<void> deleteUser() async {
    try {
      await dio.delete('api/users/delete');
    } catch (error) {
      throw getError(error);
    }
  }
}
