import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SemenLocationDialog extends StatelessWidget {
  const SemenLocationDialog({super.key, this.onFilterTap});
  final Function(String)? onFilterTap;
  @override
  Widget build(BuildContext context) {
    final locations = [
      {"name": "All", "type": "all"},
      {"name": "UAE", "type": "uae"},
      {"name": "France", "type": "france"},
    ];

    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        width: 360.w,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            /// HEADER
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: 16.h),
              decoration: BoxDecoration(
                color: const Color(0xFFE9EDF0),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20.r),
                  topRight: Radius.circular(20.r),
                ),
              ),
              child: Center(
                child: Text(
                  "Select Location",
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF7B4B36),
                  ),
                ),
              ),
            ),

            /// LIST
            ListView.separated(
              shrinkWrap: true,
              itemCount: locations.length,
              separatorBuilder: (_, __) => Divider(
                height: 1,
                color: Colors.grey.shade300,
              ),
              itemBuilder: (context, index) {
                final item = locations[index];

                return InkWell(
                  onTap: () {
                    if (onFilterTap != null) {
                      onFilterTap!(item["name"]!);
                    }
                    Navigator.pop(context, item["name"]);
                  },
                  child: Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
                    child: Row(
                      children: [
                        _icon(item["type"]!),
                        SizedBox(width: 14.w),
                        Text(
                          item["name"]!,
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),

            SizedBox(height: 10.h),
          ],
        ),
      ),
    );
  }

  Widget _icon(String type) {
    switch (type) {
      case "all":
        return Icon(Icons.arrow_outward,
            color: const Color(0xFF4A7D46), size: 24.sp);

      case "uae":
        return Image.asset(
          "assets/images/uae_flag.png",
          width: 24.w,
          height: 24.h,
          errorBuilder: (_, __, ___) =>
              Text("🇦🇪", style: TextStyle(fontSize: 20.sp)),
        );

      case "france":
        return Image.asset(
          "assets/images/france_flag.png",
          width: 24.w,
          height: 24.h,
          errorBuilder: (_, __, ___) =>
              Text("🇫🇷", style: TextStyle(fontSize: 20.sp)),
        );

      default:
        return Icon(Icons.arrow_forward, color: Colors.grey, size: 24.sp);
    }
  }
}
