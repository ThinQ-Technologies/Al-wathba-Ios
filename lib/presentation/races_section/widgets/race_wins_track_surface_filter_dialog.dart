import 'package:alwathba_ios_app/core/utils/custom_text.dart';
import 'package:alwathba_ios_app/core/utils/spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RaceWinsTrackSurfaceFilterDialog extends StatefulWidget {
  const RaceWinsTrackSurfaceFilterDialog({super.key});

  @override
  State<RaceWinsTrackSurfaceFilterDialog> createState() =>
      _RaceWinsTrackSurfaceFilterDialogState();
}

class _RaceWinsTrackSurfaceFilterDialogState
    extends State<RaceWinsTrackSurfaceFilterDialog> {
  final TextEditingController _searchController = TextEditingController();

  // Value is aligned with API expectations (note the "Sysnthetic" typo).
  final List<_SurfaceItem> _surfaces = const [
    _SurfaceItem(label: 'All', value: ''),
    _SurfaceItem(label: 'Turf', value: 'Turf'),
    _SurfaceItem(label: 'Dirt', value: 'Dirt'),
    _SurfaceItem(label: 'Synthetic', value: 'Sysnthetic'),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final query = _searchController.text.trim().toLowerCase();
    final items = query.isEmpty
        ? _surfaces
        : _surfaces
            .where((e) => e.label.toLowerCase().contains(query))
            .toList();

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
              title: 'Select Track Surface',
              size: 20.sp,
              color: const Color(0xFF7B4B36),
              fontWeight: FontWeight.w500,
            ),
            Spacing.heightB(12),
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
                        onChanged: (value) => setState(() {}),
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
                      child: Icon(
                        Icons.close,
                        color: Colors.grey.shade400,
                        size: 24.sp,
                      ),
                    ),
                    Spacing.widthB(12),
                  ],
                ),
              ),
            ),
            Spacing.heightB(16),
            Expanded(
              child: items.isEmpty
                  ? Center(
                      child: buildsText(
                        title: 'No surfaces found',
                        size: 14.sp,
                        color: Colors.grey,
                        fontWeight: FontWeight.w400,
                      ),
                    )
                  : ListView.separated(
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
                            Navigator.of(context).pop<String>(item.value);
                          },
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: 16.w, vertical: 12.h),
                            child: Row(
                              children: [
                                _buildPrefixIcon(item.label),
                                Spacing.widthB(16),
                                Expanded(
                                  child: Text(
                                    item.label,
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
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPrefixIcon(String label) {
    final name = label.trim().toLowerCase();
    if (name == 'all') {
      return Transform.rotate(
        angle: -0.785398, // -45 degrees
        child: Icon(
          Icons.arrow_forward,
          color: const Color(0xFF4A7D46),
          size: 24.sp,
        ),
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
    }

    return Icon(
      Icons.arrow_forward,
      color: const Color(0xFF8C98A4),
      size: 24.sp,
    );
  }
}

class _SurfaceItem {
  final String label;
  final String value;
  const _SurfaceItem({
    required this.label,
    required this.value,
  });
}
