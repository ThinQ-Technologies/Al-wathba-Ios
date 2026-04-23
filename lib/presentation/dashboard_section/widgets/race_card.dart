import 'package:alwathba_ios_app/core/utils/spacing.dart';
import 'package:alwathba_ios_app/core/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RaceCard extends StatelessWidget {
  RaceCard(
      {super.key,
      required this.title,
      required this.totalRace,
      required this.winners,
      required this.france,
      required this.uae});
  final String title;
  final int totalRace;
  final int winners;
  final int uae;
  final int france;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: 10.h),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(color: Colors.amber.shade200),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6.r)],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/images/crossed_flag.png',
                width: 25.w,
              ),
              Spacing.widthB(10.w),
              Text(title,
                  style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.red)),
            ],
          ),
          SizedBox(height: 12.h),
          Padding(
            padding: EdgeInsets.only(right: 10.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Total Race',
                  style: TextStyle(
                      fontFamily: 'open sans', fontWeight: FontWeight.w500),
                ),
                Text(
                  totalRace.withCommas,
                  style: TextStyle(
                      fontFamily: 'open sans', fontWeight: FontWeight.w500),
                ),
                // Spacing.widthB(10)
              ],
            ),
          ),
          Spacing.heightB(10),
          Padding(
            padding: EdgeInsets.only(right: 10.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Winners',
                  style: TextStyle(
                      fontFamily: 'open sans', fontWeight: FontWeight.w500),
                ),
                Text(
                  winners.withCommas,
                  style: TextStyle(
                      fontFamily: 'open sans', fontWeight: FontWeight.w500),
                ),
                // Spacing.widthB(10)
              ],
            ),
          ),
          SizedBox(height: 12.h),
          Row(
            children: [
              Expanded(
                flex: 1,
                child: Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 12.w, vertical: 7.h),
                  decoration: BoxDecoration(
                    color: Colors.green.shade100,
                    borderRadius: BorderRadius.circular(15.r),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        spacing: 5.w,
                        children: [
                          Image.asset(
                            'assets/images/uae_flag.png',
                            width: 20.w,
                          ),
                          Text('UAE'),
                        ],
                      ),
                      Text(uae.withCommas),
                    ],
                  ),
                ),
              ),
              SizedBox(width: 10.w),
              Expanded(
                flex: 1,
                child: Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 12.w, vertical: 7.h),
                  decoration: BoxDecoration(
                    color: Colors.red.shade100,
                    borderRadius: BorderRadius.circular(15.r),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        spacing: 5.w,
                        children: [
                          Image.asset(
                            'assets/images/france_flag.png',
                            width: 20.w,
                          ),
                          Text('FRANCE'),
                        ],
                      ),
                      Text(france.withCommas),
                    ],
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
