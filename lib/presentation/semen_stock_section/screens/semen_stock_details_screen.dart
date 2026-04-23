import 'package:alwathba_ios_app/core/constants/app_colors.dart';
import 'package:alwathba_ios_app/core/utils/appbar_custom_widget.dart';
import 'package:alwathba_ios_app/core/utils/custom_text.dart';
import 'package:alwathba_ios_app/core/utils/spacing.dart';
import 'package:alwathba_ios_app/presentation/semen_stock_section/widgets/semen_stock_shimmer.dart';
import 'package:alwathba_ios_app/presentation/semen_stock_section/controller/semen_stock_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class SemenStockDetailsScreen extends StatefulWidget {
  final String horseName;
  final String itemId;

  const SemenStockDetailsScreen({
    super.key,
    required this.horseName,
    required this.itemId,
  });

  @override
  State<SemenStockDetailsScreen> createState() =>
      _SemenStockDetailsScreenState();
}

class _SemenStockDetailsScreenState extends State<SemenStockDetailsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  bool _playEntryAnimation = false;
  final Set<String> _animatedItems = {};

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);

    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) {
        _fetchInitialDataForTab(_tabController.index);
        _resetAnimation();
        setState(() {});
      }
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<SemenStockProvider>().resetDetails();
      _fetchInitialDataForTab(_tabController.index);
    });
  }

  void _resetAnimation() {
    if (mounted) {
      setState(() {
        _playEntryAnimation = false;
        _animatedItems.clear();
      });
    }
  }

  void _fetchInitialDataForTab(int tabIndex) {
    final tabKey = tabIndex == 0 ? 'UAE' : 'FRANCE';
    context.read<SemenStockProvider>().fetchSemenStock(
          tabKey,
          keyId: widget.itemId,
          loc: tabKey,
        );
  }

  void _onRefresh() {
    _resetAnimation();
    final tabKey = _tabController.index == 0 ? 'UAE' : 'FRANCE';
    context.read<SemenStockProvider>().fetchSemenStock(
          tabKey,
          keyId: widget.itemId,
          loc: tabKey,
          forceRefresh: true,
        );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<SemenStockProvider>();

    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      appBar: CustomAppBar(title: widget.horseName),
      body: Column(
        children: [
          Container(
            decoration: const BoxDecoration(color: Colors.white),
            child: Column(
              children: [
                Spacing.heightB(10),
                TabBar(
                  padding: EdgeInsets.symmetric(horizontal: 10.w),
                  controller: _tabController,
                  dividerColor: Colors.transparent,
                  indicatorPadding: EdgeInsets.zero,
                  indicatorSize: TabBarIndicatorSize.tab,
                  onTap: (index) {
                    _fetchInitialDataForTab(index);
                  },
                  indicator: BoxDecoration(
                    color: const Color(0xff0B3D2E),
                    borderRadius: BorderRadius.circular(30.r),
                  ),
                  labelColor: Colors.white,
                  unselectedLabelColor: Colors.black,
                  tabs: const [
                    Tab(text: 'UAE'),
                    Tab(text: 'FRANCE'),
                  ],
                ),
                const SizedBox(height: 5),
                /*  Padding(
                  padding: EdgeInsets.symmetric(horizontal: 1.w),
                  child: Divider(
                    color: AppColors.grey,
                    // height: ,
                    thickness: 2,
                  ),
                ), */
              ],
            ),
          ),
          // Spacing.heightB(10),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                _buildTab('UAE', provider),
                _buildTab('FRANCE', provider),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildTab(String tabKey, SemenStockProvider provider) {
    final isLoading = provider.isLoadingForTab(tabKey, widget.itemId);
    final error = provider.errorForTab(tabKey, widget.itemId);
    final items = provider.dataForTab(tabKey, widget.itemId);

    if (isLoading) {
      return const SemenStockShimmer();
    }

    if (!isLoading && items.isNotEmpty && !_playEntryAnimation) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          setState(() {
            _playEntryAnimation = true;
          });
        }
      });
    }

    if (error != null && items.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(error),
            ElevatedButton(
              onPressed: _onRefresh,
              child: const Text('Retry'),
            )
          ],
        ),
      );
    }

    if (items.isEmpty) {
      return Center(
        child: buildsText(
          title: 'No stock records found',
          size: 14.sp,
          color: Colors.grey,
          fontWeight: FontWeight.w400,
        ),
      );
    }

    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _playEntryAnimation = true;
        });
      }
    });

    final listView = ListView.separated(
      padding: EdgeInsets.symmetric(
        vertical: 10.h,
      ),
      itemCount: items.length,
      separatorBuilder: (context, index) => Column(
        children: [
          Divider(
            color: Colors.grey.withOpacity(0.5),
            height: 0,
          ),
          Spacing.heightB(10)
        ],
      ),
      itemBuilder: (context, index) {
        final item = items[index];

        final child = _buildStockCard(item, index);

        final String itemKey = '${tabKey}_$index';
        final bool hasAnimated = _animatedItems.contains(itemKey);

        if (!_playEntryAnimation || hasAnimated || index > 10) return child;

        return TweenAnimationBuilder<double>(
          tween: Tween(begin: 1, end: 0),
          duration: Duration(milliseconds: 700 + (index * 100)),
          curve: Curves.easeOutCubic,
          onEnd: () {
            _animatedItems.add(itemKey);
          },
          builder: (context, value, childWidget) {
            return Transform.translate(
              offset: Offset(value * 50, 0), // Smooth entry
              child: Opacity(
                opacity: 1 - value,
                child: childWidget,
              ),
            );
          },
          child: child,
        );
      },
    );

    if (!_playEntryAnimation) {
      return listView;
    }

    return AnimatedOpacity(
      opacity: _playEntryAnimation ? 1 : 0,
      duration: const Duration(milliseconds: 500),
      child: AnimatedSlide(
        offset: _playEntryAnimation ? Offset.zero : const Offset(0, 0.1),
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeOut,
        child: listView,
      ),
    );
  }

  Widget _buildStockCard(SemenStockDetailsItem item, int index) {
    // Generate the title fallback safely. The raw response maps 'batchNo' to 'date'.
    String fullDate = item.date;
    if (fullDate.isEmpty) fullDate = '';
    String ref = item.refId;
    if (ref.isEmpty) ref = '';
    String dash = (fullDate.isNotEmpty && ref.isNotEmpty) ? ' - ' : '';
    // Actually batchNo alone already returns '17-09-2014 - 11868' from API
    String displayTitle = (ref.isEmpty) ? fullDate : "$fullDate$dash$ref";
    if (displayTitle.trim().isEmpty) displayTitle = "Unknown Reference";

    return Container(
      margin: EdgeInsets.only(bottom: 10.h, left: 10.w, right: 10.w),
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.r),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 3, offset: Offset(0, 1))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RichText(
              text: TextSpan(children: [
            TextSpan(
              text: "${index + 1}. ",
              style: TextStyle(
                color: Colors.orange,
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            TextSpan(
              text: displayTitle,
              style: TextStyle(
                color: Colors.black,
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
              ),
            )
          ])),
          SizedBox(height: 12.h),
          _buildRow("Container No.:", item.containerNo),
          SizedBox(height: 8.h),
          _buildRow("Canister No.:", item.canisterNo),
          SizedBox(height: 8.h),
          _buildRow("No. Of Straws:", item.noOfStraws.toString()),
          if (item.date.isEmpty && item.refId.isEmpty) ...[
            SizedBox(height: 8.h),
            Text("DEBUG: ${item.debugDump}",
                style: TextStyle(color: Colors.red, fontSize: 10.sp)),
          ]
        ],
      ),
    );
  }

  Widget _buildRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            color: Colors.grey.shade600,
            fontSize: 12.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            color: Colors.black87,
            fontSize: 13.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
