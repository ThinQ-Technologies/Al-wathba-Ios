import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

class RaceListShimmer extends StatelessWidget {
  final int itemCount;

  const RaceListShimmer({super.key, this.itemCount = 6});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.all(12.w),
      itemCount: itemCount,
      itemBuilder: (_, __) {
        return Shimmer.fromColors(
          baseColor: Colors.grey.shade300,
          highlightColor: Colors.grey.shade100,
          child: Container(
            margin: EdgeInsets.only(bottom: 12.h),
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14.r),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(height: 14.h, width: 180.w, color: Colors.white),
                SizedBox(height: 8.h),
                Container(height: 12.h, width: 100.w, color: Colors.white),
                SizedBox(height: 10.h),
                Container(height: 12.h, width: double.infinity, color: Colors.white),
                SizedBox(height: 8.h),
                Row(
                  children: [
                    Expanded(
                      child: Container(height: 12.h, color: Colors.white),
                    ),
                    SizedBox(width: 8.w),
                    Expanded(
                      child: Container(height: 12.h, color: Colors.white),
                    ),
                    SizedBox(width: 8.w),
                    Expanded(
                      child: Container(height: 12.h, color: Colors.white),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

