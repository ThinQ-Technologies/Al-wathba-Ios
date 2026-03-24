import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DividerWidget extends StatelessWidget {
  const DividerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 1.5,
      margin: EdgeInsets.symmetric(horizontal: 18.w),
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xFFC6B283).withOpacity(0.2),
            Color(0xFFC6B283).withOpacity(0.8),
            Color(0xFFC6B283).withOpacity(0.2)
          ],
        ),
      ),
    );
  }
}
