import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

class DashboardShimmer extends StatelessWidget {
  const DashboardShimmer({super.key});

  Widget _box({double? h, double? w, double radius = 12}) {
    return Container(
      height: h,
      width: w,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Shimmer.fromColors(
          baseColor: Colors.grey.shade300,
          highlightColor: Colors.grey.shade100,
          child: Column(
            children: [
              /// Top Stats (big + 2x2 + big)
              _box(h: 120.h, w: double.infinity),
              SizedBox(height: 12.h),
              Row(
                children: [
                  Expanded(child: _box(h: 120.h)),
                  SizedBox(width: 12.w),
                  Expanded(child: _box(h: 120.h)),
                ],
              ),
              SizedBox(height: 12.h),
              Row(
                children: [
                  Expanded(child: _box(h: 120.h)),
                  SizedBox(width: 12.w),
                  Expanded(child: _box(h: 120.h)),
                ],
              ),
              SizedBox(height: 12.h),
              _box(h: 120.h, w: double.infinity),
      
              SizedBox(height: 24.h),
      
              /// Races
              _box(h: 80.h, w: double.infinity),
              SizedBox(height: 10.h),
              _box(h: 80.h, w: double.infinity),
      
              SizedBox(height: 24.h),
      
              /// Semen stats (4 small boxes)
              Row(
                children: List.generate(
                  4,
                  (i) => Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(right: i == 3 ? 0 : 8.w),
                      child: _box(h: 70.h),
                    ),
                  ),
                ),
              ),
      
              SizedBox(height: 24.h),
      
              /// Donut chart placeholder
              _box(h: 200.h, w: double.infinity, radius: 16),
            ],
          ),
        ),
      ),
    );
  }
}