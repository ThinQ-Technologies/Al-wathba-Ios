import 'package:alwathba_ios_app/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HorseSalesTabs extends StatelessWidget {
  final TabController tabController;
  final ValueChanged<int>? onTabChanged;

  const HorseSalesTabs({
    super.key,
    required this.tabController,
    this.onTabChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 2.w, horizontal: 2.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(30.r),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          /// Vertical Dividers
          Positioned.fill(
            child: Row(
              children: [
                Expanded(child: Container()),
                Container(height: 26.h, width: 1, color: Colors.grey.shade300),
                Expanded(child: Container()),
                Container(height: 26.h, width: 1, color: Colors.grey.shade300),
                Expanded(child: Container()),
              ],
            ),
          ),

          /// TAB BAR
          TabBar(
            controller: tabController,
            // isScrollable: true, // 🔥 IMPORTANT
            dividerColor: Colors.transparent,
            indicatorSize: TabBarIndicatorSize.label,
            indicatorPadding: EdgeInsets.symmetric(vertical: 4.h),
            padding: EdgeInsets.all(0),
            labelPadding: EdgeInsets.zero,
            indicator: BoxDecoration(
              color: const Color(0xff0B3D2E),
              borderRadius: BorderRadius.circular(30.r),
            ),
            labelColor: Colors.white,
            unselectedLabelColor: Colors.black,
            onTap: onTabChanged,
            tabs: [
              _tabItem('FRESH'),
              _tabItem('FROZEN'),
              _tabItem('NATURAL COVERING'),
            ],
          ),
        ],
      ),
    );
  }
}

/// FIXED TAB ITEM
Tab _tabItem(String text) {
  return Tab(
    child: Padding(
      padding: EdgeInsets.symmetric(
        horizontal: text == 'NATURAL COVERING' ? 6.w : 16.w,
        vertical: 8.h,
      ),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(
          text,
          maxLines: 1,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: text == 'NATURAL COVERING' ? 11.sp : 13.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    ),
  );
}
