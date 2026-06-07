import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:vnasa/lib.dart';

class AIPromptInputPageArguments {
  final String imageUrl;
  final String selectedRatio;
  final CropPhotoCubit cubit;

  AIPromptInputPageArguments({
    required this.imageUrl,
    required this.selectedRatio,
    required this.cubit,
  });
}

class AIPromptInputPage extends StatefulWidget {
  static const routeName = '/ai-prompt-input';

  final String imageUrl;
  final String selectedRatio;

  const AIPromptInputPage({
    super.key,
    required this.imageUrl,
    required this.selectedRatio,
  });

  @override
  State<AIPromptInputPage> createState() => _AIPromptInputPageState();
}

class _AIPromptInputPageState extends State<AIPromptInputPage> {
  late final TextEditingController _promptController;

  @override
  void initState() {
    super.initState();
    _promptController = TextEditingController();
  }

  @override
  void dispose() {
    _promptController.dispose();
    super.dispose();
  }

  double _getAspectRatio(String ratio) {
    if (ratio == '1:1') return 1.0;
    if (ratio == '3:4') return 3.0 / 4.0;
    if (ratio == '9:16') return 9.0 / 16.0;
    if (ratio == '2:3') return 2.0 / 3.0;
    return 335 / 402; // Default aspect ratio matching Crop/Processing screen size
  }

  @override
  Widget build(BuildContext context) {
    final double aspectRatio = _getAspectRatio(widget.selectedRatio);

    return Scaffold(
      backgroundColor: const Color(0xFFFFFFFF),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header (Back button + Title)
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
                child: Row(
                  children: [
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
                    SizedBox(width: 10.w),
                    Text(
                      S.of(context).nav_ai_prompt,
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

              // Image Viewport Container
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20.r),
                  child: AspectRatio(
                    aspectRatio: aspectRatio,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        // Background image
                        widget.imageUrl.startsWith('http')
                            ? Image.network(widget.imageUrl, fit: BoxFit.cover)
                            : Image.file(
                                File(widget.imageUrl),
                                fit: BoxFit.cover,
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

              SizedBox(height: 24.h),

              // Enhance Prompt Label and Input Field
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      S.of(context).ai_prompt_enhance_prompt,
                      style: TextStyle(
                        fontFamily: 'YuGothic',
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF19191A),
                      ),
                    ),
                    SizedBox(height: 12.h),
                    Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFFF2F2F7),
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                      child: TextField(
                        controller: _promptController,
                        maxLines: 4,
                        minLines: 3,
                        style: TextStyle(
                          fontFamily: 'YuGothic',
                          fontSize: 14.sp,
                          color: const Color(0xFF19191A),
                        ),
                        decoration: InputDecoration(
                          hintText: S.of(context).ai_prompt_enter_placeholder,
                          hintStyle: TextStyle(
                            fontFamily: 'YuGothic',
                            fontSize: 14.sp,
                            color: const Color(0xFFAEAEB2),
                          ),
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 16.w,
                            vertical: 14.h,
                          ),
                          border: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          enabledBorder: InputBorder.none,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 32.h),

              // Generate CTA Button
              Padding(
                padding: EdgeInsets.only(
                  left: 20.w,
                  right: 20.w,
                  bottom: 24.h,
                ),
                child: GestureDetector(
                  onTap: () {
                    final promptText = _promptController.text.trim();
                    // Navigate to Processing screen first
                    Navigator.pushNamed(
                      context,
                      ProcessingPage.routeName,
                      arguments: ProcessingPageArguments(
                        imageUrl: widget.imageUrl,
                        cubit: context.read<CropPhotoCubit>(),
                        prompt: promptText,
                        flowType: 'ai_prompt',
                      ),
                    );
                    // Start generation
                    context.read<CropPhotoCubit>().generateCroppedPhoto(
                          widget.imageUrl,
                          prompt: promptText,
                        );
                  },
                  child: Container(
                    height: 52.h,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: const Color(0xFF8D38FD),
                      borderRadius: BorderRadius.circular(100.r),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF8D38FD).withValues(alpha: 0.2),
                          offset: const Offset(0, 4),
                          blurRadius: 8.r,
                        ),
                      ],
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
                              color: Colors.black.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(4.r),
                            ),
                            child: Text(
                              'AD',
                              style: TextStyle(
                                fontFamily: 'YuGothic',
                                fontSize: 10.sp,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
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
      ),
    );
  }
}
