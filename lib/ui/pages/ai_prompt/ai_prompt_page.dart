import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get_it/get_it.dart';
import 'package:vnasa/lib.dart';

class AIPromptPage extends StatelessWidget {
  static const routeName = '/ai-prompt';

  const AIPromptPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetIt.instance.get<AIPromptCubit>()..loadPrompts(),
      child: const AIPromptView(),
    );
  }
}

class AIPromptView extends StatefulWidget {
  const AIPromptView({super.key});

  @override
  State<AIPromptView> createState() => _AIPromptViewState();
}

class _AIPromptViewState extends State<AIPromptView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFFFF),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Custom App Bar
            _buildAppBar(context),

            Expanded(
              child: RefreshIndicator(
                color: const Color(0xFF8D38FD),
                onRefresh: () => context.read<AIPromptCubit>().loadPrompts(),
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: EdgeInsets.symmetric(
                    horizontal: 20.w,
                    vertical: 16.h,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // "+ Add new photo" dashed container
                      _buildAddPhotoContainer(context),
                      SizedBox(height: 24.h),

                      // Prompts Grid Section
                      BlocBuilder<AIPromptCubit, AIPromptState>(
                        builder: (context, state) {
                          return state.when(
                            initial: () => const _LoadingView(),
                            loading: () => const _LoadingView(),
                            error: (message) => _ErrorView(
                              message: message,
                              onRetry: () =>
                                  context.read<AIPromptCubit>().loadPrompts(),
                            ),
                            success: (prompts) {
                              if (prompts.isEmpty) {
                                return Center(
                                  child: Padding(
                                    padding: EdgeInsets.only(top: 60.h),
                                    child: Text(
                                      S.of(context).no_data,
                                      style: TextStyle(
                                        fontFamily: 'YuGothic',
                                        fontSize: 14.sp,
                                        color: const Color(0xFF5B5B5F),
                                      ),
                                    ),
                                  ),
                                );
                              }
                              return GridView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                gridDelegate:
                                    SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: 2,
                                      crossAxisSpacing: 12.w,
                                      mainAxisSpacing: 16.h,
                                      childAspectRatio: 155.w / 225.h,
                                    ),
                                itemCount: prompts.length,
                                itemBuilder: (context, index) {
                                  return _buildPromptCard(
                                    context,
                                    prompts[index],
                                  );
                                },
                              );
                            },
                          );
                        },
                      ),
                      SizedBox(height: 24.h),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
      child: SizedBox(
        height: 56.h,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Title
            Expanded(
              child: Text(
                S.of(context).nav_ai_prompt,
                style: TextStyle(
                  fontFamily: 'YuGothic',
                  fontSize: 24.sp,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF19191A),
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            SizedBox(width: 12.w),
            // Right Actions: Premium Crown Badge + Menu
            Row(
              children: [
                // PRO Gold Crown Badge
                Container(
                  width: 70.w,
                  height: 26.h,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(45.r),
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFFFFD700), // Gold
                        Color(0xFFFFA500), // Orange
                        Color(0xFFFF8C00), // Dark Orange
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
                      // Diamond icon tinted gold
                      SvgPicture.asset(
                        Assets.icons.diamond,
                        width: 12.w,
                        height: 12.h,
                        colorFilter: const ColorFilter.mode(
                          Colors.white,
                          BlendMode.srcIn,
                        ),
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
    );
  }

  Widget _buildAddPhotoContainer(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          SelectPhotoPage.routeName,
          arguments: SelectPhotoPageArguments(flowType: 'ai_prompt'),
        );
      },
      child: CustomPaint(
        painter: DashedBorderPainter(
          color: const Color(0xFF8D38FD),
          strokeWidth: 1.5,
          gap: 5,
          dashLength: 5,
          borderRadius: 16.r,
        ),
        child: Container(
          width: double.infinity,
          height: 110.h,
          decoration: BoxDecoration(
            color: const Color(0xFFFBF8FF),
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.add, size: 28.sp, color: const Color(0xFF8D38FD)),
              SizedBox(height: 8.h),
              Text(
                S.of(context).ai_prompt_add_photo,
                style: TextStyle(
                  fontFamily: 'YuGothic',
                  fontSize: 14.sp,
                  fontWeight: FontWeight.normal,
                  color: const Color(0xFF8D38FD),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPromptCard(BuildContext context, AIPromptDto prompt) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          SelectPhotoPage.routeName,
          arguments: SelectPhotoPageArguments(
            flowType: 'ai_prompt',
            initialPrompt: prompt.title,
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: const Color(0x1F242424),
              offset: const Offset(0, 4),
              blurRadius: 10.r,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Prompt Image
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
                child: prompt.imageUrl != null
                    ? Image.network(
                        prompt.imageUrl!,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) return child;
                          return Container(
                            color: const Color(0xFFF2F2F7),
                            child: const Center(
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  Color(0xFF8D38FD),
                                ),
                              ),
                            ),
                          );
                        },
                        errorBuilder: (context, error, stackTrace) {
                          return _buildImagePlaceholder();
                        },
                      )
                    : _buildImagePlaceholder(),
              ),
            ),

            // Card Text and Arrow Button
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          prompt.title,
                          style: TextStyle(
                            fontFamily: 'YuGothic',
                            fontSize: 14.sp,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF19191A),
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        SizedBox(height: 2.h),
                        Text(
                          prompt.description,
                          style: TextStyle(
                            fontFamily: 'YuGothic',
                            fontSize: 10.sp,
                            color: const Color(0xFF5B5B5F),
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Container(
                    width: 28.w,
                    height: 28.h,
                    decoration: const BoxDecoration(
                      color: Color(0xFF8D38FD),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Icon(
                        Icons.arrow_outward,
                        color: Colors.white,
                        size: 14.sp,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImagePlaceholder() {
    return Container(
      color: const Color(0xFFE5E5EA),
      width: double.infinity,
      child: Icon(
        Icons.image_not_supported,
        color: const Color(0xFFAEAEB2),
        size: 32.sp,
      ),
    );
  }
}

class _LoadingView extends StatelessWidget {
  const _LoadingView();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200.h,
      child: const Center(
        child: CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF8D38FD)),
        ),
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _ErrorView({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200.h,
      child: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                message,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'YuGothic',
                  fontSize: 14.sp,
                  color: const Color(0xFF19191A),
                ),
              ),
              SizedBox(height: 16.h),
              ElevatedButton(
                onPressed: onRetry,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF8D38FD),
                  foregroundColor: Colors.white,
                ),
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
