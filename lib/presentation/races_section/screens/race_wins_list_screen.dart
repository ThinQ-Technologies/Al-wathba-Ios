import 'package:alwathba_ios_app/core/constants/app_colors.dart';
import 'package:alwathba_ios_app/core/utils/animated_tab_bar.dart';
import 'package:alwathba_ios_app/core/utils/appbar_custom_widget.dart';
import 'package:alwathba_ios_app/core/utils/spacing.dart';
import 'package:alwathba_ios_app/data/model_classes/races_model/race_list_horse_model.dart';
import 'package:alwathba_ios_app/presentation/horse_list_section/widgets/horse_tabbar_widget.dart';
import 'package:alwathba_ios_app/presentation/races_section/controller/race_list_provider.dart';
import 'package:alwathba_ios_app/presentation/races_section/widgets/race_card_shimmer_widget.dart';
import 'package:alwathba_ios_app/presentation/races_section/widgets/race_wins_time_filter_dialog.dart';
import 'package:alwathba_ios_app/presentation/races_section/widgets/races_win_list_dialogue.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class RaceWinsListScreen extends StatefulWidget {
  const RaceWinsListScreen({
    super.key,
    required this.raceId,
  });

  final String raceId;

  @override
  State<RaceWinsListScreen> createState() => _RaceWinsListScreenState();
}

class _RaceWinsListScreenState extends State<RaceWinsListScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(_handleTabSelection);

    final provider = context.read<RaceListProvider>();
    provider.initialize(raceItemId: widget.raceId);

    Future.microtask(() {
      provider.fetchForTab('ALL', forceRefresh: true);
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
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
    if (_tabController.indexIsChanging) {
      _previousTabIndex = _tabController.index;
      return;
    }
    if (_tabController.index != _previousTabIndex) {
      _previousTabIndex = _tabController.index;
      _onTabChanged(_tabController.index);
    }
  }

  void _onTabChanged(int index) {
    final tabKey = _tabKeyForIndex(index);
    final provider = context.read<RaceListProvider>();
    if (!provider.isLoading && provider.itemsForTab(tabKey).isEmpty) {
      provider.fetchForTab(tabKey);
    }
  }

  void _openTimeFilterDialog() {
    final api = context.read<RaceListProvider>().api;
    showDialog<String>(
      context: context,
      builder: (_) => RaceWinsTimeFilterDialog(api: api),
    ).then((selectedCode) {
      if (!mounted || selectedCode == null) return;
      final tabKey = _tabKeyForIndex(_tabController.index);
      final provider = context.read<RaceListProvider>();
      provider.setSurfaceFilter(selectedCode);
      provider.fetchForTab(tabKey, forceRefresh: true);
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<RaceListProvider>();
    final currentTabKey = _tabKeyForIndex(_tabController.index);

    return Scaffold(
      appBar: const CustomAppBar(title: 'Wins List'),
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
                  child: Divider(color: AppColors.grey, thickness: 3),
                ),
                HorseSearchBar(
                  controller: provider.searchController,
                  hintText: 'Search by horse name...',
                  onSearch: provider.onSearch,
                  onRefresh: provider.onRefresh,
                  onFilterTap: _openTimeFilterDialog,
                ),
                Spacing.heightB(5),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 14.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        provider.listedInfo,
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: AppColors.buttonColor,
                        ),
                      ),
                      Text(
                        'Total ${provider.itemsForTab(currentTabKey).length} records',
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
                Spacing.heightB(5),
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

  Widget _buildTab(int index, RaceListProvider provider) {
    final tabKey = _tabKeyForIndex(index);
    final items = provider.itemsForTab(tabKey);

    if (provider.isLoading && items.isEmpty) {
      return RaceListShimmer();
    }

    if (provider.errorMessage != null && items.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(provider.errorMessage!),
            SizedBox(height: 10.h),
            ElevatedButton(
              onPressed: () {
                provider.fetchForTab(tabKey, forceRefresh: true);
              },
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    if (items.isEmpty) {
      return const Center(child: Text('No wins found'));
    }

    return ListView.builder(
      padding: EdgeInsets.only(top: 4.h),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return GestureDetector(
          onTap: () {
            showDialog(
              context: context,
              builder: (context) => RacesWinListDialogue(race: item),
            );
          },
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: 8.w, vertical: 5.h),
            padding: EdgeInsets.all(10.w),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12.r),
              boxShadow: const [
                BoxShadow(color: Colors.black12, blurRadius: 4)
              ],
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 28.r,
                  backgroundColor: Colors.grey.shade400,
                  child: CircleAvatar(
                    radius: 26.r,
                    backgroundColor: Colors.grey.shade200,
                    backgroundImage: item.horsePic.toString().trim().isNotEmpty
                        ? NetworkImage(
                            Uri.parse(
                              'https://aws.radiusstables.com/Uploads/Horse/horsepic/${item.horsePic}'
                                  .replaceAll('//images', '/images'),
                            ).toString(),
                          )
                        : const AssetImage('assets/images/dummy_horse.png')
                            as ImageProvider,
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.horseName,
                        style: TextStyle(
                          fontSize: 15.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Row(
                        children: [
                          Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 8.w, vertical: 3.h),
                            decoration: BoxDecoration(
                              color: Colors.orange,
                              borderRadius: BorderRadius.circular(5.r),
                            ),
                            child: Text(
                              item.surface,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 11.sp,
                              ),
                            ),
                          ),
                          const Spacer(),
                          Icon(
                            Icons.location_on_outlined,
                            size: 18.sp,
                            color: Colors.grey,
                          ),
                          SizedBox(width: 2.w),
                          Text(
                            item.location,
                            style: TextStyle(
                              color: Colors.blue,
                              fontSize: 14.sp,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
