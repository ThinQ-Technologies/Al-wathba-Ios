import 'package:alwathba_ios_app/core/utils/custom_text.dart';
import 'package:alwathba_ios_app/core/utils/spacing.dart';
import 'package:alwathba_ios_app/presentation/training_section/controller/trainning_provider.dart';
import 'package:alwathba_ios_app/data/model_classes/training_models/trainer_location_item_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class TrainingLocationFilterDialog extends StatefulWidget {
  final String headValue;
  final String recordId;

  const TrainingLocationFilterDialog({
    super.key,
    required this.headValue,
    this.recordId = 'TRAINERS',
  });

  @override
  State<TrainingLocationFilterDialog> createState() =>
      _TrainingLocationFilterDialogState();
}

class _TrainingLocationFilterDialogState
    extends State<TrainingLocationFilterDialog> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<TrainningProvider>().fetchTrainerLocations(
            widget.headValue,
            recordId: widget.recordId,
          );
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.r),
      ),
      insetPadding: EdgeInsets.symmetric(horizontal: 16.w),
      backgroundColor: Colors.white,
      child: Container(
        width: 375.w,
        height: 500.h,
        padding: EdgeInsets.only(top: 16.h, bottom: 8.h),
        child: Column(
          children: [
            buildsText(
              title: 'Select Location',
              size: 20.sp,
              color: const Color(0xFF7B4B36), // Brownish color for title
              fontWeight: FontWeight.w500,
            ),
            Spacing.heightB(12),

            // Search Bar
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Container(
                height: 48.h,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade600, width: 1.w),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Row(
                  children: [
                    Spacing.widthB(12),
                    Expanded(
                      child: TextField(
                        controller: _searchController,
                        onChanged: (value) {
                          setState(() {});
                        },
                        style: TextStyle(fontSize: 14.sp),
                        decoration: InputDecoration(
                          hintText: 'Enter Search Keyword. . .',
                          hintStyle: TextStyle(
                            color: Colors.grey.shade500,
                            fontSize: 14.sp,
                          ),
                          border: InputBorder.none,
                          isDense: true,
                          contentPadding: EdgeInsets.zero,
                        ),
                      ),
                    ),
                    Icon(Icons.search,
                        color: const Color(0xFFC29048), size: 24.sp),
                    Spacing.widthB(8),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          _searchController.clear();
                        });
                      },
                      child: Icon(Icons.close,
                          color: Colors.grey.shade400, size: 24.sp),
                    ),
                    Spacing.widthB(12),
                  ],
                ),
              ),
            ),
            Spacing.heightB(16),

            // List Content
            Expanded(
              child: Consumer<TrainningProvider>(
                builder: (context, provider, _) {
                  return _buildBody(provider);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBody(TrainningProvider provider) {
    if (provider.isFilterLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (provider.filterError != null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            buildsText(
              title: provider.filterError ?? 'Something went wrong',
              size: 14.sp,
              color: Colors.black,
              fontWeight: FontWeight.w500,
            ),
            Spacing.heightB(12),
            SizedBox(
              height: 36.h,
              child: ElevatedButton(
                onPressed: () {
                  provider.fetchTrainerLocations(
                    widget.headValue,
                    recordId: widget.recordId,
                  );
                },
                child: const Text('Retry'),
              ),
            ),
          ],
        ),
      );
    }

    List<TrainerLocationItem> items = provider.locations;
    if (_searchController.text.trim().isNotEmpty) {
      final query = _searchController.text.trim().toLowerCase();
      items = items
          .where((item) => item.lookName.toLowerCase().contains(query))
          .toList();
    }

    if (items.isEmpty) {
      return Center(
        child: buildsText(
          title: 'No locations found',
          size: 14.sp,
          color: Colors.grey,
          fontWeight: FontWeight.w400,
        ),
      );
    }

    return ListView.separated(
      itemCount: items.length,
      padding: EdgeInsets.only(top: 8.h, bottom: 16.h),
      separatorBuilder: (_, __) => Divider(
        height: 1.h,
        color: Colors.grey.shade300,
      ),
      itemBuilder: (context, index) {
        final item = items[index];

        return InkWell(
          onTap: () {
            // Return selected filter code to caller
            Navigator.of(context).pop<TrainerLocationItem>(item);
          },
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            child: Row(
              children: [
                _buildPrefixIcon(item.lookName),
                Spacing.widthB(16),
                Expanded(
                  child: Text(
                    item.lookName,
                    style: TextStyle(
                      fontSize: 16.sp,
                      color: Colors.black87,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildPrefixIcon(String lookname) {
    final name = lookname.trim().toLowerCase();
    if (name == 'all') {
      return Transform.rotate(
        angle: -0.785398, // -45 degrees
        child: Icon(Icons.arrow_forward,
            color: const Color(0xFF4A7D46), size: 24.sp),
      );
    } else if (name == 'uae') {
      return Text(
        '🇦🇪',
        style: TextStyle(fontSize: 22.sp),
      );
    } else if (name == 'france') {
      return Image.asset(
        "assets/images/france_flag.png",
        width: 24.w,
        height: 24.h,
        errorBuilder: (_, __, ___) =>
            Text("🇫🇷", style: TextStyle(fontSize: 22.sp)),
      );
    } else {
      return Icon(Icons.arrow_forward,
          color: const Color(0xFF8C98A4),
          size: 24.sp); // Greyish-blue right arrow
    }
  }
}
