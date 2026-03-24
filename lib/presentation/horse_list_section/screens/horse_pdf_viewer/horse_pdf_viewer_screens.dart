import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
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
    // Scaffold and provider combined effectively removing Stateful overheads
    return ChangeNotifierProvider<HorsePdfProvider>(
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
                        SfPdfViewer.network(
                          provider.pdfUrl,
                          key: provider.pdfViewerKey,
                          controller: provider.pdfViewerController,
                          canShowScrollHead: false,
                          canShowScrollStatus: false,
                          onDocumentLoaded: provider.onDocumentLoaded,
                          onPageChanged: provider.onPageChanged,
                        ),
                        _buildFloatingControls(provider),
                      ],
                    ),
                  ),
                  _buildBottomBar(context, provider),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildFloatingControls(HorsePdfProvider provider) {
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
            // PAGE section
            Row(
              children: [
                Text('Page',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w400)),
                Spacing.widthB(8),
                Container(
                  width: 30.w,
                  height: 30.h,
                  color: Colors.black,
                  alignment: Alignment.center,
                  child: Text(
                    '${provider.currentPage}',
                    style: TextStyle(color: Colors.white, fontSize: 16.sp),
                  ),
                ),
                Spacing.widthB(8),
                Text('/ ${provider.totalPages}',
                    style: TextStyle(color: Colors.white, fontSize: 16.sp)),
              ],
            ),
            // ZOOM section
            Row(
              children: [
                InkWell(
                  onTap: provider.zoomOut,
                  child: Icon(Icons.remove, color: Colors.white, size: 28.sp),
                ),
                Spacing.widthB(16),
                Icon(Icons.zoom_in, color: Colors.white, size: 28.sp),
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
}

// Reusable bottom action completely Stateless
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
            Text(
              label,
              style: TextStyle(
                color: Colors.white,
                fontSize: 18.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
            Spacing.widthB(8),
            Icon(icon, color: Colors.white, size: 22.sp),
          ],
        ),
      ),
    );
  }
}
