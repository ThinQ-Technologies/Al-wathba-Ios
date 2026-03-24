import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TrackSurfaceDialog extends StatelessWidget {
  const TrackSurfaceDialog({super.key});

  final List<String> surfaces = const [
    "All",
    "Turf",
    "Dirt",
    "Synthetic",
  ];

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20.r),
      ),
      // insetPadding: EdgeInsets.symmetric(horizontal: 16.w),
      backgroundColor: Colors.white,
      child: Container(
        width: 360.w,
        // padding: EdgeInsets.only(top: 16.h, bottom: 10.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [

            /// HEADER
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: 14.h),
              decoration: BoxDecoration(
                color: const Color(0xFFE9EDF0),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20.r),
                  topRight: Radius.circular(20.r),
                ),
              ),
              child: Center(
                child: Text(
                  "Select Track Surface",
                  style: TextStyle(
                    fontSize: 20.sp,
                    color: const Color(0xFF7B4B36),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),

            /// LIST
            ListView.separated(
              shrinkWrap: true,
              itemCount: surfaces.length,
              separatorBuilder: (_, __) => Divider(
                height: 1,
                color: Colors.grey.shade300,
              ),
              itemBuilder: (context, index) {
                final item = surfaces[index];

                return InkWell(
                  onTap: () {
                    Navigator.pop(context, item);
                  },
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: 16.w, vertical: 14.h),
                    child: Row(
                      children: [

                        /// ICON
                        _icon(item),

                        SizedBox(width: 16.w),

                        /// TEXT
                        Text(
                          item,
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
          ],
        ),
      ),
    );
  }

  Widget _icon(String item) {
    if (item.toLowerCase() == "all") {
      return Transform.rotate(
        angle: -0.785398,
        child: Icon(
          Icons.arrow_forward,
          color: const Color(0xFF4A7D46),
          size: 24.sp,
        ),
      );
    } else {
      return Icon(
        Icons.arrow_forward,
        color: const Color(0xFF8C98A4),
        size: 24.sp,
      );
    }
  }
}