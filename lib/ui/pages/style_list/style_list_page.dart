import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get_it/get_it.dart';
import 'package:vnasa/lib.dart';
import '../home/widgets/widgets.dart';

class StyleListPage extends StatelessWidget {
  static const routeName = '/style-list';
  final String initialCategoryId;

  const StyleListPage({super.key, required this.initialCategoryId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          GetIt.instance.get<StyleListCubit>()..loadCategory(initialCategoryId),
      child: const StyleListView(),
    );
  }
}

class StyleListView extends StatefulWidget {
  const StyleListView({super.key});

  @override
  State<StyleListView> createState() => _StyleListViewState();
}

class _StyleListViewState extends State<StyleListView> {
  final List<Map<String, String>> _categories = [
    {'id': 'monochrome', 'title': 'Monochrome'},
    {'id': 'trending', 'title': 'Trending'},
    {'id': 'holi_festival', 'title': 'Holi Festival'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFFFF),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header: Back Button + Title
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
                    S.of(context).style_list_title,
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

            // Horizontal Scrollable Tags List
            BlocBuilder<StyleListCubit, StyleListState>(
              builder: (context, state) {
                final activeCategoryId = state.maybeWhen(
                  success: (_, categoryId) => categoryId,
                  orElse: () => '',
                );

                return SizedBox(
                  height: 40.h,
                  child: ListView.separated(
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    scrollDirection: Axis.horizontal,
                    itemCount: _categories.length,
                    separatorBuilder: (context, index) => SizedBox(width: 8.w),
                    itemBuilder: (context, index) {
                      final item = _categories[index];
                      final isSelected = item['id'] == activeCategoryId;

                      return GestureDetector(
                        onTap: () {
                          context.read<StyleListCubit>().loadCategory(
                            item['id']!,
                          );
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 16.w,
                            vertical: 8.h,
                          ),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: isSelected
                                ? const Color(0xFF8D38FD)
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(20.r),
                            border: Border.all(
                              color: isSelected
                                  ? const Color(0xFF8D38FD)
                                  : const Color(0xFFE6C7FF),
                              width: isSelected ? 2.r : 1.r,
                            ),
                          ),
                          child: Text(
                            item['title']!,
                            style: TextStyle(
                              fontFamily: 'YuGothic',
                              fontSize: 14.sp,
                              fontWeight: FontWeight.bold,
                              color: isSelected
                                  ? Colors.white
                                  : const Color(0xFF19191A),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),

            SizedBox(height: 24.h),

            // 2-Column Grid of StyleCards
            Expanded(
              child: BlocBuilder<StyleListCubit, StyleListState>(
                builder: (context, state) {
                  return state.when(
                    initial: () => const _LoadingView(),
                    loading: () => const _LoadingView(),
                    error: (message) => _ErrorView(message: message),
                    success: (cards, categoryId) {
                      if (cards.isEmpty) {
                        return Center(child: Text(S.of(context).no_data));
                      }

                      return GridView.builder(
                        padding: EdgeInsets.symmetric(horizontal: 20.w),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 16.w,
                          mainAxisSpacing: 24.h,
                          childAspectRatio: 175.w / 251.h,
                        ),
                        itemCount: cards.length,
                        itemBuilder: (context, index) {
                          return StyleCard(
                            item: cards[index],
                            width: 175.w,
                            height: 251.h,
                          );
                        },
                      );
                    },
                  );
                },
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
    return const Center(
      child: CircularProgressIndicator(
        valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF8D38FD)),
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  final String message;

  const _ErrorView({required this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Text(
          message,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: 'YuGothic',
            fontSize: 16.sp,
            color: const Color(0xFF19191A),
          ),
        ),
      ),
    );
  }
}
