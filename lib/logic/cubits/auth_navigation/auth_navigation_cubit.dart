export 'auth_navigation_cubit.dart';
import 'package:vnasa/lib.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
part 'auth_navigation_state.dart';

class AuthNavigationCubit extends Cubit<AuthNavigationState> {
  AuthNavigationCubit() : super(AuthNavigationState.loadConfig()) {
    GetIt.instance
        .get<Oauth2Manager<AuthenticationDto>>()
        .controller
        .stream
        .listen((event) {
          if (event != null) {
            emit(AuthNavigationState.authorized());
          } else {
            emit(AuthNavigationState.unAuthorized());
          }
        });
  }

  void setState(AuthNavigationState state) {
    emit(state);
  }

  void setAuthorized(bool isAuthorized) {
    emit(
      isAuthorized
          ? AuthNavigationState.authorized()
          : AuthNavigationState.unAuthorized(),
    );
  }
}
