import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:vnasa/lib.dart';

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: SafeArea(
        bottom: false,
        child: SizedBox(
          height: 56.h,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Logo/Title
              Text(
                S.of(context).home_title,
                style: TextStyle(
                  fontFamily: 'YuGothic',
                  fontSize: 24.sp,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF19191A),
                ),
              ),
              // Right Actions: PRO badge + Menu
              Row(
                children: [
                  // PRO Badge
                  Container(
                    width: 70.w,
                    height: 26.h,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(45.r),
                      gradient: const LinearGradient(
                        colors: [
                          Color(0xFF00DBFF),
                          Color(0xFF0007FF),
                          Color(0xFF9200FF),
                        ],
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0x40242424),
                          offset: const Offset(0, 2),
                          blurRadius: 4.r,
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset(
                          Assets.icons.diamond,
                          width: 12.w,
                          height: 12.h,
                        ),
                        SizedBox(width: 4.w),
                        Text(
                          'PRO',
                          style: TextStyle(
                            fontFamily: 'YuGothic',
                            fontSize: 10.sp,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 12.w),
                  // Hamburger Menu Button
                  IconButton(
                    icon: SvgPicture.asset(
                      Assets.icons.menu,
                      width: 24.w,
                      height: 24.h,
                    ),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                    onPressed: () {
                      // Action for menu button
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(56.h);
}
