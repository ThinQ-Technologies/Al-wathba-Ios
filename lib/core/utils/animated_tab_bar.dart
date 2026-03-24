import 'package:alwathba_ios_app/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HorseTabs extends StatelessWidget {
  final TabController tabController;
  final ValueChanged<int>? onTabChanged;

  const HorseTabs({
    super.key,
    required this.tabController,
    this.onTabChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 6.w, horizontal: 10.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(30.r),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          /// Vertical Dividers
          Positioned.fill(
            right: 0.w,
            child: Row(
              children: [
                Expanded(child: Container()),
                Container(
                  height: 22.h,
                  width: 1,
                  color: Colors.grey.shade300,
                ),
                Expanded(child: Container()),
                Container(
                  height: 22.h,
                  width: 1,
                  color: Colors.grey.shade300,
                ),
                Expanded(child: Container()),
              ],
            ),
          ),

          /// TAB BAR
          TabBar(
            controller: tabController,
            dividerColor: Colors.transparent,
            dividerHeight: 0,
            indicatorSize: TabBarIndicatorSize.label,
            indicatorPadding: EdgeInsets.symmetric(vertical: 4.h),
            indicator: BoxDecoration(
              color: const Color(0xff0B3D2E),
              borderRadius: BorderRadius.circular(30.r),
            ),
            labelColor: Colors.white,
            unselectedLabelColor: Colors.black,
            labelPadding: EdgeInsets.zero,
            onTap: onTabChanged,
            physics: AlwaysScrollableScrollPhysics(),
            tabs: [
              _tabItem('ALL'),
              _tabItem('UAE'),
              _tabItem('FRANCE'),
            ],
          ),
        ],
      ),
    );
  }
}

/// TAB ITEM WITH PADDING
Tab _tabItem(String text) {
  return Tab(
    child: Padding(
      padding: EdgeInsets.symmetric(
          horizontal: text == 'FRANCE' ? 27.w : 42.w, vertical: 8.h),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 14.sp,
          fontWeight: FontWeight.w500,
        ),
      ),
    ),
  );
}
