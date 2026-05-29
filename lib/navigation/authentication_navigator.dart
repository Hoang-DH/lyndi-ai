import 'package:vnasa/lib.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

class AuthenticationRoute {
  /// don't forget to add [settings] parameter to the method [MaterialPageRoute]
  /// this will help to popUntil the route
  @protected
  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case LoginPage.routeName:
        return MaterialPageRoute(
          builder: (context) => const LoginPage(),
          settings: settings,
        );
      default:
        return null;
    }
  }
}

class AuthenticationNavigator extends StatelessWidget {
  const AuthenticationNavigator({super.key});

  @override
  Widget build(BuildContext context) {
    return NavigatorSupport(
      key: GetIt.instance.get<NavigationService>().authNavigationKey,
      initialRoute: LoginPage.routeName,
      onGenerateRoute: (settings) {
        return AuthenticationRoute.onGenerateRoute(settings);
      },
    );
  }
}
