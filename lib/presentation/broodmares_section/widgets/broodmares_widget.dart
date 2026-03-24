import 'package:alwathba_ios_app/core/constants/app_colors.dart';
import 'package:alwathba_ios_app/core/utils/spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BroodmaresWidget extends StatelessWidget {
  const BroodmaresWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.black),
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                decoration: InputDecoration(
                    hintText: 'Search by horse name...',
                    border: InputBorder.none,
                    hintStyle: TextStyle(
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w400,
                        color: AppColors.grey)),
              ),
            ),
            Icon(
              Icons.search,
              color: AppColors.green,
            ),
            Spacing.widthB(10.w),
            Icon(
              Icons.refresh,
              color: AppColors.green,
            ),
            Spacing.widthB(10.w),
            Icon(
              Icons.filter_list,
              color: AppColors.green,
            )
          ],
        ),
      ),
    );
  }
}
