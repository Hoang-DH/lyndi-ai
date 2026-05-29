import 'package:flutter/material.dart';
import 'package:vnasa/lib.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TopPage extends StatefulWidget {
  static const routeName = '/top';

  const TopPage({super.key});

  @override
  State<TopPage> createState() => _TopPageState();
}

class _TopPageState extends State<TopPage> {
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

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
              child: CommonText(
                S.of(context).hello_world,
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
