import 'package:alwathba_ios_app/core/api_services/dio_api_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HorseListItem extends StatelessWidget {
  final String name;
  final String type;
  final String status;
  final String? images;
  final String? keyType;

  const HorseListItem(
      {super.key,
      required this.name,
      required this.type,
      required this.status,
      this.images,
      this.keyType});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 6.w, vertical: 5.h),
      padding: EdgeInsets.all(10.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 30.r,
            backgroundColor: Colors.grey.shade400,
            child: CircleAvatar(
              radius: 28.r,
              backgroundColor: Colors.grey.shade200,
              backgroundImage: images != null && images!.isNotEmpty
                  ? NetworkImage(
                      // Use Uri.parse to safely combine and encode spaces/special characters
                      Uri.parse(
                              'https://aws.radiusstables.com/Uploads/Horse/horsepic/$images'
                                  .replaceAll('//images',
                                      '/images')) // Fixes the double slash
                          .toString(),
                    )
                  : const AssetImage('assets/images/dummy_horse.png')
                      as ImageProvider,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name,
                    style: TextStyle(
                        fontSize: 15.sp, fontWeight: FontWeight.bold)),
                SizedBox(height: 4.h),
                Flex(
                  direction: Axis.horizontal,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      flex: 3,
                      child: Text(type,
                          style:
                              TextStyle(color: Colors.orange, fontSize: 12.sp)),
                    ),
                    Expanded(
                      flex: 1,
                      child: SizedBox(
                        height: 15.h,
                        width: 2.w,
                        child: VerticalDivider(
                          color: Colors.grey,
                          thickness: 1,
                          width: 20,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: keyType == 'SEMENSTALLIONS' ? 3 : 2,
                      child: Text(status,
                          textAlign: TextAlign.end,
                          style: TextStyle(
                            color: Colors.blue,
                            fontSize: 13.sp,
                            fontWeight: FontWeight.w600,
                          )),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
