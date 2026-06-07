import 'package:dio/dio.dart';
import 'oauth2_manager.dart';

typedef OAuthInfoMixinParse = OAuthInfoMixin Function(Map map);

class Oauth2Interceptor extends QueuedInterceptorsWrapper {
  static const tag = 'Oauth2Interceptor';

  Dio dio;
  Dio oauth2Dio;
  String pathRefreshToken;
  String keyRefreshToken = 'refresh_token';
  Oauth2Manager<OAuthInfoMixin?> tokenProvider;
  OAuthInfoMixinParse parserJson;

  Oauth2Interceptor({
    required this.dio,
    required this.oauth2Dio,
    required this.pathRefreshToken,
    required this.tokenProvider,
    required this.parserJson,
    this.keyRefreshToken = 'refresh_token',
  });

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (options.connectTimeout == null ||
        options.connectTimeout == Duration.zero) {
      options.connectTimeout = const Duration(seconds: 30);
    }
    if (options.receiveTimeout == null ||
        options.receiveTimeout == Duration.zero) {
      options.receiveTimeout = const Duration(seconds: 30);
    }

    // Check if user login or not. If not will call handler.next(options) to continue
    if (tokenProvider.currentValue == null) {
      return handler.next(options);
    }

    // Check if system use expiredTime
    final expiredTime = tokenProvider.currentValue?.expiredTime;
    bool isExpired = false;
    if (expiredTime != null) {
      final expiredTimeConvert = DateTime.fromMillisecondsSinceEpoch(
        expiredTime * 1000,
      );
      isExpired = DateTime.now().isAfter(expiredTimeConvert);
    }

    // Call refresh token when time expired
    if (isExpired) {
      oauth2Dio
          .post(
            pathRefreshToken,
            data: {keyRefreshToken: tokenProvider.currentValue?.refreshToken},
          )
          .then(
            (value) {
              tokenProvider.add(parserJson(value.data));
              options.headers["Authorization"] =
                  'Bearer ${tokenProvider.currentValue?.accessToken}';
              handler.next(options);
            },
            onError: (error) {
              tokenProvider.add(null);
              handler.reject(error);
            },
          );
    } else {
      options.headers.putIfAbsent(
        'Authorization',
        () => 'Bearer ${tokenProvider.currentValue?.accessToken}',
      );
      handler.next(options);
    }
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.response?.statusCode == 401 && tokenProvider.currentValue != null) {
      RequestOptions options = err.response!.requestOptions;
      oauth2Dio
          .post(
            pathRefreshToken,
            data: {keyRefreshToken: tokenProvider.currentValue?.refreshToken},
          )
          .then(
            (value) {
              tokenProvider.add(parserJson(value.data));
              options.headers["Authorization"] =
                  'Bearer ${tokenProvider.currentValue?.accessToken}';
              dio
                  .fetch(options)
                  .then(
                    (value) {
                      handler.resolve(value);
                    },
                    onError: (error) {
                      handler.reject(error);
                    },
                  );
            },
            onError: (error) {
              tokenProvider.add(null);
              handler.reject(error);
            },
          );
    } else {
      handler.next(err);
    }
  }
}
