import 'package:alwathba_ios_app/core/constants/app_colors.dart';
import 'package:alwathba_ios_app/core/utils/appbar_custom_widget.dart';
import 'package:alwathba_ios_app/core/utils/custom_text.dart';
import 'package:alwathba_ios_app/core/utils/semen_filter_dialogue.dart';
import 'package:alwathba_ios_app/core/utils/spacing.dart';
import 'package:alwathba_ios_app/presentation/semen_sale_section/controller/semen_management_provider.dart';
import 'package:alwathba_ios_app/presentation/horse_list_section/widgets/horse_tabbar_widget.dart';
import 'package:alwathba_ios_app/presentation/semen_sale_section/widgets/semen_management_card.dart';
import 'package:alwathba_ios_app/presentation/semen_horses_collectionm_section/widgets/semen_collection_dialogue.dart';
import 'package:alwathba_ios_app/presentation/semen_horses_collectionm_section/widgets/semen_horse_card_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class SemenPurchaseScreen extends StatefulWidget {
  const SemenPurchaseScreen({super.key});

  @override
  State<SemenPurchaseScreen> createState() => _SemenPurchaseScreenState();
}

class _SemenPurchaseScreenState extends State<SemenPurchaseScreen> {
  late TextEditingController _searchController;
  String _selectedFilterType = '';
  static const String _keyType = 'SEMMEN_PURCHASE';

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = context.read<SemenManagementProvider>();
      provider.fetchSemenData(
        keyType: _keyType,
        forceRefresh: true,
        searchValue: '',
        filterType: _selectedFilterType,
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
    final provider = context.watch<SemenManagementProvider>();
    final items = provider.itemsForType(_keyType);
    final isLoading = provider.isLoadingForType(_keyType);
    final error = provider.errorForType(_keyType);

    return Scaffold(
      appBar: const CustomAppBar(title: "Semen Purchase Details - 2026"),
      body: Column(
        children: [
          /// 🔥 HEADER PART (NO TABBAR)
          ColoredBox(
            color: AppColors.white,
            child: Column(
              children: [
                /*  Padding(
                  padding: EdgeInsets.symmetric(horizontal: 14.w),
                  child: Divider(
                    color: AppColors.grey,
                    thickness: 3,
                  ),
                ), */
                Spacing.heightB(10),

                /// SEARCH BAR
                HorseSearchBar(
                  controller: _searchController,
                  hintText: "Search by horse name...",
                  onSearch: () {
                    provider.fetchSemenData(
                      keyType: _keyType,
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
                    provider.fetchSemenData(
                      keyType: _keyType,
                      forceRefresh: true,
                      searchValue: '',
                      filterType: '',
                    );
                  },
                  onFilterTap: () async {
                    final selected = await showDialog<String>(
                      context: context,
                      builder: (_) => const SemenLocationDialog(),
                    );
                    if (selected != null && mounted) {
                      String filterValue = '';
                      if (selected == 'UAE') filterValue = 'UAE';
                      if (selected == 'France') filterValue = 'France';

                      setState(() {
                        _selectedFilterType = filterValue;
                      });

                      provider.fetchSemenData(
                        keyType: _keyType,
                        forceRefresh: true,
                        searchValue: _searchController.text.trim(),
                        filterType: filterValue,
                      );
                    }
                  },
                ),

                SizedBox(height: 6.h),

                /// TOP INFO
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 14.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      buildsText(
                        title: provider.listedInfoForType(_keyType),
                        size: 12.sp,
                        color: AppColors.buttonColor,
                        fontWeight: FontWeight.w400,
                      ),
                      buildsText(
                        title:
                            'Total ${provider.itemsForType(_keyType).length} records',
                        size: 12.sp,
                        color: Colors.grey,
                        fontWeight: FontWeight.w400,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 6.h),
              ],
            ),
          ),

          /// 🔥 LIST
          Expanded(
            child: isLoading
                ? const HorseSemenCollectionShimmer()
                : (error != null && items.isEmpty)
                    ? Center(
                        child: buildsText(
                          title: error,
                          size: 14.sp,
                          color: Colors.grey,
                          fontWeight: FontWeight.w400,
                        ),
                      )
                    : items.isEmpty
                        ? Center(
                            child: buildsText(
                              title: 'No purchase records found',
                              size: 14.sp,
                              color: Colors.grey,
                              fontWeight: FontWeight.w400,
                            ),
                          )
                        : ListView.builder(
                            padding: EdgeInsets.symmetric(vertical: 8.h),
                            itemCount: items.length,
                            itemBuilder: (context, index) {
                              final item = items[index];
                              return GestureDetector(
                                onTap: () {
                                  showDialog(
                                    context: context,
                                    builder: (_) => SemenCollectionDialogue(
                                      item: item,
                                      passType: "PURCHASE",
                                    ),
                                  );
                                },
                                // Dynamically matched standard card UI without the ->
                                child: SemenManagementCard(
                                    item: item, isTransfer: false),
                              );
                            },
                          ),
          ),
        ],
      ),
    );
  }
}
