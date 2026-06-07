import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:vnasa/lib.dart';

/// Gallery tab view.
/// Reads [GalleryCubit] from the ancestor [BlocProvider] registered in [HomePage].
/// Does NOT own the cubit lifecycle.
class GalleryView extends StatefulWidget {
  const GalleryView({super.key});

  @override
  State<GalleryView> createState() => _GalleryViewState();
}

class _GalleryViewState extends State<GalleryView> {
  // 0 = Photo, 1 = Video (Video is a future placeholder)
  int _selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFFFF),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Header ──────────────────────────────────────────────────────
            _GalleryHeader(),

            SizedBox(height: 16.h),

            // ── Photo / Video Tab Switcher ──────────────────────────────────
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: _GalleryTabBar(
                selectedIndex: _selectedTab,
                onTap: (index) => setState(() => _selectedTab = index),
              ),
            ),

            SizedBox(height: 20.h),

            // ── Content ─────────────────────────────────────────────────────
            // RefreshIndicator wraps everything so pull-to-refresh always works.
            Expanded(
              child: RefreshIndicator(
                color: const Color(0xFF8D38FD),
                onRefresh: () => context.read<GalleryCubit>().loadImages(),
                child: _selectedTab == 1
                    // Video tab — placeholder (future feature)
                    ? _ScrollableEmptyView(
                        onExplore: () => _navigateToHome(context),
                      )
                    : BlocBuilder<GalleryCubit, GalleryState>(
                        builder: (context, state) {
                          return state.when(
                            initial: () => const _LoadingView(),
                            loading: () => const _LoadingView(),
                            error: (message) => _ScrollableErrorView(
                              message: message,
                              onRetry: () =>
                                  context.read<GalleryCubit>().loadImages(),
                            ),
                            success: (images) => images.isEmpty
                                ? _ScrollableEmptyView(
                                    onExplore: () => _navigateToHome(context),
                                  )
                                : _GalleryGrid(images: images),
                          );
                        },
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _navigateToHome(BuildContext context) {
    // Pop back to home — the user will navigate to the Style selection flow
    Navigator.of(
      context,
    ).pushNamedAndRemoveUntil(HomePage.routeName, (route) => false);
  }
}

// ────────────────────────────────────────────────────────────────────────────
// Header
// ────────────────────────────────────────────────────────────────────────────

class _GalleryHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
      child: Row(
        children: [
          // Title
          Expanded(
            child: Text(
              S.of(context).gallery_title,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontFamily: 'YuGothic',
                fontSize: 24.sp,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF19191A),
              ),
            ),
          ),

          // PRO Badge (matches HomeAppBar)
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

          // Hamburger Menu
          GestureDetector(
            onTap: () {},
            child: SvgPicture.asset(
              Assets.icons.menu,
              width: 24.w,
              height: 24.h,
            ),
          ),
        ],
      ),
    );
  }
}

// ────────────────────────────────────────────────────────────────────────────
// Photo / Video Tab Bar
// ────────────────────────────────────────────────────────────────────────────

class _GalleryTabBar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onTap;

  const _GalleryTabBar({required this.selectedIndex, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40.h,
      decoration: BoxDecoration(
        color: const Color(0xFFF2F2F7),
        borderRadius: BorderRadius.circular(100.r),
      ),
      child: Row(
        children: [
          _TabItem(
            label: S.of(context).gallery_tab_photo,
            isSelected: selectedIndex == 0,
            onTap: () => onTap(0),
          ),
          _TabItem(
            label: S.of(context).gallery_tab_video,
            isSelected: selectedIndex == 1,
            onTap: () => onTap(1),
          ),
        ],
      ),
    );
  }
}

class _TabItem extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _TabItem({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: EdgeInsets.all(3.r),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFF8D38FD) : Colors.transparent,
            borderRadius: BorderRadius.circular(100.r),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: const Color(0xFF8D38FD).withValues(alpha: 0.25),
                      blurRadius: 8.r,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : [],
          ),
          child: Center(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                label,
                style: TextStyle(
                  fontFamily: 'YuGothic',
                  fontSize: 14.sp,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  color: isSelected ? Colors.white : const Color(0xFF5B5B5F),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ────────────────────────────────────────────────────────────────────────────
// Photo Grid
// ────────────────────────────────────────────────────────────────────────────

class _GalleryGrid extends StatelessWidget {
  final List<String> images;

  const _GalleryGrid({required this.images});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      physics: const BouncingScrollPhysics(
        parent: AlwaysScrollableScrollPhysics(),
      ),
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12.w,
        mainAxisSpacing: 12.h,
        childAspectRatio: 155 / 200,
      ),
      itemCount: images.length,
      itemBuilder: (context, index) {
        return _GalleryCard(imageUrl: images[index]);
      },
    );
  }
}

class _GalleryCard extends StatelessWidget {
  final String imageUrl;

  const _GalleryCard({required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16.r),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.network(
            imageUrl,
            fit: BoxFit.cover,
            loadingBuilder: (context, child, progress) {
              if (progress == null) return child;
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
            errorBuilder: (context, error, _) => Container(
              color: const Color(0xFFF2F2F7),
              child: const Center(
                child: Icon(
                  Icons.broken_image_rounded,
                  color: Color(0xFFAEAEB2),
                  size: 32,
                ),
              ),
            ),
          ),
          // Subtle bottom gradient for depth
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 60.h,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.transparent, Color(0x33000000)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ────────────────────────────────────────────────────────────────────────────
// Empty State — matches Figma exactly
// ────────────────────────────────────────────────────────────────────────────

/// Scrollable so RefreshIndicator's pull gesture is always detectable.
class _ScrollableEmptyView extends StatelessWidget {
  final VoidCallback onExplore;

  const _ScrollableEmptyView({required this.onExplore});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: SizedBox(
            height: constraints.maxHeight,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Illustration from Figma
                SvgPicture.asset(
                  Assets.icons.galleryEmpty,
                  width: 200.w,
                  height: 200.w,
                ),

                SizedBox(height: 24.h),

                // "Nothing here yet!" label
                Text(
                  S.of(context).gallery_nothing_here,
                  style: TextStyle(
                    fontFamily: 'YuGothic',
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF19191A),
                  ),
                ),

                SizedBox(height: 24.h),

                // "Explore" CTA button
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: GestureDetector(
                    onTap: onExplore,
                    child: Container(
                      height: 52.h,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: const Color(0xFF8D38FD),
                        borderRadius: BorderRadius.circular(100.r),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(
                              0xFF8D38FD,
                            ).withValues(alpha: 0.3),
                            blurRadius: 12.r,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Center(
                        child: Text(
                          S.of(context).gallery_explore,
                          style: TextStyle(
                            fontFamily: 'YuGothic',
                            fontSize: 16.sp,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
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
      },
    );
  }
}

// ────────────────────────────────────────────────────────────────────────────
// Loading & Error States
// ────────────────────────────────────────────────────────────────────────────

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

/// Scrollable so RefreshIndicator's pull gesture is always detectable.
class _ScrollableErrorView extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _ScrollableErrorView({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: SizedBox(
            height: constraints.maxHeight,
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
                        fontSize: 16.sp,
                        color: const Color(0xFF19191A),
                      ),
                    ),
                    SizedBox(height: 16.h),
                    GestureDetector(
                      onTap: onRetry,
                      child: Container(
                        height: 52.h,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: const Color(0xFF8D38FD),
                          borderRadius: BorderRadius.circular(100.r),
                        ),
                        child: Center(
                          child: Text(
                            'Retry',
                            style: TextStyle(
                              fontFamily: 'YuGothic',
                              fontSize: 16.sp,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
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
        );
      },
    );
  }
}
