import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:vnasa/lib.dart';
import 'result_image_view.dart';

class ResultPageArguments {
  final String originalImageUrl;
  final String generatedImageUrl;

  ResultPageArguments({
    required this.originalImageUrl,
    required this.generatedImageUrl,
  });
}

class ResultPage extends StatefulWidget {
  static const routeName = '/result';

  final ResultPageArguments arguments;

  const ResultPage({super.key, required this.arguments});

  @override
  State<ResultPage> createState() => _ResultPageState();
}

class _ResultPageState extends State<ResultPage> {
  bool _showOriginal = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFFFF),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header: Back + Done
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Back Button
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: 24.w,
                      height: 24.h,
                      alignment: Alignment.center,
                      child: SvgPicture.asset(
                        Assets.icons.back,
                        width: 24.w,
                        height: 24.h,
                      ),
                    ),
                  ),

                  // Save Button
                  GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        ResultActionsPage.routeName,
                        arguments: widget.arguments,
                      );
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 6.h,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF8D38FD),
                        borderRadius: BorderRadius.circular(100.r),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(
                              0xFF8D38FD,
                            ).withValues(alpha: 0.15),
                            offset: const Offset(0, 2),
                            blurRadius: 4.r,
                          ),
                        ],
                      ),
                      child: Text(
                        S.of(context).result_save,
                        style: TextStyle(
                          fontFamily: 'YuGothic',
                          fontSize: 12.sp,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 8.h),

            // Image Container with Flip Button overlay
            Expanded(
              child: Align(
                alignment: Alignment.topCenter,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20.r),
                    child: SizedBox(
                      width: 335.w,
                      height: 400.h,
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          // Background / Preview Image
                          AnimatedSwitcher(
                            duration: const Duration(milliseconds: 250),
                            transitionBuilder: (child, animation) {
                              return FadeTransition(
                                opacity: animation,
                                child: child,
                              );
                            },
                            layoutBuilder: (currentChild, previousChildren) {
                              return Stack(
                                fit: StackFit.expand,
                                children: [...previousChildren, ?currentChild],
                              );
                            },
                            child: SizedBox.expand(
                              key: ValueKey(_showOriginal),
                              child: ResultImageView(
                                imagePath: _showOriginal
                                    ? widget.arguments.originalImageUrl
                                    : widget.arguments.generatedImageUrl,
                              ),
                            ),
                          ),

                          // Flip Button overlayed at bottom right
                          Positioned(
                            bottom: 16.h,
                            right: 16.w,
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  _showOriginal = !_showOriginal;
                                });
                              },
                              child: Container(
                                width: 40.w,
                                height: 40.w,
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.3),
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: Colors.white.withValues(alpha: 0.2),
                                    width: 1.r,
                                  ),
                                ),
                                child: Center(
                                  child: SvgPicture.asset(
                                    Assets.icons.flip,
                                    width: 24.w,
                                    height: 24.h,
                                    colorFilter: const ColorFilter.mode(
                                      Colors.white,
                                      BlendMode.srcIn,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
