import 'package:vnasa/lib.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

class MainRoute {
  /// don't forget to add [settings] parameter to the method [MaterialPageRoute]
  /// this will help to popUntil the route
  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case HomePage.routeName:
        return MaterialPageRoute(
          builder: (context) => const HomePage(),
          settings: settings,
        );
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
      case StyleListPage.routeName:
        final categoryId = settings.arguments as String? ?? '';
        return MaterialPageRoute(
          builder: (context) => StyleListPage(initialCategoryId: categoryId),
          settings: settings,
        );
      case StyleDetailPage.routeName:
        final item = settings.arguments as StyleCardDto;
        return MaterialPageRoute(
          builder: (context) => StyleDetailPage(item: item),
          settings: settings,
        );
      case SelectPhotoPage.routeName:
        return MaterialPageRoute(
          builder: (context) => const SelectPhotoPage(),
          settings: settings,
        );
      case CropPhotoPage.routeName:
        final selectedPhoto = settings.arguments as AlbumPhotoDto;
        return MaterialPageRoute(
          builder: (context) => CropPhotoPage(photo: selectedPhoto),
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
      initialRoute: HomePage.routeName,
      onGenerateRoute: (settings) {
        return MainRoute.onGenerateRoute(settings);
      },
    );
  }
}
