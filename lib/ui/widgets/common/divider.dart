import 'package:flutter/material.dart';
import 'package:vnasa/lib.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CommonDivider extends StatelessWidget {
  final Color? color;
  const CommonDivider({super.key, this.color});

  @override
  Widget build(BuildContext context) {
    return Container(height: 1.h, color: color ?? AppColor.white1);
  }
}
