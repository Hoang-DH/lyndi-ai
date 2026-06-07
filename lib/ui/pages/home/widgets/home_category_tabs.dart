import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:vnasa/lib.dart';

class HomeCategoryTabs extends StatefulWidget {
  final ValueChanged<int>? onSelectTab;

  const HomeCategoryTabs({super.key, this.onSelectTab});

  @override
  State<HomeCategoryTabs> createState() => _HomeCategoryTabsState();
}

class _HomeCategoryTabsState extends State<HomeCategoryTabs> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 16.h),
      padding: EdgeInsets.symmetric(
        horizontal: 12.w,
      ), // Slight adjustment for spacing
      child: Column(
        children: [
          // Row 1: AI Prompt, Expand, Remove, More/Less
          Row(
            children: [
              Expanded(
                child: _buildTabItem(
                  context,
                  iconPath: Assets.icons.aiPromptTab,
                  label: S.of(context).home_tab_ai_prompt,
                  onTap: () {
                    widget.onSelectTab?.call(3);
                  },
                ),
              ),
              Expanded(
                child: _buildTabItem(
                  context,
                  iconPath: Assets.icons.expand,
                  label: S.of(context).home_tab_expand,
                  onTap: () {},
                ),
              ),
              Expanded(
                child: _buildTabItem(
                  context,
                  iconPath: Assets.icons.remove,
                  label: S.of(context).home_tab_remove,
                  onTap: () {},
                ),
              ),
              Expanded(
                child: _buildTabItem(
                  context,
                  iconPath: _isExpanded
                      ? Assets.icons.arrowDown
                      : Assets.icons.arrowUp,
                  label: _isExpanded
                      ? S.of(context).home_tab_less
                      : S.of(context).home_tab_more,
                  onTap: () {
                    setState(() {
                      _isExpanded = !_isExpanded;
                    });
                  },
                ),
              ),
            ],
          ),

          // Row 2 (Visible only when expanded): Enhance, Retake, AI Background, (Empty Slot)
          if (_isExpanded) ...[
            SizedBox(height: 16.h),
            Row(
              children: [
                Expanded(
                  child: _buildTabItem(
                    context,
                    iconPath: Assets.icons.enhance,
                    label: S.of(context).home_tab_enhance,
                    onTap: () {},
                  ),
                ),
                Expanded(
                  child: _buildTabItem(
                    context,
                    iconPath: Assets.icons.retake,
                    label: S.of(context).home_tab_retake,
                    onTap: () {},
                  ),
                ),
                Expanded(
                  child: _buildTabItem(
                    context,
                    iconPath: Assets.icons.aiBackground,
                    label: S.of(context).home_tab_ai_background,
                    onTap: () {},
                  ),
                ),
                const Expanded(
                  child: SizedBox(), // Empty slot to align with row 1 columns
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildTabItem(
    BuildContext context, {
    required String iconPath,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Circular Icon Button
          Container(
            width: 56.w,
            height: 56.h,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: const Color(0x1FBDBDBD),
                  offset: const Offset(0, 4),
                  blurRadius: 10.r,
                ),
              ],
            ),
            child: Center(
              child: SvgPicture.asset(iconPath, width: 24.w, height: 24.h),
            ),
          ),
          SizedBox(height: 8.h),
          // Label
          Text(
            label,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontFamily: 'YuGothic',
              fontSize: 12.sp,
              fontWeight: FontWeight.normal,
              color: const Color(0xFF5B5B5F),
            ),
          ),
        ],
      ),
    );
  }
}
