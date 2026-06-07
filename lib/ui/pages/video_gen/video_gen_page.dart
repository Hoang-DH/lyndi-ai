import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get_it/get_it.dart';
import 'package:vnasa/lib.dart';

class VideoGenPage extends StatelessWidget {
  static const routeName = '/video-gen';

  const VideoGenPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetIt.instance.get<VideoGenCubit>()..loadSections(),
      child: const VideoGenView(),
    );
  }
}

class VideoGenView extends StatelessWidget {
  const VideoGenView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFFFF),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildAppBar(context),
            Expanded(
              child: BlocBuilder<VideoGenCubit, VideoGenState>(
                builder: (context, state) {
                  return state.when(
                    initial: () => const _LoadingView(),
                    loading: () => const _LoadingView(),
                    error: (message) => _ErrorView(
                      message: message,
                      onRetry: () =>
                          context.read<VideoGenCubit>().loadSections(),
                    ),
                    success: (sections) => RefreshIndicator(
                      color: const Color(0xFF8D38FD),
                      onRefresh: () =>
                          context.read<VideoGenCubit>().loadSections(),
                      child: ListView.separated(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: EdgeInsets.only(top: 8.h, bottom: 32.h),
                        itemCount: sections.length,
                        separatorBuilder: (context, index) =>
                            SizedBox(height: 24.h),
                        itemBuilder: (context, index) {
                          return _VideoGenSection(section: sections[index]);
                        },
                      ),
                    ),
                  );
                },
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
                S.of(context).nav_video_gen,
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
            // Right Actions: PRO badge + menu
            Row(
              children: [
                // PRO Badge – purple/blue gradient matching the design screenshot
                Container(
                  width: 70.w,
                  height: 26.h,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(45.r),
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFF6C3FE8), // Deep violet
                        Color(0xFF8E5CF6), // Purple
                        Color(0xFF3FA9F5), // Blue
                      ],
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0x408D38FD),
                        offset: const Offset(0, 2),
                        blurRadius: 6.r,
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
}

// ───────────────────────────────────────────────────────────
//  Section widget
// ───────────────────────────────────────────────────────────
class _VideoGenSection extends StatelessWidget {
  final VideoGenSectionDto section;

  const _VideoGenSection({required this.section});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section Title
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Text(
            section.title,
            style: TextStyle(
              fontFamily: 'YuGothic',
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF19191A),
            ),
          ),
        ),
        SizedBox(height: 12.h),
        // Horizontal scroll of cards
        SizedBox(
          height: 220.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            itemCount: section.items.length,
            separatorBuilder: (context, index) => SizedBox(width: 12.w),
            itemBuilder: (context, index) {
              return _VideoGenCard(item: section.items[index]);
            },
          ),
        ),
      ],
    );
  }
}

// ───────────────────────────────────────────────────────────
//  Card widget
// ───────────────────────────────────────────────────────────
class _VideoGenCard extends StatelessWidget {
  final VideoGenDto item;

  const _VideoGenCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          SelectPhotoPage.routeName,
          arguments: SelectPhotoPageArguments(
            flowType: 'video_gen',
            initialPrompt: item.title,
          ),
        );
      },
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16.r),
        child: Stack(
          children: [
            // Thumbnail background
            SizedBox(
              width: 140.w,
              height: 220.h,
              child: item.thumbnailUrl != null
                  ? Image.network(
                      item.thumbnailUrl!,
                      width: 140.w,
                      height: 220.h,
                      fit: BoxFit.cover,
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return _buildThumbnailPlaceholder();
                      },
                      errorBuilder: (context, error, stackTrace) {
                        return _buildThumbnailPlaceholder();
                      },
                    )
                  : _buildThumbnailPlaceholder(),
            ),

            // Dark gradient overlay (bottom)
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              height: 100.h,
              child: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.transparent, Color(0xE6000000)],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
              ),
            ),

            // Label pill at the bottom
            Positioned(
              left: 12.w,
              right: 12.w,
              bottom: 12.h,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                decoration: BoxDecoration(
                  color: const Color(0xCC1A1A1A),
                  borderRadius: BorderRadius.circular(30.r),
                ),
                child: Text(
                  item.title,
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: 'YuGothic',
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildThumbnailPlaceholder() {
    return Container(
      width: 140.w,
      height: 220.h,
      color: const Color(0xFF1A1A1A),
      child: Icon(
        Icons.play_circle_outline,
        color: const Color(0xFF444444),
        size: 36.sp,
      ),
    );
  }
}

// ───────────────────────────────────────────────────────────
//  Loading / Error views
// ───────────────────────────────────────────────────────────
class _LoadingView extends StatelessWidget {
  const _LoadingView();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: CircularProgressIndicator(
        valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF8D38FD)),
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
    return Center(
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
    );
  }
}
