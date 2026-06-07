import 'dart:io';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:vnasa/lib.dart';

class ProcessingPageArguments {
  final String imageUrl;
  final CropPhotoCubit cubit;
  final String prompt;
  final String? flowType;

  ProcessingPageArguments({
    required this.imageUrl,
    required this.cubit,
    required this.prompt,
    this.flowType,
  });
}

class ProcessingPage extends StatefulWidget {
  static const routeName = '/processing';

  final String imageUrl;
  final String prompt;
  final String? flowType;

  const ProcessingPage({
    super.key,
    required this.imageUrl,
    required this.prompt,
    this.flowType,
  });

  @override
  State<ProcessingPage> createState() => _ProcessingPageState();
}

class _ProcessingPageState extends State<ProcessingPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulseController;
  late final Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(begin: 0.75, end: 1.0).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<CropPhotoCubit, CropPhotoState>(
      listener: (context, state) {
        state.maybeWhen(
          success: (_, generatedImageUrl) {
            Navigator.pushReplacementNamed(
              context,
              ResultPage.routeName,
              arguments: ResultPageArguments(
                originalImageUrl: widget.imageUrl,
                generatedImageUrl: generatedImageUrl,
              ),
            );
          },
          error: (_, message) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(message),
                backgroundColor: Colors.redAccent,
              ),
            );
            Navigator.pop(context);
          },
          orElse: () {},
        );
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFFFFFFF),
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: SvgPicture.asset(
                        Assets.icons.back,
                        width: 24.w,
                        height: 24.h,
                      ),
                    ),
                    SizedBox(width: 10.w),
                    Text(
                      S.of(context).processing_title,
                      style: TextStyle(
                        fontFamily: 'YuGothic',
                        fontSize: 20.sp,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF19191A),
                      ),
                    ),
                  ],
                ),
              ),

              // Image with overlay + loader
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
                            // Background image
                            widget.imageUrl.startsWith('http')
                                ? Image.network(
                                    widget.imageUrl,
                                    fit: BoxFit.cover,
                                  )
                                : Image.file(
                                    File(widget.imageUrl),
                                    fit: BoxFit.cover,
                                  ),

                            // Dark overlay (50% black, matching Figma fill_FAY697)
                            Container(color: const Color(0x80000000)),

                            // Centered loader content
                            Center(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  // Animated pulsing sparkle
                                  AnimatedBuilder(
                                    animation: _pulseAnimation,
                                    builder: (context, child) =>
                                        Transform.scale(
                                      scale: _pulseAnimation.value,
                                      child: child,
                                    ),
                                    child: SizedBox(
                                      width: 80.w,
                                      height: 80.w,
                                      child: CustomPaint(
                                        painter: _SparklePainter(),
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 16.h),
                                  Text(
                                    S.of(context).processing_message,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontFamily: 'YuGothic',
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            // Overlay Retake Button at the bottom-left corner
                            Positioned(
                              bottom: 12.h,
                              left: 12.w,
                              child: GestureDetector(
                                onTap: () => Navigator.pop(context),
                                child: Container(
                                  width: 36.w,
                                  height: 36.h,
                                  decoration: BoxDecoration(
                                    color: Colors.black.withValues(alpha: 0.4),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Center(
                                    child: SvgPicture.asset(
                                      Assets.icons.retake,
                                      width: 20.w,
                                      height: 20.h,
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

              if (widget.flowType == null || widget.flowType == 'ai_prompt') ...[
                SizedBox(height: 16.h),

                // Bottom Area: Read-only textfield + disabled generate button
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(
                        color: const Color(0xFF8D38FD),
                        width: 1.5.r,
                      ),
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                    padding:
                        EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
                    child: Text(
                      widget.prompt.isNotEmpty ? widget.prompt : 'Make he cry',
                      style: TextStyle(
                        fontFamily: 'YuGothic',
                        fontSize: 14.sp,
                        color: const Color(0xFF19191A),
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 16.h),

                // Disabled Generate CTA Button
                Padding(
                  padding: EdgeInsets.only(
                    left: 20.w,
                    right: 20.w,
                    bottom: 24.h,
                  ),
                  child: Container(
                    height: 52.h,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: const Color(0xFF8D38FD)
                          .withValues(alpha: 0.3), // Faded purple
                      borderRadius: BorderRadius.circular(100.r),
                    ),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SvgPicture.asset(
                              Assets.icons.enhance,
                              width: 18.w,
                              height: 18.h,
                              colorFilter: const ColorFilter.mode(
                                Colors.white,
                                BlendMode.srcIn,
                              ),
                            ),
                            SizedBox(width: 8.w),
                            Text(
                              S.of(context).crop_photo_generate,
                              style: TextStyle(
                                fontFamily: 'YuGothic',
                                fontSize: 16.sp,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                        Positioned(
                          right: 16.w,
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 6.w,
                              vertical: 2.h,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(4.r),
                            ),
                            child: Text(
                              'AD',
                              style: TextStyle(
                                fontFamily: 'YuGothic',
                                fontSize: 10.sp,
                                fontWeight: FontWeight.bold,
                                color: Colors.white.withValues(alpha: 0.6),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ] else
                SizedBox(height: 24.h),
            ],
          ),
        ),
      ),
    );
  }
}

/// Custom 4-pointed sparkle painter matching the Figma design.
class _SparklePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    _drawStar(
      canvas,
      center: Offset(size.width * 0.42, size.height * 0.52),
      radius: size.width * 0.32,
      color: const Color(0xFF7B61FF),
    );
    _drawStar(
      canvas,
      center: Offset(size.width * 0.72, size.height * 0.28),
      radius: size.width * 0.14,
      color: const Color(0xFF9D8CFF),
    );
    _drawStar(
      canvas,
      center: Offset(size.width * 0.76, size.height * 0.58),
      radius: size.width * 0.07,
      color: const Color(0xFF7B61FF),
    );
  }

  void _drawStar(
    Canvas canvas, {
    required Offset center,
    required double radius,
    required Color color,
  }) {
    final paint = Paint()..color = color;
    final path = Path();
    const int points = 4;

    for (int i = 0; i < points; i++) {
      final outerAngle = (i * (360 / points) - 90) * math.pi / 180;
      final innerAngle1 = outerAngle + (360 / points / 2) * math.pi / 180 * 0.5;
      final innerAngle2 = outerAngle - (360 / points / 2) * math.pi / 180 * 0.5;

      final outer = Offset(
        center.dx + radius * math.cos(outerAngle),
        center.dy + radius * math.sin(outerAngle),
      );
      final inner1 = Offset(
        center.dx + radius * 0.25 * math.cos(innerAngle1),
        center.dy + radius * 0.25 * math.sin(innerAngle1),
      );
      final inner2 = Offset(
        center.dx + radius * 0.25 * math.cos(innerAngle2),
        center.dy + radius * 0.25 * math.sin(innerAngle2),
      );

      if (i == 0) {
        path.moveTo(outer.dx, outer.dy);
      } else {
        path.lineTo(outer.dx, outer.dy);
      }
      path.lineTo(inner1.dx, inner1.dy);
      path.lineTo(inner2.dx, inner2.dy);
    }

    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
