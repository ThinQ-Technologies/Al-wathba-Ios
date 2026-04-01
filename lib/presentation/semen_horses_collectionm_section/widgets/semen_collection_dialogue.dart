import 'package:alwathba_ios_app/data/model_classes/sales_models/horse_semen_collection_item_model.dart';
import 'package:alwathba_ios_app/presentation/semen_horses_collectionm_section/controller/horse_semen_collection_provider.dart';
import 'package:alwathba_ios_app/presentation/breeding_program_section/controller/breeding_program_provider.dart';
import 'package:alwathba_ios_app/presentation/semen_sale_section/controller/semen_management_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class SemenCollectionDialogue extends StatefulWidget {
  final HorseSemenCollectionItemModel item;
  final String passType;

  const SemenCollectionDialogue(
      {super.key, required this.item, required this.passType});
  @override
  State<SemenCollectionDialogue> createState() =>
      _SemenCollectionDialogueState();
}

String? passingType = '';

class _SemenCollectionDialogueState extends State<SemenCollectionDialogue> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final isBreeding = widget.passType == "EMBRYO_TRANSFER" ||
          widget.passType == "NATURAL_COVERING" ||
          widget.passType == "ARTIFICIAL_INSEMINATION";

      if (isBreeding) {
        context
            .read<BreedingProgramProvider>()
            .fetchPopupDetails(widget.item.itemId, widget.passType);
      } else {
        context
            .read<HorseSemenCollectionProvider>()
            .fetchPopupDetails(widget.item.itemId, widget.passType);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // final semenProvider = context.watch<SemenManagementProvider>();
    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        width: 370.w,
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
              padding: EdgeInsets.symmetric(vertical: 18.h, horizontal: 10.w),
              decoration: BoxDecoration(
                color: const Color(0xFFE9EDF0),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20.r),
                  topRight: Radius.circular(20.r),
                ),
              ),
              child: Center(
                child: Text(
                  widget.item.horseName.isNotEmpty
                      ? widget.item.horseName
                      : "Collection Details",
                  style: TextStyle(
                    fontSize: 22.sp,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF7B4B36),
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),

            Builder(builder: (context) {
              final isBreeding = widget.passType == "EMBRYO_TRANSFER" ||
                  widget.passType == "NATURAL_COVERING" ||
                  widget.passType == "ARTIFICIAL_INSEMINATION";

              final bool isPopupLoading = isBreeding
                  ? context.watch<BreedingProgramProvider>().isPopupLoading
                  : context
                      .watch<HorseSemenCollectionProvider>()
                      .isPopupLoading;

              final String? popupError = isBreeding
                  ? context.watch<BreedingProgramProvider>().popupError
                  : context.watch<HorseSemenCollectionProvider>().popupError;

              final List<Map<String, dynamic>> popupDetails = isBreeding
                  ? context.watch<BreedingProgramProvider>().popupDetails
                  : context.watch<HorseSemenCollectionProvider>().popupDetails;

              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (isPopupLoading)
                    Padding(
                      padding: EdgeInsets.all(20.h),
                      child: const CircularProgressIndicator(
                        color: Color(0xFF7B4B36),
                      ),
                    )
                  else if (popupError != null)
                    Padding(
                      padding: EdgeInsets.all(20.h),
                      child: Text(
                        popupError,
                        style: TextStyle(color: Colors.red, fontSize: 14.sp),
                      ),
                    )
                  else
                    ...popupDetails.map((detail) {
                      String title = detail['lookname']?.toString() ?? '';
                      String value = detail['lookcode']?.toString() ?? '';

                      if (title.isEmpty && value.isEmpty) {
                        return const SizedBox.shrink();
                      }

                      return Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _divider(),
                          _row(title, value),
                        ],
                      );
                    }),
                  SizedBox(height: 12.h)
                ],
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _row(String title, String value) {
    String displayValue = value.isNotEmpty ? value : '-';
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 5,
            child: Text(
              title,
              style: TextStyle(
                fontSize: 15.sp,
                color: Colors.black54,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          /*   Text(
            " : ",
            style: TextStyle(
              fontSize: 14.sp,
              color: Colors.black87,
              fontWeight: FontWeight.w500,
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              displayValue,
              style: TextStyle(
                fontSize: 13.sp,
                color: Colors.black87,
                fontWeight: FontWeight.w600,
              ),
            ),
          ), */
        ],
      ),
    );
  }

  Widget _divider() {
    return Divider(
      height: 1,
      thickness: 1,
      color: Colors.grey.shade300,
    );
  }
}
