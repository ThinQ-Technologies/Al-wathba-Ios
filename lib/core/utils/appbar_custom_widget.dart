import 'package:alwathba_ios_app/core/constants/app_colors.dart';
import 'package:alwathba_ios_app/core/utils/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool showBack;
  final List<Widget>? actions;
  final Color backgroundColor;

  const CustomAppBar({
    super.key,
    required this.title,
    this.showBack = true,
    this.actions,
    this.backgroundColor = const Color(0xff0B3D2E),
  });

  @override
  Size get preferredSize => Size.fromHeight(56.h);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: backgroundColor,
      elevation: 4,
      // centerTitle: true,
      title: buildsText(
        title: title,
        color: AppColors.white,
        size: 16.sp,
      ),
      leading: showBack
          ? InkWell(
              onTap: () => context.pop(),
              child: Icon(
                Icons.arrow_back_ios,
                color: AppColors.white,
                size: 18.w,
              ),
            )
          : null,
      actions: actions,
    );
  }
}