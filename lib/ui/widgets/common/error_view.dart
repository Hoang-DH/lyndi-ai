import 'package:vnasa/lib.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ErrorView extends StatelessWidget {
  final String message;
  final bool withOpacityBg;

  const ErrorView({
    super.key,
    required this.message,
    this.withOpacityBg = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.w),
      decoration: BoxDecoration(
        color: withOpacityBg ? AppColor.red20 : AppColor.errorBackground,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SvgPicture.asset(
            Assets.icons.icDangerCircle,
            colorFilter: withOpacityBg
                ? const ColorFilter.mode(AppColor.red, BlendMode.srcIn)
                : const ColorFilter.mode(AppColor.white, BlendMode.srcIn),
            width: 22,
            height: 22,
          ),
          AppConstants.kSpacingItem8,
          Expanded(
            child: RichText(
              overflow: TextOverflow.visible,
              text: TextSpan(
                text: 'Error!\n',
                style: TextStyle(
                  color: withOpacityBg ? AppColor.red : AppColor.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 14.sp,
                  height: 1.4,
                ),
                children: [
                  TextSpan(
                    text: message,
                    style: TextStyle(
                      color: withOpacityBg ? AppColor.red : AppColor.white,
                      fontWeight: FontWeight.w500,
                      fontSize: 14.sp,
                      height: 1.8,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
