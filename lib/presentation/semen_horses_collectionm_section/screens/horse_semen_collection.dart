import 'package:alwathba_ios_app/core/constants/app_colors.dart';
import 'package:alwathba_ios_app/core/utils/appbar_custom_widget.dart';
import 'package:alwathba_ios_app/core/utils/custom_text.dart';
import 'package:alwathba_ios_app/core/utils/semen_filter_dialogue.dart';
import 'package:alwathba_ios_app/core/utils/spacing.dart';
import 'package:alwathba_ios_app/presentation/horse_list_section/widgets/horse_tabbar_widget.dart';
import 'package:alwathba_ios_app/presentation/semen_horses_collectionm_section/controller/horse_semen_collection_provider.dart';
import 'package:alwathba_ios_app/presentation/semen_horses_collectionm_section/widgets/sales_tabbar_widgets.dart';
import 'package:alwathba_ios_app/data/model_classes/sales_models/horse_semen_collection_item_model.dart';
import 'package:alwathba_ios_app/presentation/semen_horses_collectionm_section/widgets/semen_collection_dialogue.dart';
import 'package:alwathba_ios_app/presentation/semen_horses_collectionm_section/widgets/semen_horse_card_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';

class HorseSemenCollectionScreen extends StatefulWidget {
  const HorseSemenCollectionScreen({super.key});

  @override
  State<HorseSemenCollectionScreen> createState() =>
      _HorseSemenCollectionScreenState();
}

class _HorseSemenCollectionScreenState extends State<HorseSemenCollectionScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late TextEditingController _searchController;
  static const String _keyId = '2026';
  late String _selectedKeyType;
  String _selectedFilterType = '';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(_handleTabSelection);
    _searchController = TextEditingController();
    _selectedKeyType = _keyTypeForIndex(0);

    final provider = context.read<HorseSemenCollectionProvider>();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      provider.clearCache();
    });
    Future.microtask(() {
      return provider.fetchSemenCollection(
        keyType: _selectedKeyType,
        keyId: _keyId,
        forceRefresh: true,
        searchValue: '',
        filterType: _selectedFilterType,
      );
    });
  }

  @override
  void dispose() {
    _tabController.removeListener(_handleTabSelection);
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  String _keyTypeForIndex(int index) {
    switch (index) {
      case 0:
        return 'SEMMEN_COL_FRESH';
      case 1:
        return 'SEMMEN_COL_FROZEN';
      default:
        return 'SEMMEN_COL_NATURAL';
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
    final tabKeyType = _keyTypeForIndex(index);
    setState(() {
      _selectedKeyType = tabKeyType;
    });

    final provider = context.read<HorseSemenCollectionProvider>();
    if (!provider.isLoadingForTab(tabKeyType) &&
        provider.itemsForTab(tabKeyType).isEmpty) {
      provider.fetchSemenCollection(
        keyType: tabKeyType,
        keyId: _keyId,
        forceRefresh: true,
        searchValue: _searchController.text.trim(),
        filterType: _selectedFilterType,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<HorseSemenCollectionProvider>();
    final keyType = _selectedKeyType;

    return Scaffold(
      appBar: const CustomAppBar(title: "Semen Collection Details..."),
      body: Column(
        children: [
          ColoredBox(
            color: AppColors.white,
            child: Column(
              children: [
                HorseSalesTabs(
                  tabController: _tabController,
                  onTabChanged: (index) {
                    // Clicks are already handled by listener, but we ensure state sync
                    _onTabChanged(index);
                  },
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
                  hintText: "Search by horse name...",
                  onSearch: () {
                    provider.fetchSemenCollection(
                      keyType: keyType,
                      keyId: _keyId,
                      forceRefresh: true,
                      searchValue: _searchController.text.trim(),
                      filterType: _selectedFilterType,
                    );
                  },
                  onRefresh: () {
                    _searchController.clear();
                    setState(() {
                      _selectedFilterType = '';
                    });
                    provider.fetchSemenCollection(
                      keyType: keyType,
                      keyId: _keyId,
                      forceRefresh: true,
                      searchValue: '',
                      filterType: '',
                    );
                  },
                  onFilterTap: () async {
                    final selected = await showDialog<String>(
                      context: context,
                      builder: (context) => const SemenLocationDialog(),
                    );

                    if (selected != null && mounted) {
                      String filterValue = '';
                      if (selected == 'UAE') filterValue = 'UAE';
                      if (selected == 'France') filterValue = 'France';

                      setState(() {
                        _selectedFilterType = filterValue;
                      });

                      provider.fetchSemenCollection(
                        keyType: keyType,
                        keyId: _keyId,
                        forceRefresh: true,
                        searchValue: _searchController.text.trim(),
                        filterType: filterValue,
                      );
                    }
                  },
                ),
                Spacing.heightB(5),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 14.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      buildsText(
                        title: provider.listedInfoForTab(keyType),
                        size: 12.sp,
                        color: AppColors.buttonColor,
                        fontWeight: FontWeight.w400,
                      ),
                      buildsText(
                        title:
                            'Total ${provider.itemsForTab(keyType).length} records',
                        size: 12.sp,
                        color: Colors.grey,
                        fontWeight: FontWeight.w400,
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

  Widget _buildTab(int index, HorseSemenCollectionProvider provider) {
    final tabKeyType = _keyTypeForIndex(index);
    final items = provider.itemsForTab(tabKeyType);
    final isLoading = provider.isLoadingForTab(tabKeyType);
    final error = provider.errorForTab(tabKeyType);

    if (isLoading && items.isEmpty) {
      return const HorseSemenCollectionShimmer();
    }

    if (error != null && items.isEmpty) {
      return Center(
        child: buildsText(
          title: error,
          size: 14.sp,
          color: Colors.grey,
          fontWeight: FontWeight.w400,
        ),
      );
    }

    if (items.isEmpty) {
      return Center(
        child: buildsText(
          title: 'No collection records found',
          size: 14.sp,
          color: Colors.grey,
          fontWeight: FontWeight.w400,
        ),
      );
    }

    return ListView.builder(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      itemCount: items.length,
      itemBuilder: (context, index) {
        return GestureDetector(
          onTap: () {
            showDialog(
              context: context,
              builder: (context) => SemenCollectionDialogue(
                item: items[index],
                passType: "COL",
              ),
            );
          },
          child: _SemenCollectionCard(item: items[index]),
        );
      },
    );
  }
}

class _SemenCollectionCard extends StatelessWidget {
  final HorseSemenCollectionItemModel item;
  const _SemenCollectionCard({required this.item});

  @override
  Widget build(BuildContext context) {
    final horsePic = item.horsePic.trim();
    final imageUrl = horsePic.isNotEmpty
        ? 'https://aws.radiusstables.com/Uploads/Horse/horsepic/$horsePic'
            .replaceAll('//images', '/images')
        : '';

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 6.w, vertical: 5.h),
      padding: EdgeInsets.all(10.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 30.r,
            backgroundColor: Colors.grey.shade400,
            child: CircleAvatar(
              radius: 28.r,
              backgroundColor: Colors.grey.shade200,
              backgroundImage: imageUrl.isNotEmpty
                  ? NetworkImage(imageUrl)
                  : const AssetImage('assets/images/dummy_horse.png')
                      as ImageProvider,
            ),
          ),
          SizedBox(width: 12.w),
          HorseCardWidget(item: item),
        ],
      ),
    );
  }
}
