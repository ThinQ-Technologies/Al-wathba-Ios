import 'package:alwathba_ios_app/core/constants/app_colors.dart';
import 'package:alwathba_ios_app/core/utils/spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HorseSearchBar extends StatelessWidget {
  const HorseSearchBar({
    super.key,
    required this.controller,
    this.hintText,
    this.onSearch,
    this.onRefresh,
    this.onFilterTap,
  });

  final TextEditingController controller;
  final String? hintText;
  final VoidCallback? onSearch;
  final VoidCallback? onRefresh;
  final VoidCallback? onFilterTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w),
        decoration: BoxDecoration(
          color: AppColors.white,
          border: Border.all(color: Colors.black),
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: controller,
                textInputAction: TextInputAction.search,
                onSubmitted: (_) => onSearch?.call(),
                decoration: InputDecoration(
                  hintText: hintText ?? "Search by horse name...",
                  border: InputBorder.none,
                  hintStyle: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w400,
                    color: AppColors.grey,
                  ),
                ),
              ),
            ),
            GestureDetector(
              onTap: onSearch,
              child: Icon(
                Icons.search,
                color: AppColors.buttonColor,
              ),
            ),
            Spacing.widthB(10.w),
            GestureDetector(
              onTap: onRefresh,
              child: Icon(
                Icons.refresh,
                color: AppColors.buttonColor,
              ),
            ),
            Spacing.widthB(10.w),
            GestureDetector(
              onTap: onFilterTap,
              child: Icon(
                Icons.filter_list,
                color: AppColors.filterColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
