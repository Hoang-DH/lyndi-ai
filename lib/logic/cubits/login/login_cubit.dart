import 'package:vnasa/lib.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_state.dart';
part 'login_cubit.freezed.dart';

class LoginCubit extends Cubit<LoginState> {
  final Oauth2Manager<AuthenticationDto> oauth2manager;

  LoginCubit({required this.oauth2manager}) : super(const LoginState.initial());

  Future<void> onLogin(
    String loginId,
    String password,
    String deviceToken,
  ) async {
    oauth2manager.add(AuthenticationDto("token", "", null));
    emit(const LoginState.success());
  }
}
