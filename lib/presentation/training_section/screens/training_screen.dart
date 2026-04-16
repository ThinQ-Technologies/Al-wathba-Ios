import 'dart:developer';

import 'package:alwathba_ios_app/core/constants/app_colors.dart';
import 'package:alwathba_ios_app/core/utils/animated_tab_bar.dart';
import 'package:alwathba_ios_app/core/utils/appbar_custom_widget.dart';
import 'package:alwathba_ios_app/core/utils/custom_text.dart';
import 'package:alwathba_ios_app/core/utils/spacing.dart';
import 'package:alwathba_ios_app/presentation/horse_list_section/widgets/horse_list_shimmer_widget.dart';
import 'package:alwathba_ios_app/presentation/horse_list_section/widgets/horse_tabbar_widget.dart';
import 'package:alwathba_ios_app/presentation/training_section/controller/trainning_provider.dart';
import 'package:alwathba_ios_app/presentation/training_section/widgets/training_list_widget.dart';
import 'package:alwathba_ios_app/presentation/training_section/widgets/training_location_filter_dialog.dart';
import 'package:alwathba_ios_app/data/model_classes/training_models/trainer_location_item_model.dart';
import 'package:alwathba_ios_app/core/routes/route_names.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class TrainingScreen extends StatefulWidget {
  const TrainingScreen({super.key});

  @override
  State<TrainingScreen> createState() => _TrainingScreenState();
}

class _TrainingScreenState extends State<TrainingScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late TextEditingController _searchController;
  bool _playEntryAnimation = false;
  final Set<String> _animatedItems = {};

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(_handleTabSelection);
    _searchController = TextEditingController();

    context.read<TrainningProvider>().clearCache();

    // Initial API call for "ALL"
    Future.microtask(() {
      return context
          .read<TrainningProvider>()
          .fetchTrainers('ALL', forceRefresh: true);
    });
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
    final provider = context.watch<TrainningProvider>();
    final currentTabKey = _tabKeyForIndex(_tabController.index);

    return Scaffold(
      appBar: CustomAppBar(title: "Training List"),
      body: Column(
        children: [
          ColoredBox(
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
                    thickness: 3,
                  ),
                ),
                HorseSearchBar(
                  controller: _searchController,
                  hintText: 'Search by trainer name...',
                  onSearch: () => _onSearch(currentTabKey),
                  onRefresh: () => _onRefresh(currentTabKey),
                  onFilterTap: () => _onFilterTap(currentTabKey),
                ),
                Spacing.heightB(5),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 14.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      buildsText(
                        title: provider.listedInfoForTab(currentTabKey),
                        size: 12.sp,
                        color: AppColors.green,
                        fontWeight: FontWeight.w400,
                      ),
                      buildsText(
                        title:
                            'Total ${provider.trainersForTab(currentTabKey).length} records',
                        size: 12.sp,
                        color: Colors.grey,
                        fontWeight: FontWeight.w400,
                      ),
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

  // Maps tab index to key_id for trainersList.php
  String _tabKeyForIndex(int index) {
    switch (index) {
      case 1:
        return 'UAE';
      case 2:
        return 'France';
      default:
        return 'ALL'; // ALL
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
    final provider = context.read<TrainningProvider>();

    if (!provider.isLoadingForTab(tabKey) &&
        provider.trainersForTab(tabKey).isEmpty) {
      _resetAnimation();
      provider.fetchTrainers(tabKey);
    }
  }

  void _onSearch(String tabKey) {
    _resetAnimation();
    final query = _searchController.text.trim();
    context.read<TrainningProvider>().fetchTrainers(
          tabKey,
          searchValue: query,
          forceRefresh: true,
        );
  }

  void _onRefresh(String tabKey) {
    _resetAnimation();
    _searchController.clear();
    context.read<TrainningProvider>().refreshTrainers(tabKey);
  }

  Future<void> _onFilterTap(String tabKey) async {
    // headvalue for EmpLocation API: '' | 'UAE' | 'France'
    final headValue = tabKey == 'ALL' ? '' : tabKey;

    final selectedItem = await showDialog<TrainerLocationItem>(
      context: context,
      builder: (_) => TrainingLocationFilterDialog(headValue: headValue),
    );
    log('selectedItem:${selectedItem?.lookCode}');
    if (selectedItem != null) {
      _resetAnimation();
      context
          .read<TrainningProvider>()
          .setManualFilterName(tabKey, selectedItem.lookName);
      context.read<TrainningProvider>().fetchTrainers(
            tabKey,
            filterType: selectedItem.lookCode, // -> filtertype
            searchValue: _searchController.text.trim(),
            forceRefresh: true,
          );
    }
  }

  Widget _buildTab(int index, TrainningProvider provider) {
    final tabKey = _tabKeyForIndex(index);
    final isLoading = provider.isLoadingForTab(tabKey);
    final error = provider.errorForTab(tabKey);
    final trainers = provider.trainersForTab(tabKey);

    if (isLoading) {
      return const HorseListShimmer();
    }

    if (!isLoading && trainers.isNotEmpty && !_playEntryAnimation) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          setState(() {
            _playEntryAnimation = true;
          });
        }
      });
    }

    if (error != null && trainers.isEmpty) {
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
                    context.read<TrainningProvider>().fetchTrainers(
                          tabKey,
                          forceRefresh: true,
                        );
                  },
                  child: const Text('Retry'),
                ),
              ),
            ],
          ),
        ),
      );
    }

    if (trainers.isEmpty) {
      return Center(
        child: buildsText(
          title: 'No trainers found',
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
      itemCount: trainers.length,
      itemBuilder: (context, index) {
        final item = trainers[index];
        final child = GestureDetector(
          onTap: () async {
            await context.pushNamed(
              AlwathbaRouteNames.trainingDetailsScreen,
              extra: {
                'empId': item.empId,
                'location': item.location,
                'trainerName': item.employeeName,
                'keyType': tabKey,
              },
            );
            if (context.mounted) {
              _onRefresh(tabKey);
            }
          },
          child: TrainingListWidget(
            images: item.staffPic,
            name: item.employeeName,
            type: item.costCenter, // e.g. "Majed Khalfan Flat Race"
            status: item.horseCount, // e.g. "Horses : 14"
          ),
        );

        final String itemKey = '${tabKey}_$index';
        final bool hasAnimated = _animatedItems.contains(itemKey);

        if (!_playEntryAnimation || hasAnimated || index > 12) return child;

        return TweenAnimationBuilder<double>(
          tween: Tween(begin: 1, end: 0),
          duration: Duration(milliseconds: 700 + (index * 100)),
          curve: Curves.easeOutCubic,
          onEnd: () {
            _animatedItems.add(itemKey);
          },
          builder: (context, value, childWidget) {
            return Transform.translate(
              offset: Offset(value * 50,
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
