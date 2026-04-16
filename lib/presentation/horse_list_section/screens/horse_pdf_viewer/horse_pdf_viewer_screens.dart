import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'package:shimmer/shimmer.dart';

import 'package:alwathba_ios_app/core/utils/appbar_custom_widget.dart';
import 'package:alwathba_ios_app/core/utils/spacing.dart';
import 'package:alwathba_ios_app/presentation/horse_list_section/provider/horse_pdf_provider.dart';

class HorsePdfViewerScreens extends StatelessWidget {
  final String horseName;
  final String itemId;

  const HorsePdfViewerScreens({
    super.key,
    required this.horseName,
    required this.itemId,
  });

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => HorsePdfProvider(itemId),
      child: Scaffold(
        backgroundColor: const Color(0xFF323232),
        appBar: CustomAppBar(
          title: horseName.isNotEmpty ? horseName : 'Horse Profile',
        ),
        body: SafeArea(
          child: Consumer<HorsePdfProvider>(
            builder: (context, provider, _) {
              return Column(
                children: [
                  Expanded(
                    child: Stack(
                      children: [
                        /// PDF VIEW
                        SfPdfViewer.network(
                          provider.pdfUrl,
                          key: provider.pdfViewerKey,
                          controller: provider.pdfViewerController,
                          canShowScrollHead: false,
                          canShowScrollStatus: false,
                          onDocumentLoaded: provider.onDocumentLoaded,
                          onDocumentLoadFailed: provider.onDocumentLoadFailed,
                          onPageChanged: provider.onPageChanged,
                        ),

                        /// CONTROLS
                        if (!provider.isLoading) _buildControls(provider),

                        /// SHIMMER
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 300),
                          child: provider.isLoading
                              ? Positioned.fill(
                                  child: Container(
                                    color: const Color(0xFF323232),
                                    child: _buildPdfShimmer(),
                                  ),
                                )
                              : const SizedBox.shrink(),
                        ),
                      ],
                    ),
                  ),

                  /// BOTTOM BAR
                  if (!provider.isLoading) _buildBottomBar(context, provider),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  /// 🔥 CONTROLS
  Widget _buildControls(HorsePdfProvider provider) {
    return Positioned(
      bottom: 20.h,
      left: 16.w,
      right: 16.w,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        decoration: BoxDecoration(
          color: const Color(0xFF151515).withOpacity(0.9),
          borderRadius: BorderRadius.circular(30.r),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            /// PAGE
            Row(
              children: [
                Text('Page',
                    style: TextStyle(color: Colors.white, fontSize: 16.sp)),
                Spacing.widthB(8),
                Container(
                  width: 30.w,
                  height: 30.h,
                  color: Colors.black,
                  alignment: Alignment.center,
                  child: Text(
                    '${provider.currentPage}',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                Spacing.widthB(8),
                Text('/ ${provider.totalPages}',
                    style: TextStyle(color: Colors.white, fontSize: 16.sp)),
              ],
            ),

            /// ZOOM
            Row(
              children: [
                InkWell(
                  onTap: provider.zoomOut,
                  child: Icon(Icons.remove, color: Colors.white, size: 28.sp),
                ),
                Spacing.widthB(16),
                InkWell(
                  onTap: provider.zoomIn,
                  child: Icon(Icons.add, color: Colors.white, size: 28.sp),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  /// 🔥 BOTTOM BAR
  Widget _buildBottomBar(BuildContext context, HorsePdfProvider provider) {
    return Container(
      height: 60.h,
      color: Colors.white,
      child: Row(
        children: [
          Expanded(
            child: InkActionContainer(
              label: 'Reload',
              icon: Icons.refresh,
              color: const Color(0xFF1E75C4),
              onTap: provider.reloadPdf,
            ),
          ),
          Expanded(
            child: InkActionContainer(
              label: 'Download',
              icon: Icons.assignment,
              color: const Color(0xFF5AB034),
              onTap: () => provider.downloadPdf(context),
            ),
          ),
        ],
      ),
    );
  }

  /// 🔥 IMPROVED SHIMMER
  Widget _buildPdfShimmer() {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 16.w, horizontal: 8.w),
        child: Column(
          children: [
            Spacing.heightB(40),
            Container(
              height: 550.h,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8.r),
              ),
            ),
            SizedBox(height: 16.h),
          ],
        ),
      ),
    );
  }
}

/// 🔥 BUTTON
class InkActionContainer extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const InkActionContainer({
    super.key,
    required this.label,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        color: color,
        alignment: Alignment.center,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(label,
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w500)),
            Spacing.widthB(8),
            Icon(icon, color: Colors.white, size: 22.sp),
          ],
        ),
      ),
    );
  }
}
