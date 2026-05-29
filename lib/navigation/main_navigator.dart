import 'package:vnasa/lib.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

class MainRoute {
  /// don't forget to add [settings] parameter to the method [MaterialPageRoute]
  /// this will help to popUntil the route
  @protected
  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case TopPage.routeName:
        return MaterialPageRoute(
          builder: (context) => const TopPage(),
          settings: settings,
        );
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

class MainNavigator extends StatelessWidget {
  const MainNavigator({super.key});

  @override
  Widget build(BuildContext context) {
    return NavigatorSupport(
      key: GetIt.instance.get<NavigationService>().mainNavigationKey,
      initialRoute: TopPage.routeName,
      onGenerateRoute: (settings) {
        return MainRoute.onGenerateRoute(settings);
      },
    );
  }
}
