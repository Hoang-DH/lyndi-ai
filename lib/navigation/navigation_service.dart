import 'package:flutter/material.dart';

class NavigationService {
  final GlobalKey<NavigatorState> _navigatorKey = GlobalKey<NavigatorState>();

  final GlobalKey<NavigatorState> authNavigationKey =
      GlobalKey<NavigatorState>();

  final GlobalKey<NavigatorState> mainNavigationKey =
      GlobalKey<NavigatorState>();

  GlobalKey<NavigatorState> get navigatorKey => _navigatorKey;

  BuildContext? get context => _navigatorKey.currentContext;
}
