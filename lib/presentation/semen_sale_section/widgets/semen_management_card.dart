import 'package:alwathba_ios_app/data/model_classes/sales_models/horse_semen_collection_item_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SemenManagementCard extends StatelessWidget {
  final HorseSemenCollectionItemModel item;
  final bool isTransfer;
  const SemenManagementCard(
      {super.key, required this.item, this.isTransfer = false});

  @override
  Widget build(BuildContext context) {
    String leftText = item.season.trim();
    bool isLeftTextEmpty = leftText.isEmpty;
    if (isLeftTextEmpty) leftText = "Stallion Name";

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 6.w, vertical: 5.h),
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 30.r,
            backgroundColor: Colors.grey.shade400,
            child: CircleAvatar(
              radius: 28.r,
              backgroundColor: Colors.grey.shade200,
              backgroundImage: item.horsePic.trim().isNotEmpty
                  ? NetworkImage(
                      'https://aws.radiusstables.com/Uploads/Horse/horsepic/${item.horsePic.trim()}'
                          .replaceAll('//images', '/images'))
                  : const AssetImage('assets/images/dummy_horse.png')
                      as ImageProvider,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        item.horseName.isNotEmpty ? item.horseName : 'Unknown',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                            fontSize: 15.sp,
                            fontWeight: FontWeight.w600,
                            color: Colors.black),
                      ),
                    ),
                    Text(
                      item.docDate,
                      style: TextStyle(
                          fontSize: 12.sp,
                          color: const Color(0xFF007A5E),
                          fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
                SizedBox(height: 8.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      flex: 4,
                      child: Text(
                        leftText,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: isLeftTextEmpty
                              ? Colors.grey.shade400
                              : Colors.orange,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    if (isTransfer)
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 4.w),
                        child: Text("->",
                            style: TextStyle(
                                color: Colors.grey.shade400, fontSize: 13.sp)),
                      )
                    else
                      Container(
                        width: 1,
                        height: 14.h,
                        color: Colors.grey.shade300,
                      ),
                    Expanded(
                      flex: 5,
                      child: Text(
                        item.status,
                        textAlign: TextAlign.right,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: Colors.blue.shade500,
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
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
