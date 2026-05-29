import 'package:vnasa/lib.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppSplashPage extends SplashPage {
  const AppSplashPage(super.initializeApp, {super.key});

  @override
  SplashPageState<AppSplashPage> createState() => _AppSplashPageState();
}

class _AppSplashPageState extends SplashPageState<AppSplashPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: SizedBox(
              height: 50,
              width: double.infinity,
              child: CommonText('Splash Screen', textAlign: TextAlign.center),
            ),
          ),
        ),
      ),
    );
  }
}
