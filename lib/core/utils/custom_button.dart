import 'package:alwathba_ios_app/core/constants/app_colors.dart';
import 'package:alwathba_ios_app/core/utils/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomButton extends StatelessWidget {
  const CustomButton(
      {super.key,
      required this.onpress,
      this.width,
      this.height,
      this.textColor,
      this.title,
      this.color,
      this.borderColor,
      this.textSize,
      this.radious,
      this.isLoading = false});

  final String? title;
  final double? width;
  final double? height;
  final double? textSize;
  final double? radious;

  final Function() onpress;
  final Color? color;
  final Color? textColor;
  final Color? borderColor;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? double.infinity,
      height: height ?? 50.h,
      child: ElevatedButton(
        onPressed: isLoading ? null : onpress,
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.all(0),
          backgroundColor: AppColors.buttonColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radious ?? 8.0),
            // side: BorderSide(color: color ?? black),
          ),
          minimumSize: const Size(double.infinity, 50),
        ),
        child: isLoading
            ? CircularProgressIndicator(
                color: AppColors.white,
              )
            : buildsText(
                title: title ?? 'Submit',
                color: textColor ?? Colors.white,
                size: textSize ?? 16.sp,
                fontWeight: FontWeight.w400,
              ),
      ),
    );
  }
}
