import 'package:alwathba_ios_app/core/constants/app_colors.dart';
import 'package:alwathba_ios_app/core/utils/appbar_custom_widget.dart';
import 'package:alwathba_ios_app/core/utils/custom_text.dart';
import 'package:alwathba_ios_app/core/utils/semen_filter_dialogue.dart';
import 'package:alwathba_ios_app/presentation/breeding_program_section/controller/breeding_program_provider.dart';
import 'package:alwathba_ios_app/presentation/horse_list_section/widgets/horse_tabbar_widget.dart';
import 'package:alwathba_ios_app/presentation/semen_sale_section/widgets/semen_management_card.dart';
import 'package:alwathba_ios_app/presentation/breeding_program_section/widgets/breeding_program_dialogue.dart';
import 'package:alwathba_ios_app/presentation/semen_horses_collectionm_section/widgets/semen_horse_card_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class BreedingProgramScreen extends StatefulWidget {
  final String title;
  final String keyType;

  const BreedingProgramScreen({
    super.key,
    required this.title,
    required this.keyType,
  });

  @override
  State<BreedingProgramScreen> createState() => _BreedingProgramScreenState();
}

class _BreedingProgramScreenState extends State<BreedingProgramScreen> {
  late TextEditingController _searchController;
  String _selectedFilterType = '';

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = context.read<BreedingProgramProvider>();
      provider.fetchBreedingData(
        keyType: widget.keyType,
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
    final provider = context.watch<BreedingProgramProvider>();
    final rawItems = provider.itemsForType(widget.keyType);
    final items = rawItems
        .where((e) => e.itemId.isNotEmpty && e.horseName.isNotEmpty)
        .toList();
    final isLoading = provider.isLoadingForType(widget.keyType);
    final error = provider.errorForType(widget.keyType);

    return Scaffold(
      appBar: CustomAppBar(title: "${widget.title} - 2026"),
      body: Column(
        children: [
          /// 🔥 HEADER PART
          ColoredBox(
            color: AppColors.white,
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 14.w),
                  child: Divider(
                    color: AppColors.grey,
                    thickness: 3,
                  ),
                ),

                /// SEARCH BAR
                HorseSearchBar(
                  controller: _searchController,
                  hintText: "Search by horse name...",
                  onSearch: () {
                    provider.fetchBreedingData(
                      keyType: widget.keyType,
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
                    provider.fetchBreedingData(
                      keyType: widget.keyType,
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

                      provider.fetchBreedingData(
                        keyType: widget.keyType,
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
                        title: provider.listedInfoForType(widget.keyType),
                        size: 12.sp,
                        color: AppColors.buttonColor,
                        fontWeight: FontWeight.w400,
                      ),
                      buildsText(
                        title: 'Total ${provider.itemsForType(widget.keyType).length} records',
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
                              title: 'No ${widget.title} records available',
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
                                    builder: (_) => BreedingProgramDialogue(
                                      item: item,
                                      passType: widget.keyType,
                                    ),
                                  );
                                },
                                child: SemenManagementCard(
                                  item: item,
                                  isTransfer: false,
                                ),
                              );
                            },
                          ),
          ),
        ],
      ),
    );
  }
}
