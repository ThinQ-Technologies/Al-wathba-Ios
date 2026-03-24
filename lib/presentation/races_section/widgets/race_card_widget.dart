import 'package:alwathba_ios_app/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:alwathba_ios_app/data/model_classes/races_model/race_model.dart';

class RaceCard extends StatelessWidget {
  final RaceModel item;

  const RaceCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.symmetric( vertical: 8.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14.r),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 5.r),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// TITLE + DATE
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    item.raceName,
                    style: TextStyle(
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Text(
                  item.date,
                  style: TextStyle(
                    fontSize: 11.sp,
                    color: Colors.green,
                  ),
                )
              ],
            ),
          ),

          SizedBox(height: 6.h),

          /// TYPE + LOCATION
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  item.trackType,
                  style: TextStyle(
                    color: Colors.orange,
                    fontSize: 13.sp,
                  ),
                ),
                SizedBox(width: 10.w),
                Container(width: 1, height: 16.h, color: Colors.grey),
                SizedBox(width: 10.w),
                Text(
                  item.location,
                  style: TextStyle(
                    color: Colors.blue,
                    fontSize: 13.sp,
                  ),
                ),
              ],
            ),
          ),

          Divider(
            height: 16.h,
            color: AppColors.grey.withOpacity(0.5),
          ),

          /// BOTTOM INFO
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            child: Row(
              children: [
                /// DISTANCE
                Row(
                  children: [
                    Image.asset('assets/images/race_flag.png',
                        width: 18.w, height: 18.h),
                    SizedBox(width: 5.w),
                    Text(item.distance,
                        style: TextStyle(
                            fontSize: 12.sp, fontWeight: FontWeight.w500)),
                  ],
                ),
            
                SizedBox(width: 12.w),
            
                /// HORSE COUNT
                Row(
                  children: [
                    Image.asset('assets/images/horses.png',
                        width: 18.w, height: 18.h),
                    SizedBox(width: 5.w),
                    Text(item.horseCount,
                        style: TextStyle(
                            fontSize: 12.sp, fontWeight: FontWeight.w500)),
                  ],
                ),
            
                const Spacer(),
            
                /// MEDALS
                _medal("gold", item.gold),
                _medal("silver", item.silver),
                _medal("bronze", item.bronze),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _medal(String icon, String value) {
    return Padding(
      padding: EdgeInsets.only(left: 10.w),
      child: Row(
        children: [
          Image.asset(
            'assets/images/$icon.png',
            width: 25.w,
            height: 22.h,
            fit: BoxFit.contain,
          ),
          SizedBox(width: 3.w),
          Text(value),
        ],
      ),
    );
  }
}
