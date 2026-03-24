import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Spacing {
  static SizedBox heightB(double height) {
    return SizedBox(
      height: height.h,
    );
  }

  static SizedBox widthB(double width) {
    return SizedBox(
      width: width.w,
    );
  }

  static EdgeInsets screenPadding = EdgeInsets.symmetric(horizontal: 16.w);
  static EdgeInsets screenPadding2 = EdgeInsets.symmetric(horizontal: 8.w);
    static EdgeInsets screenPadding3 = EdgeInsets.symmetric(horizontal: 32.w);

}
