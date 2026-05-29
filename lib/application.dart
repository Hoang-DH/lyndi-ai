import 'lib.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

class Application extends StatelessWidget {
  const Application({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          navigatorKey: GetIt.instance.get<NavigationService>().navigatorKey,
          theme: ThemeData(
            useMaterial3: true,
            fontFamily: FontFamily.yuGothic,
            visualDensity: VisualDensity.adaptivePlatformDensity,
            colorScheme: ColorScheme.fromSeed(seedColor: AppColor.main),
            scaffoldBackgroundColor: AppColor.white,
            textTheme: TextTheme(
              labelMedium: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
            inputDecorationTheme: InputDecorationTheme(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: AppColor.white50),
              ),
            ),
          ),
          supportedLocales: S.delegate.supportedLocales,
          localizationsDelegates: const [
            S.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
          ],
          home: AuthNavigation(
            //Flow after user login success this page need user NavigatorSupport
            authorizedBuilder: (context) {
              return const MainNavigator();
            },
            //Flow after user login success
            splashScreen: AppSplashPage((context) async {
              if (GetIt.instance.get<LocalService>().isAuthorized()) {
                return AuthNavigationState.authorized();
              } else {
                return AuthNavigationState.unAuthorized();
              }
            }),
            //Flow user login success this page need user NavigatorSupport
            unAuthorizedBuilder: (context) {
              return const AuthenticationNavigator();
            },
            maintenanceBuilder: (context) => Container(),
          ),
        );
      },
    );
  }
}
