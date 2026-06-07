import 'package:dio/dio.dart';

class ClientIdInterceptor extends Interceptor {
  final String clientId;

  ClientIdInterceptor(this.clientId);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.headers['X-Client-Id'] = clientId;
    super.onRequest(options, handler);
  }
}
