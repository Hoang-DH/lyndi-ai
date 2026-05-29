import 'package:flutter/material.dart';

/// Support Nested Navigation Back Android
class NavigatorSupport extends StatefulWidget {
  final List<Page<dynamic>> pages;
  final DidRemovePageCallback? onDidRemovePage;
  final String? initialRoute;
  final RouteFactory? onGenerateRoute;
  final RouteFactory? onUnknownRoute;
  final List<NavigatorObserver> observers;
  static const String defaultRouteName = '/';
  final RouteListFactory onGenerateInitialRoutes;
  final TransitionDelegate<dynamic> transitionDelegate;

  const NavigatorSupport({
    super.key,
    this.pages = const <Page<dynamic>>[],
    this.onDidRemovePage,
    this.initialRoute,
    this.onGenerateInitialRoutes = Navigator.defaultGenerateInitialRoutes,
    this.onGenerateRoute,
    this.onUnknownRoute,
    this.transitionDelegate = const DefaultTransitionDelegate<dynamic>(),
    this.observers = const <NavigatorObserver>[],
  });

  @override
  NavigatorSupportState createState() => NavigatorSupportState();

  static NavigatorSupportState? of(BuildContext context) {
    // Handles the case where the input context is a navigator element.
    NavigatorSupportState? navigator;
    if (context is StatefulElement && context.state is NavigatorSupportState) {
      navigator = context.state as NavigatorSupportState;
    }
    navigator =
        navigator ?? context.findAncestorStateOfType<NavigatorSupportState>();
    return navigator;
  }
}

class NavigatorSupportState extends State<NavigatorSupport> {
  GlobalKey<NavigatorState> navigatorKey = GlobalKey();

  NavigatorState? _parentNavigator;

  NavigatorState get parent => _parentNavigator!;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_parentNavigator != Navigator.of(context)) {
      _parentNavigator = Navigator.of(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: navigatorKey.currentState?.canPop() ?? true,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop &&
            navigatorKey.currentState != null &&
            navigatorKey.currentState!.canPop()) {
          navigatorKey.currentState!.pop();
        }
      },
      child: GestureDetector(
        onTap: () {
          FocusScope.of(context).requestFocus(FocusNode());
        },
        child: Navigator(
          pages: widget.pages,
          key: navigatorKey,
          onGenerateRoute: widget.onGenerateRoute,
          initialRoute: widget.initialRoute,
          transitionDelegate: widget.transitionDelegate,
          observers: widget.observers,
          onGenerateInitialRoutes: widget.onGenerateInitialRoutes,
          onDidRemovePage: widget.onDidRemovePage,
          onUnknownRoute: widget.onUnknownRoute,
        ),
      ),
    );
  }
}
