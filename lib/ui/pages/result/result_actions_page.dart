import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:vnasa/lib.dart';
import 'result_image_view.dart';

class ResultActionsPage extends StatefulWidget {
  static const routeName = '/result-actions';

  final ResultPageArguments arguments;

  const ResultActionsPage({super.key, required this.arguments});

  @override
  State<ResultActionsPage> createState() => _ResultActionsPageState();
}

class _ResultActionsPageState extends State<ResultActionsPage> {
  bool _showOriginal = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFFFF),
      body: SafeArea(
        child: BlocConsumer<ResultCubit, ResultState>(
          listener: (context, state) {
            state.maybeWhen(
              downloaded: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(S.of(context).result_actions_download_success),
                    backgroundColor: const Color(0xFF34C759),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
              error: (message) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(message),
                    backgroundColor: const Color(0xFFFF3B30),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
              orElse: () {},
            );
          },
          builder: (context, state) {
            final isDownloading = state.maybeWhen(
              downloading: () => true,
              orElse: () => false,
            );

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header: Back + Title + Home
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

                      // Title
                      Text(
                        'Result',
                        style: TextStyle(
                          fontFamily: 'YuGothic',
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF000000),
                        ),
                      ),

                      // Home Button
                      GestureDetector(
                        onTap: () {
                          Navigator.popUntil(
                            context,
                            ModalRoute.withName(HomePage.routeName),
                          );
                        },
                        child: Container(
                          width: 24.w,
                          height: 24.h,
                          alignment: Alignment.center,
                          child: SvgPicture.asset(
                            Assets.icons.home,
                            width: 24.w,
                            height: 24.h,
                            colorFilter: const ColorFilter.mode(
                              Color(0xFF000000),
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 8.h),

                // Image Container with Flip Button overlay
                Align(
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

                SizedBox(height: 24.h),

                // Successfully Row
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SvgPicture.asset(
                        Assets.icons.icCheckedCircleOutline,
                        width: 20.w,
                        height: 20.h,
                        colorFilter: const ColorFilter.mode(
                          Color(0xFF34C759),
                          BlendMode.srcIn,
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Text(
                        S.of(context).result_actions_success,
                        style: TextStyle(
                          fontFamily: 'YuGothic',
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF34C759),
                        ),
                      ),
                    ],
                  ),
                ),

                const Spacer(),

                // Buttons Row
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
                  child: Row(
                    children: [
                      // Download Button
                      Expanded(
                        child: GestureDetector(
                          onTap: isDownloading
                              ? null
                              : () {
                                  context.read<ResultCubit>().downloadImage(
                                        widget.arguments.generatedImageUrl,
                                      );
                                },
                          child: Container(
                            height: 48.h,
                            decoration: BoxDecoration(
                              color: const Color(0xFF8D38FD),
                              borderRadius: BorderRadius.circular(100.r),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(0xFF8D38FD).withValues(alpha: 0.15),
                                  offset: const Offset(0, 4),
                                  blurRadius: 10.r,
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                if (isDownloading)
                                  SizedBox(
                                    width: 18.w,
                                    height: 18.h,
                                    child: const CircularProgressIndicator(
                                      strokeWidth: 2,
                                      valueColor: AlwaysStoppedAnimation<Color>(
                                        Colors.white,
                                      ),
                                    ),
                                  )
                                else ...[
                                  Icon(
                                    Icons.file_download_outlined,
                                    color: Colors.white,
                                    size: 20.w,
                                  ),
                                  SizedBox(width: 8.w),
                                  Text(
                                    S.of(context).result_actions_download,
                                    style: TextStyle(
                                      fontFamily: 'YuGothic',
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 12.w),
                      // Share Button
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            context.read<ResultCubit>().shareImage(
                                  widget.arguments.generatedImageUrl,
                                );
                          },
                          child: Container(
                            height: 48.h,
                            decoration: BoxDecoration(
                              color: Colors.transparent,
                              borderRadius: BorderRadius.circular(100.r),
                              border: Border.all(
                                color: const Color(0xFF8D38FD),
                                width: 1.5.r,
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.share_outlined,
                                  color: const Color(0xFF8D38FD),
                                  size: 20.w,
                                ),
                                SizedBox(width: 8.w),
                                Text(
                                  S.of(context).result_actions_share,
                                  style: TextStyle(
                                    fontFamily: 'YuGothic',
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.bold,
                                    color: const Color(0xFF8D38FD),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
