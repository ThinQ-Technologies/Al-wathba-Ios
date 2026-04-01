import 'package:alwathba_ios_app/core/utils/appbar_custom_widget.dart';
import 'package:alwathba_ios_app/core/utils/spacing.dart';
import 'package:alwathba_ios_app/presentation/horse_list_section/screens/horse_pdf_viewer/horse_pdf_viewer_screens.dart';
import 'package:alwathba_ios_app/presentation/horse_list_section/widgets/horse_list_widget.dart';
import 'package:alwathba_ios_app/presentation/horse_list_section/widgets/horse_tabbar_widget.dart';
import 'package:alwathba_ios_app/presentation/training_section/controller/trainning_provider.dart';
import 'package:alwathba_ios_app/data/model_classes/training_models/trainer_race_model.dart';
import 'package:alwathba_ios_app/presentation/training_section/widgets/training_location_filter_dialog.dart';
import 'package:alwathba_ios_app/presentation/training_section/widgets/training_victory_dialogue.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/custom_text.dart';
import '../../../horse_list_section/widgets/horse_list_shimmer_widget.dart';

class TrainersDetailsScreen extends StatefulWidget {
  final Map<String, dynamic> args;
  final String keyType;
  const TrainersDetailsScreen({super.key, required this.args, required this.keyType});

  @override
  State<TrainersDetailsScreen> createState() => _TrainersDetailsScreenState();
}

class _TrainersDetailsScreenState extends State<TrainersDetailsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late TextEditingController _searchController;

  late String empId;
  late String location;
  late String trainerName;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _searchController = TextEditingController();

    empId = widget.args['empId'] ?? '';
    location = widget.args['location'] ?? '';
    trainerName = widget.args['trainerName'] ?? 'Trainer Details';

    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) {
        _searchController.clear();
        _fetchInitialDataForTab(_tabController.index);
        setState(() {});
      }
    });

    // Reset details when opening screen
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<TrainningProvider>().resetDetails();
      _fetchInitialDataForTab(_tabController.index);
    });
  }

  void _fetchInitialDataForTab(int tabIndex) {
    if (tabIndex == 0) {
      context.read<TrainningProvider>().fetchTrainerHorses(
            empId: empId,
            location: location,
          );
    } else {
      context.read<TrainningProvider>().fetchTrainerRaces(
            empId: empId,
            location: location,
          );
    }
  }

  void _onSearch() {
    final query = _searchController.text.trim();
    if (_tabController.index == 0) {
      context.read<TrainningProvider>().fetchTrainerHorses(
            empId: empId,
            location: location,
            searchValue: query,
            force: true,
          );
    } else {
      context.read<TrainningProvider>().fetchTrainerRaces(
            empId: empId,
            location: location,
            searchValue: query,
            force: true,
          );
    }
  }

  void _onRefresh() {
    _searchController.clear();
    if (_tabController.index == 0) {
      context.read<TrainningProvider>().fetchTrainerHorses(
            empId: empId,
            location: location,
            force: true,
          );
    } else {
      context.read<TrainningProvider>().fetchTrainerRaces(
            empId: empId,
            location: location,
            force: true,
          );
    }
  }

  Future<void> _onFilterTap() async {
    final isHorsesTab = _tabController.index == 0;

    // According to curl, horses tab sends headvalue=location(e.g., UAE),
    // races tab sends headvalue=''
    final headValue = isHorsesTab ? location : '';
    final keyType = isHorsesTab ? 'TRAINERS_HORSES' : 'TRAINERS_WINS';

    final selectedCode = await showDialog<String>(
      context: context,
      builder: (_) => TrainingLocationFilterDialog(
        headValue: headValue,
        recordId: keyType,
      ),
    );

    if (selectedCode != null) {
      // NOTE: Wait for future requirements if search is meant to handle filter code,
      // currently `fetchTrainerHorses`/`fetchTrainerRaces` APIs don't expose a `filterType`
      // param but just in case we can use it, or append to search later if needed.
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TrainningProvider>();

    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      appBar: CustomAppBar(title: "Training List"),
      body: Column(
        children: [
          /// TAB BAR
          Container(
            decoration: BoxDecoration(color: Colors.white),
            child: Column(
              children: [
                Container(
                  margin: EdgeInsets.symmetric(vertical: 6.w, horizontal: 10.w),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(30.r),
                  ),
                  child: TabBar(
                    controller: _tabController,
                    dividerColor: Colors.transparent,
                    dividerHeight: 1,
                    indicatorPadding: EdgeInsets.only(bottom: 3.h),
                    indicatorSize: TabBarIndicatorSize.tab,
                    onTap: (index) {
                      _searchController.clear();
                      _fetchInitialDataForTab(index);
                    },
                    indicator: BoxDecoration(
                      color: const Color(0xff0B3D2E),
                      borderRadius: BorderRadius.circular(30.r),
                    ),
                    labelColor: Colors.white,
                    labelPadding: EdgeInsets.zero,
                    unselectedLabelColor: Colors.black,
                    tabs: const [
                      Tab(text: 'HORSE DETAILS'),
                      Tab(text: "RACING VICTORY'S")
                    ],
                  ),
                ),
                // Spacing.heightB(5),
                Divider(
                  color: AppColors.grey,
                  thickness: 3,
                ),
                const SizedBox(height: 10),
                HorseSearchBar(
                  controller: _searchController,
                  hintText: "Search by horse name...",
                  onSearch: _onSearch,
                  onRefresh: _onRefresh,
                  onFilterTap: _onFilterTap,
                ),
                const SizedBox(height: 8),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 14.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      buildsText(
                          title: _tabController.index == 0
                              ? provider.horsesListedInfo
                              : provider.racesListedInfo,
                          size: 12.sp,
                          color: AppColors.buttonColor,
                          fontWeight: FontWeight.w400),
                      buildsText(
                          title: _tabController.index == 0
                              ? (provider.horsesTotalRecords.trim().isNotEmpty
                                  ? provider.horsesTotalRecords
                                  : "Total ${provider.trainerHorses.length} records")
                              : (provider.racesTotalRecords.trim().isNotEmpty
                                  ? provider.racesTotalRecords
                                  : "Total ${provider.trainerRaces.length} records"),
                          size: 12.sp,
                          color: Colors.grey,
                          fontWeight: FontWeight.w400)
                    ],
                  ),
                ),  
                Spacing.heightB(5),
              ],
            ),
          ),

          // const SizedBox(height: 8),

          /// TAB VIEW
          Expanded(
            child: TabBarView(
              controller: _tabController,
              physics: NeverScrollableScrollPhysics(),
              children: [
                /// HORSE DETAILS TAB
                _buildHorseDetailsTab(provider),

                /// RACING TAB
                _buildRacingTab(provider),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildHorseDetailsTab(TrainningProvider provider) {
    if (provider.isHorsesLoading) return const HorseListShimmer();

    if (provider.horsesError != null && provider.trainerHorses.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(provider.horsesError!),
            ElevatedButton(
              onPressed: _onRefresh,
              child: const Text('Retry'),
            )
          ],
        ),
      );
    }

    if (provider.trainerHorses.isEmpty) {
      return Center(
        child: buildsText(
          title: 'No horses found',
          size: 14.sp,
          color: Colors.grey,
          fontWeight: FontWeight.w400,
        ),
      );
    }

    return ListView.separated(
      padding: EdgeInsets.symmetric(vertical: 3.w, horizontal: 5.w),
      itemCount: provider.trainerHorses.length,
      separatorBuilder: (context, index) => Divider(
        color: Colors.grey.withOpacity(0.5),
        thickness: 1,
        height: 0,
      ),
      itemBuilder: (context, index) {
        final item = provider.trainerHorses[index];

        return GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => HorsePdfViewerScreens(
                  horseName: item.horseName,
                  itemId: item.itemId,
                ),
              ),
            );
          },
          child: HorseListItem(
            images: item.horsePic,
            name: item.horseName,
            type: item.gender,
            status: item.status,
          ),
        );
      },
    );
  }

  Widget _buildRacingTab(TrainningProvider provider) {
    if (provider.isRacesLoading) return const HorseListShimmer();

    if (provider.racesError != null && provider.trainerRaces.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(provider.racesError!),
            ElevatedButton(
              onPressed: _onRefresh,
              child: const Text('Retry'),
            )
          ],
        ),
      );
    }

    if (provider.trainerRaces.isEmpty) {
      return Center(
        child: buildsText(
          title: 'No racing victories found',
          size: 14.sp,
          color: Colors.grey,
          fontWeight: FontWeight.w400,
        ),
      );
    }

    return ListView.builder(
      padding: EdgeInsets.symmetric(vertical: 3.w, horizontal: 2.w),
      itemCount: provider.trainerRaces.length,
      itemBuilder: (context, index) {
        final item = provider.trainerRaces[index];
        return GestureDetector(
          onTap: () {
            showDialog(
              context: context,
              builder: (context) => RaceDetailsDialog(race: item),
            );
          },
          child: _raceCard(item, index),
        );
      },
    );
  }

  Widget _raceCard(TrainerRaceListItem race, int index) {
    return Container(
      margin: EdgeInsets.only(bottom: 10.h),
      padding: EdgeInsets.all(10.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14.r),
        boxShadow: const [
          BoxShadow(
            blurRadius: 4,
            color: Colors.black12,
          )
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 30.r,
            backgroundColor: Colors.grey.shade400,
            child: CircleAvatar(
              radius: 28.r,
              backgroundColor: Colors.grey.shade200,
              backgroundImage: race.horsePic.isNotEmpty
                  ? NetworkImage(
                      Uri.parse(
                              'https://aws.radiusstables.com/Uploads/Horse/horsepic/${race.horsePic}'
                                  .replaceAll('//images', '/images'))
                          .toString(),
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
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      race.horseName,
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    race.position.toLowerCase() == 'gold' ||
                            race.positionFinished == '1st' ||
                            index == 0
                        ? Image.asset(
                            'assets/images/gold.png',
                            height: 28.h,
                            width: 28.w,
                          )
                        : race.positionFinished == '2nd'
                            ? Image.asset(
                                'assets/images/silver.png',
                                height: 28.h,
                                width: 28.w,
                              )
                            : SizedBox()
                  ],
                ),
                SizedBox(height: 6.h),
                Row(
                  children: [
                    Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
                      decoration: BoxDecoration(
                        color: Colors.orange,
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                      child: Text(
                        race.trackSurface.trim(),
                        style: TextStyle(color: Colors.white, fontSize: 12.sp),
                      ),
                    ),
                    SizedBox(width: 10.w),
                    Icon(Icons.location_on, size: 16.sp, color: Colors.grey),
                    Expanded(
                      child: Text(
                        race.raceLocation.trim(),
                        style: TextStyle(
                            fontSize: 13.sp, overflow: TextOverflow.ellipsis),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),

          /// MEDAL ICON
        ],
      ),
    );
  }
}
