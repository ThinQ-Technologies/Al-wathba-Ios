import 'package:alwathba_ios_app/core/constants/app_colors.dart';
import 'package:alwathba_ios_app/core/utils/custom_text.dart';
import 'package:alwathba_ios_app/core/utils/spacing.dart';
import 'package:alwathba_ios_app/presentation/horse_list_section/provider/horse_list_provider.dart';
import 'package:alwathba_ios_app/data/model_classes/horse_list_model/horse_list_filter_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class LocationFilterDialog extends StatefulWidget {
  final String keyType;
  final String tabKey;
  const LocationFilterDialog(
      {super.key, this.keyType = "HORSE", this.tabKey = "ALL"});

  @override
  State<LocationFilterDialog> createState() => _LocationFilterDialogState();
}

class _LocationFilterDialogState extends State<LocationFilterDialog> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Load locations when dialog opens
    Future.microtask(
      () => context
          .read<HorseListProvider>()
          .fetchLocationFilters(keyType: widget.keyType, tabKey: widget.tabKey),
    );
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
              title: 'Select Locations',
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
              child: Consumer<HorseListProvider>(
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

  Widget _buildBody(HorseListProvider provider) {
    if (provider.isLocationLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (provider.locationError != null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            buildsText(
              title: provider.locationError ?? 'Something went wrong',
              size: 14.sp,
              color: Colors.black,
              fontWeight: FontWeight.w500,
            ),
            Spacing.heightB(12),
            SizedBox(
              height: 36.h,
              child: ElevatedButton(
                onPressed: () {
                  provider.fetchLocationFilters(
                      keyType: widget.keyType, tabKey: widget.tabKey);
                },
                child: const Text('Retry'),
              ),
            ),
          ],
        ),
      );
    }

    // Local search logic
    List<LocationItem> items = provider.locationItems;
    if (_searchController.text.trim().isNotEmpty) {
      final query = _searchController.text.trim().toLowerCase();
      items = items
          .where((item) => item.lookname!.toLowerCase().contains(query))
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
            // Return selected item
            Navigator.of(context).pop(item);
            provider.horsesForTab(item.lookname ?? "");
          },
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            child: Row(
              children: [
                _buildPrefixIcon(item.lookname ?? ""),
                Spacing.widthB(16),
                Expanded(
                  child: Text(
                    item.lookname ?? "",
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
      // Using a rotated standard arrow avoids "missing icon" crashes on older Flutter SDKs
      // which completely hides the item from the list view.
      return Transform.rotate(
        angle: -0.785398, // -45 degrees
        child: Icon(Icons.arrow_forward,
            color: const Color(0xFF4A7D46), size: 24.sp),
      );
    } else if (name == 'uae') {
      return Image.asset(
        "assets/images/uae_flag.png",
        width: 24.w,
        height: 24.h,
        errorBuilder: (_, __, ___) =>
            Text("🇦🇪", style: TextStyle(fontSize: 22.sp)),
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

/* 
  Widget _buildPrefixIcon(String lookname) {
    final name = lookname.trim().toLowerCase();
    if (name == 'all') {
      // Using a rotated standard arrow avoids "missing icon" crashes on older Flutter SDKs
      // which completely hides the item from the list view.
      return Transform.rotate(
        angle: -0.785398, // -45 degrees
        child: Icon(Icons.arrow_forward,
            color: const Color(0xFF4A7D46), size: 24.sp),
      );
    } else if (name == 'uae') {
      return Image.asset(
        "assets/images/uae_flag.png",
        width: 24.w,
        height: 24.h,
        errorBuilder: (_, __, ___) => Text("🇦🇪", style: TextStyle(fontSize: 22.sp)),
      );
    } else if (name == 'france') {
      return Image.asset(
        "assets/images/france_flag.png",
        width: 24.w,
        height: 24.h,
        errorBuilder: (_, __, ___) => Text("🇫🇷", style: TextStyle(fontSize: 22.sp)),
      );
    } else {
      return Icon(Icons.arrow_forward,
          color: const Color(0xFF8C98A4),
          size: 24.sp); // Greyish-blue right arrow
    }
  } */
}
