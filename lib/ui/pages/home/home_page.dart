import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get_it/get_it.dart';
import 'package:vnasa/lib.dart';
import 'widgets/widgets.dart';

class HomePage extends StatefulWidget {
  static const routeName = '/home';

  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

  late final GalleryCubit _galleryCubit;
  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _galleryCubit = GetIt.instance.get<GalleryCubit>();
    _pages = [
      HomeView(onSelectTab: _onTabSelected),
      const VideoGenPage(),
      const GalleryView(),
      const AIPromptPage(),
    ];
  }

  void _onTabSelected(int index) {
    // Reload gallery data each time the user switches to the Gallery tab.
    if (index == 2) {
      _galleryCubit.loadImages();
    }
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _galleryCubit,
      child: Scaffold(
        backgroundColor: const Color(0xFFFFFFFF),
        body: IndexedStack(index: _currentIndex, children: _pages),
        bottomNavigationBar: HomeBottomNav(
          currentIndex: _currentIndex,
          onTap: _onTabSelected,
        ),
      ),
    );
  }
}

class HomeView extends StatefulWidget {
  final ValueChanged<int>? onSelectTab;

  const HomeView({super.key, this.onSelectTab});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  late final HomeCubit _cubit;

  @override
  void initState() {
    super.initState();
    _cubit = GetIt.instance.get<HomeCubit>();
    _cubit.loadSections();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _cubit,
      child: Scaffold(
        backgroundColor: const Color(0xFFFFFFFF),
        body: Stack(
          children: [
            // Top Sparkle Gradient Background
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Container(
                height: 311.h,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFFE2D4FF), Color(0x00FFFFFF)],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
              ),
            ),
            // Content
            SafeArea(
              child: RefreshIndicator(
                color: const Color(0xFF8D38FD),
                onRefresh: () => _cubit.loadSections(),
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const HomeAppBar(),
                      HomeCategoryTabs(onSelectTab: widget.onSelectTab),
                      SizedBox(height: 16.h),
                      BlocBuilder<HomeCubit, HomeState>(
                        builder: (context, state) {
                          return state.when(
                            initial: () => const _LoadingView(),
                            loading: () => const _LoadingView(),
                            error: (message) => _ErrorView(
                              message: message,
                              onRetry: () => _cubit.loadSections(),
                            ),
                            success: (sections) {
                              if (sections.isEmpty) {
                                return Center(
                                  child: Padding(
                                    padding: EdgeInsets.only(top: 100.h),
                                    child: Text(S.of(context).no_data),
                                  ),
                                );
                              }
                              return ListView.separated(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: sections.length,
                                separatorBuilder: (context, index) =>
                                    SizedBox(height: 24.h),
                                itemBuilder: (context, index) {
                                  return StyleSection(section: sections[index]);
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
}

class _LoadingView extends StatelessWidget {
  const _LoadingView();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 300.h,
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
      height: 300.h,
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
