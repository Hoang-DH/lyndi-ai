// ignore_for_file: constant_identifier_names
import 'package:vnasa/lib.dart';
import 'dart:developer' as developer;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

typedef InitializeApp =
    Future<AuthNavigationState> Function(BuildContext context);

class AuthNavigation extends StatefulWidget {
  static const ROUTE_NAME = 'AuthNavigation';
  final Widget splashScreen; // isLogin, Config[]
  final WidgetBuilder authorizedBuilder; //Home -> .. ->
  final WidgetBuilder
  unAuthorizedBuilder; //Navigator[Login, Register, ForgotPass, OTP]
  final WidgetBuilder? maintenanceBuilder;
  final WidgetBuilder? guestBuilder; //Home -> .. ->

  const AuthNavigation({
    super.key,
    required this.splashScreen,
    required this.authorizedBuilder,
    required this.unAuthorizedBuilder,
    this.guestBuilder,
    this.maintenanceBuilder,
  });

  @override
  State<AuthNavigation> createState() => _AuthNavigationState();
}

class _AuthNavigationState extends State<AuthNavigation> {
  static const TAG = 'AuthNavigation';

  @override
  void initState() {
    super.initState();
    developer.log('initState', name: TAG);
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthNavigationCubit, AuthNavigationState>(
      bloc: context.read<AuthNavigationCubit>(),
      builder: (context, state) {
        if (state is LoadConfig) {
          // Splash screen
          return widget.splashScreen;
        } else if (state is Authorized) {
          // Home screen
          return widget.authorizedBuilder(context);
        } else if (state is UnAuthorized) {
          // Login screen
          return widget.unAuthorizedBuilder(context);
        }
        return Container();
      },
      buildWhen: (stateOld, stateCurrent) {
        return stateOld.runtimeType != stateCurrent.runtimeType;
      },
    );
  }
}
