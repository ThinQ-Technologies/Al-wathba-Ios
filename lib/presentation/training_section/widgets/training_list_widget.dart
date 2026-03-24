import 'package:alwathba_ios_app/core/api_services/dio_api_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TrainingListWidget extends StatelessWidget {
  final String name;
  final String type;
  final String status;
  final String? images;

  const TrainingListWidget(
      {super.key,
      required this.name,
      required this.type,
      required this.status,
      this.images});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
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
            child: images != null && images!.isNotEmpty
                ? CircleAvatar(
                    radius: 28.r,
                    backgroundColor: Colors.grey.shade200,
                    backgroundImage: NetworkImage(
                      // Use Uri.parse to safely combine and encode spaces/special characters
                      Uri.parse(
                              'https://aws.radiusstables.com/Uploads/HR/staffphoto/$images'
                                  .replaceAll('//images',
                                      '/images')) // Fixes the double slash
                          .toString(),
                    ))
                : CircleAvatar(
                    radius: 28.r,
                    backgroundColor: Colors.grey.shade200,
                    child: Icon(Icons.person,
                        size: 28.r, color: Colors.grey.shade400),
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
                              TextStyle(color: Colors.orange, fontSize: 11.sp)),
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
                      flex: 2,
                      child: Text(status,
                          textAlign: TextAlign.end,
                          style: TextStyle(
                            color: Colors.blue,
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
