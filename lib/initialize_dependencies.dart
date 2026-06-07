import 'lib.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future initializeDependencies() async {
  //region Local Service
  GetIt.instance.registerSingleton(await SharedPreferences.getInstance());

  final localService = LocalService();
  GetIt.instance.registerSingleton(localService);

  final baseUrl = Env.instance.baseURL;

  Dio dio = Dio(BaseOptions(baseUrl: baseUrl));
  dio.interceptors.add(ClientIdInterceptor(localService.getDeviceId()));
  dio.interceptors.add(LogInterceptor(requestBody: true, responseBody: true));

  GetIt.instance.registerSingleton(dio);

  GetIt.instance.registerLazySingleton(() => NavigationService());

  //region OAuth Manager
  Oauth2Manager<AuthenticationDto> oauth2manager =
      Oauth2Manager<AuthenticationDto>(
        currentValue: GetIt.instance.get<LocalService>().getAuthenticationDto(),
        onSave: (value) {
          GetIt.instance.get<LocalService>().saveAuth(value);
        },
      );

  GetIt.instance.registerSingleton<Oauth2Manager<AuthenticationDto>>(
    oauth2manager,
  );

  dio.interceptors.add(
    Oauth2Interceptor(
      dio: GetIt.instance.get<Dio>(),
      oauth2Dio: Dio(BaseOptions(baseUrl: dio.options.baseUrl)),
      pathRefreshToken: '/refresh-token',
      parserJson: (json) {
        return AuthenticationDto.fromJson(json as Map<String, dynamic>);
      },
      tokenProvider: oauth2manager,
    ),
  );

  GetIt.instance.registerSingleton(AuthNavigationCubit());

  GetIt.instance.registerSingleton(
    LoginCubit(oauth2manager: GetIt.instance.get()),
  );

  GetIt.instance.registerSingleton<HomeApiService>(HomeApiServiceImpl());
  GetIt.instance.registerFactory<HomeCubit>(
    () => HomeCubit(homeApiService: GetIt.instance.get()),
  );
  GetIt.instance.registerFactory<StyleListCubit>(
    () => StyleListCubit(homeApiService: GetIt.instance.get()),
  );
  GetIt.instance.registerSingleton<SelectPhotoApiService>(
    SelectPhotoApiServiceImpl(),
  );
  GetIt.instance.registerFactory<SelectPhotoCubit>(
    () => SelectPhotoCubit(selectPhotoApiService: GetIt.instance.get()),
  );
  GetIt.instance.registerSingleton<CropPhotoApiService>(
    CropPhotoApiServiceImpl(),
  );
  GetIt.instance.registerFactory<CropPhotoCubit>(
    () => CropPhotoCubit(cropPhotoApiService: GetIt.instance.get()),
  );
  GetIt.instance.registerSingleton<GalleryApiService>(GalleryApiServiceImpl());
  GetIt.instance.registerFactory<GalleryCubit>(
    () => GalleryCubit(galleryApiService: GetIt.instance.get()),
  );
  GetIt.instance.registerSingleton<AIPromptApiService>(
    AIPromptApiServiceImpl(),
  );
  GetIt.instance.registerFactory<AIPromptCubit>(
    () => AIPromptCubit(aiPromptApiService: GetIt.instance.get()),
  );
  GetIt.instance.registerSingleton<VideoGenApiService>(
    VideoGenApiServiceImpl(),
  );
  GetIt.instance.registerFactory<VideoGenCubit>(
    () => VideoGenCubit(videoGenApiService: GetIt.instance.get()),
  );
  GetIt.instance.registerFactory<ResultCubit>(
    () => ResultCubit(dio: GetIt.instance.get()),
  );
}
