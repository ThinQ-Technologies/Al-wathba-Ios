import 'package:alwathba_ios_app/core/constants/app_colors.dart';
import 'package:alwathba_ios_app/core/utils/animated_tab_bar.dart';
import 'package:alwathba_ios_app/core/utils/appbar_custom_widget.dart';
import 'package:alwathba_ios_app/core/utils/custom_text.dart';
import 'package:alwathba_ios_app/core/utils/spacing.dart';
import 'package:alwathba_ios_app/presentation/horse_list_section/provider/horse_list_provider.dart';
import 'package:alwathba_ios_app/presentation/horse_list_section/widgets/horse_list_widget.dart';
import 'package:alwathba_ios_app/presentation/horse_list_section/widgets/horse_list_shimmer_widget.dart';
import 'package:alwathba_ios_app/presentation/horse_list_section/widgets/horse_tabbar_widget.dart';
import 'package:alwathba_ios_app/presentation/horse_list_section/widgets/location_filter_dialogue.dart';
import 'package:alwathba_ios_app/data/model_classes/horse_list_model/horse_list_filter_model.dart';
import 'package:alwathba_ios_app/presentation/horse_list_section/screens/horse_pdf_viewer/horse_pdf_viewer_screens.dart';
import 'package:alwathba_ios_app/presentation/semen_stock_section/screens/semen_stock_details_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class HorseListScreen extends StatefulWidget {
  final String appBarTitle;
  final String keyType;

  const HorseListScreen({
    super.key,
    this.appBarTitle = "Horse List",
    this.keyType = "HORSE",
  });

  @override
  State<HorseListScreen> createState() => _HorseListScreenState();
}

class _HorseListScreenState extends State<HorseListScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  bool _playEntryAnimation = false;
  late TextEditingController _searchController;
  final Set<String> _animatedItems = {};

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(_handleTabSelection);
    _searchController = TextEditingController();
    // Initial API call for "ALL" tab
    context.read<HorseListProvider>().clearCache(keyType: widget.keyType);

    Future.microtask(() {
      return context.read<HorseListProvider>().fetchHorseListForTab('ALL',
          forceRefresh: true, keyType: widget.keyType);
    });
  }

  Future<void> _openLocationDialog() async {
    final currentTabKey = _tabKeyForIndex(_tabController.index);
    final LocationItem? selectedLocation = await showDialog<LocationItem>(
      context: context,
      builder: (context) {
        return LocationFilterDialog(
            keyType: widget.keyType, tabKey: currentTabKey);
      },
    );

    if (selectedLocation != null) {
      final provider = context.read<HorseListProvider>();

      _searchController.clear();

      provider.fetchHorseListForTab(
        currentTabKey,
        forceRefresh: true,
        searchValue: '',
        filterType:
            selectedLocation.lookcode ?? '', // Send exact backend location id
        keyType: widget.keyType, // Pass the specific entity scope
        listedInfoOverride: selectedLocation.lookname,
      );
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _resetAnimation() {
    if (mounted) {
      setState(() {
        _playEntryAnimation = false;
        _animatedItems.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<HorseListProvider>();
    final currentTabKey = _tabKeyForIndex(_tabController.index);

    return Scaffold(
      // backgroundColor: AppColors.white,
      appBar: CustomAppBar(title: widget.appBarTitle),
      body: Column(
        children: [
          Container(
            color: AppColors.white,
            child: Column(
              children: [
                HorseTabs(
                  tabController: _tabController,
                  onTabChanged: _onTabChanged,
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 14.w),
                  child: Divider(
                    color: AppColors.grey,
                    // height: ,
                    thickness: 3,
                  ),
                ),
                HorseSearchBar(
                  controller: _searchController,
                  hintText: "Search by horse name...",
                  onSearch: () => _onSearch(currentTabKey),
                  onRefresh: () => _onRefresh(currentTabKey),
                  onFilterTap: _openLocationDialog,
                ),
                Spacing.heightB(5),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 14.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      buildsText(
                          title: provider.listedInfoForTab(currentTabKey,
                              keyType: widget.keyType),
                          size: 12.sp,
                          color: AppColors.buttonColor,
                          fontWeight: FontWeight.w400),
                      buildsText(
                          title:
                          
                              "Total ${provider.horsesForTab(currentTabKey, keyType: widget.keyType).length} records",
                          size: 12.sp,
                          color: Colors.grey,
                          fontWeight: FontWeight.w400)
                    ],
                  ),
                ),
                Spacing.heightB(5)
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildTab(0, provider),
                _buildTab(1, provider),
                _buildTab(2, provider),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _tabKeyForIndex(int index) {
    switch (index) {
      case 1:
        return 'UAE';

      case 2:
        return 'FRANCE';
      default:
        return 'ALL';
    }
  }

  int _previousTabIndex = 0;

  void _handleTabSelection() {
    // If the tab is changing via a direct tap, the TabBar's onTap already handles `_onTabChanged`.
    if (_tabController.indexIsChanging) {
      _previousTabIndex = _tabController.index;
      return;
    }

    // If perfectly swiping, `indexIsChanging` is false, but the index updates when crossed halfway.
    if (_tabController.index != _previousTabIndex) {
      _previousTabIndex = _tabController.index;
      _onTabChanged(_tabController.index);
    }
  }

  void _onTabChanged(int index) {
    final key = _tabKeyForIndex(index);
    final provider = context.read<HorseListProvider>();
    if (!provider.isLoadingForTab(key, keyType: widget.keyType) &&
        provider.horsesForTab(key, keyType: widget.keyType).isEmpty) {
      _resetAnimation();

      provider.fetchHorseListForTab(key,
          searchValue: '', keyType: widget.keyType);
    }
  }

  void _onSearch(String tabKey) {
    _resetAnimation();
    final query = _searchController.text.trim();
    final provider = context.read<HorseListProvider>();
    provider.fetchHorseListForTab(tabKey,
        forceRefresh: true, searchValue: query, keyType: widget.keyType);
  }

  void _onRefresh(String tabKey) async {
    _searchController.clear();
    final provider = context.read<HorseListProvider>();
    provider.clearCache(keyType: widget.keyType);

    await provider.fetchHorseListForTab(tabKey,
        forceRefresh: true, searchValue: '', keyType: widget.keyType);
    _resetAnimation();
  }

  Widget _buildTab(int index, HorseListProvider provider) {
    final tabKey = _tabKeyForIndex(index);
    final isLoading = provider.isLoadingForTab(tabKey, keyType: widget.keyType);
    final error = provider.errorForTab(tabKey, keyType: widget.keyType);
    final horses = provider.horsesForTab(tabKey, keyType: widget.keyType);

    if (isLoading) {
      return const HorseListShimmer();
    }
    if (!isLoading && horses.isNotEmpty && !_playEntryAnimation) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          setState(() {
            _playEntryAnimation = true;
          });
        }
      });
    }
    if (error != null && horses.isEmpty) {
      return Center(
        child: Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              buildsText(
                title: error,
                size: 14.sp,
                color: Colors.black,
                fontWeight: FontWeight.w500,
              ),
              Spacing.heightB(12),
              SizedBox(
                height: 40.h,
                child: ElevatedButton(
                  onPressed: () {
                    context.read<HorseListProvider>().fetchHorseListForTab(
                        tabKey,
                        forceRefresh: true,
                        keyType: widget.keyType);
                  },
                  child: const Text('Retry'),
                ),
              ),
            ],
          ),
        ),
      );
    }

    if (horses.isEmpty) {
      return Center(
        child: buildsText(
          title: 'No horses found',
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
    final listView = ListView.builder(
      padding: EdgeInsets.only(top: 2.h),
      itemCount: horses.length,
      itemBuilder: (context, index) {
        final item = horses[index];

        final child = GestureDetector(
          onTap: () {
            if (widget.keyType == 'SEMENSTALLIONS') {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => SemenStockDetailsScreen(
                    horseName: item.horseName,
                    itemId: item.itemId,
                  ),
                ),
              );
            } else {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => HorsePdfViewerScreens(
                    horseName: item.horseName,
                    itemId: item.itemId,
                  ),
                ),
              );
            }
          },
          child: HorseListItem(
            images: item.horsePic,
            name: item.horseName,
            type: item.gender,
            status: item.status,
            keyType: widget.keyType,
          ),
        );

        final String itemKey = '${tabKey}_$index';
        final bool hasAnimated = _animatedItems.contains(itemKey);

        // No animation until API finishes, or if already animated
        // Stop animating indices that only appear when scrolling down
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
              offset: Offset(value * 120,
                  0), // right → left, reduced distance for smoother feel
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

    // One-time entry animation for the list when the screen first opens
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
}
