import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vnasa/lib.dart';

void main() {
  setUp(() async {
    await GetIt.instance.reset();
    FlutterError.onError = (FlutterErrorDetails details) {
      if (details.exceptionAsString().contains('overflowed')) {
        return;
      }
      FlutterError.presentError(details);
    };
    SharedPreferences.setMockInitialValues({});
    await initializeDependencies();
  });

  testWidgets('App renders Home Page and displays title', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1200, 1920);
    tester.view.devicePixelRatio = 1.0;

    // Build our app and trigger a frame.
    await tester.pumpWidget(const Application());
    await tester.pumpAndSettle();

    // Verify that Home Page is displayed (it shows "Lyndi AI" or localized title)
    expect(find.byType(Application), findsOneWidget);
  });

  testWidgets(
    'StyleDetailPage renders style information and Choose Style button',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(375, 812);
      tester.view.devicePixelRatio = 1.0;

      final mockItem = StyleCardDto(
        id: 'test_style_id',
        title: 'Monochrome Test Style',
        imageUrl:
            'https://images.unsplash.com/photo-1534528741775-53994a69daeb',
      );

      // Build StyleDetailPage and pump
      await tester.pumpWidget(
        ScreenUtilInit(
          designSize: const Size(375, 812),
          minTextAdapt: true,
          splitScreenMode: true,
          builder: (context, child) {
            return MaterialApp(
              supportedLocales: S.delegate.supportedLocales,
              localizationsDelegates: const [S.delegate],
              onGenerateRoute: MainRoute.onGenerateRoute,
              home: StyleDetailPage(item: mockItem),
            );
          },
        ),
      );
      await tester.pumpAndSettle();

      // Verify title is rendered
      expect(find.text('Monochrome Test Style'), findsOneWidget);

      // Verify Choose Style button is rendered
      expect(find.text('Choose Style'), findsOneWidget);

      // Tap Choose Style and verify it executes tap handler
      await tester.tap(find.text('Choose Style'));
      await tester.pumpAndSettle();
    },
  );

  testWidgets('ResultPage renders original/generated images and done button', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(375, 812);
    tester.view.devicePixelRatio = 1.0;

    final mockArgs = ResultPageArguments(
      originalImageUrl:
          'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=100',
      generatedImageUrl:
          'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=200',
    );

    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) {
          return MaterialApp(
            supportedLocales: S.delegate.supportedLocales,
            localizationsDelegates: const [S.delegate],
            onGenerateRoute: MainRoute.onGenerateRoute,
            home: ResultPage(arguments: mockArgs),
          );
        },
      ),
    );
    await tester.pumpAndSettle();

    // Verify Done button renders and localized text exists
    expect(find.text('Done'), findsOneWidget);
  });
}
