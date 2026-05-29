import 'package:flutter/material.dart';
import 'package:vnasa/lib.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SuccessView extends StatelessWidget {
  final String message;
  const SuccessView({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.w),
      decoration: BoxDecoration(
        color: AppColor.green.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SvgPicture.asset(
            Assets.icons.icCheckedCircleOutline,
            width: 22,
            height: 22,
          ),
          AppConstants.kSpacingItem8,
          RichText(
            text: TextSpan(
              text: 'Success!\n',
              style: TextStyle(
                color: AppColor.green,
                fontWeight: FontWeight.w700,
                fontSize: 14.sp,
                height: 1.4,
              ),
              children: [
                TextSpan(
                  text: message,
                  style: TextStyle(
                    color: AppColor.green,
                    fontWeight: FontWeight.w500,
                    fontSize: 14.sp,
                    height: 1.8,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
