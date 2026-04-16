import 'package:alwathba_ios_app/core/routes/route_names.dart';
import 'package:alwathba_ios_app/core/utils/custom_text.dart';
import 'package:alwathba_ios_app/core/utils/spacing.dart';
import 'package:alwathba_ios_app/core/utils/extensions.dart';
import 'package:alwathba_ios_app/presentation/dashboard_section/provider/dashboard_provider.dart';
import 'package:alwathba_ios_app/presentation/dashboard_section/widgets/breeding_donut_chart.dart';
import 'package:alwathba_ios_app/presentation/dashboard_section/widgets/dashboard_shimmer_widgets.dart';
import 'package:alwathba_ios_app/presentation/dashboard_section/widgets/divider_widget.dart';
import 'package:alwathba_ios_app/presentation/dashboard_section/widgets/top_stats_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../widgets/sticky_header.dart';
import '../widgets/stat_card.dart';
import '../widgets/section_title.dart';
import '../widgets/race_card.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

late Future _future;

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  void initState() {
    super.initState();
    _future = context.read<DashboardProvider>().getHomeData();
  }

  Future<void> _onRefresh() async {
    setState(() {
      _future = context.read<DashboardProvider>().getHomeData();
    });
    await _future;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const StickyHeaderWidget(),
            Expanded(
              child: FutureBuilder(
                future: _future,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return DashboardShimmer();
                  }

                  if (snapshot.hasError) {
                    return const Center(child: Text('Something went wrong'));
                  }

                  return RefreshIndicator(
                    onRefresh: _onRefresh,
                    displacement: 20,
                    edgeOffset: 0,
                    child: Consumer<DashboardProvider>(
                      builder: (context, data, _) {
                        if (data.dashboard == null) {
                          return const Center(child: Text('No data'));
                        }

                        return ListView(
                          physics: const AlwaysScrollableScrollPhysics(
                            parent: BouncingScrollPhysics(), // iOS feel
                          ),
                          padding: EdgeInsets.only(
                            left: 13.w,
                            right: 13.w,
                            top: 7.h,
                            bottom: 20.h + MediaQuery.of(context).padding.bottom,
                          ),
                          children: [
                            TopStatsSection(
                              horses:
                                  data.dashboard?.topData[0].totalHorses ?? 0,
                              horsesUae:
                                  data.dashboard?.topData[0].uaeHorses ?? 0,
                              horsesFrance:
                                  data.dashboard?.topData[0].franceHorses ?? 0,
                              broodmares:
                                  data.dashboard?.topData[0].totalBroods ?? 0,
                              broodmaresUae:
                                  data.dashboard?.topData[0].uaeBroods ?? 0,
                              broodmaresFrance:
                                  data.dashboard?.topData[0].franceBroods ?? 0,
                              studStallions:
                                  data.dashboard?.topData[0].totalStud ?? 0,
                              studStallionsUae:
                                  data.dashboard?.topData[0].uaeStud ?? 0,
                              studStallionsFrance:
                                  data.dashboard?.topData[0].franceStud ?? 0,
                              training:
                                  data.dashboard?.topData[0].totalTrainers ?? 0,
                              trainingUae:
                                  data.dashboard?.topData[0].uaeTrainers ?? 0,
                              trainingFrance:
                                  data.dashboard?.topData[0].franceTrainers ??
                                      0,
                              foaled:
                                  data.dashboard?.topData[0].totalFoaled ?? 0,
                              foaledUae:
                                  data.dashboard?.topData[0].uaeFoaled ?? 0,
                              foaledFrance:
                                  data.dashboard?.topData[0].franceFoaled ?? 0,
                              semenStock:
                                  data.dashboard?.topData[0].totalSemen ?? 0,
                              semenStockUae:
                                  data.dashboard?.topData[0].uaeSemen ?? 0,
                              semenStockFrance:
                                  data.dashboard?.topData[0].franceSemen ?? 0,
                            ),
                            SizedBox(height: 25.h),
                            DividerWidget(),
                            SizedBox(height: 5.h),
                            SectionTitle(
                              title:
                                  'RACES - ${data.dashboard?.breedYear ?? 0}',
                            ),
                            Spacing.heightB(5),
                            GestureDetector(
                              onTap: () {
                                context.pushNamed(
                                    AlwathbaRouteNames.racesScreen,
                                    extra: 'RACE_FLAT');
                              },
                              child: RaceCard(
                                title: 'FLAT RACE',
                                totalRace:
                                    data.dashboard?.topData[0].totalFlatRace ??
                                        0,
                                winners:
                                    data.dashboard?.topData[0].flatWinners ?? 0,
                                france:
                                    data.dashboard?.topData[0].flatRaceFrance ??
                                        0,
                                uae:
                                    data.dashboard?.topData[0].flatRaceUAE ?? 0,
                              ),
                            ),
                            Spacing.heightB(5),
                            GestureDetector(
                              onTap: () => context.pushNamed(
                                  AlwathbaRouteNames.racesScreen,
                                  extra: 'RACE_ENDURANCE'),
                              child: RaceCard(
                                title: 'ENDURANCE RACE',
                                totalRace:
                                    data.dashboard?.topData[0].totalEndurance ??
                                        0,
                                winners: data.dashboard?.topData[0]
                                        .enduranceWinners ??
                                    0,
                                france: data.dashboard?.topData[0]
                                        .enduranceFrance ??
                                    0,
                                uae: data.dashboard?.topData[0].enduranceUAE ??
                                    0,
                              ),
                            ),
                            SizedBox(height: 25.h),
                            DividerWidget(),
                            SizedBox(height: 5.h),
                            SectionTitle(
                              title:
                                  'SEMEN MANAGEMENT - ${data.dashboard?.semmenYear ?? 0}',
                            ),
                            Flex(
                              direction: Axis.horizontal,
                              spacing: 13.w,
                              children: [
                                Expanded(
                                  flex: 1,
                                  child: GestureDetector(
                                    onTap: () {
                                      context.pushNamed(AlwathbaRouteNames
                                          .semenCollectionScreen);
                                    },
                                    child: StatCard(
                                        title: '',
                                        value:
                                            '${data.dashboard?.semenCollection ?? 0}'.withCommas,
                                        color: Color(0xffF1E39B)),
                                  ),
                                ),
                                Expanded(
                                  flex: 1,
                                  child: GestureDetector(
                                    onTap: () {
                                      context.pushNamed(
                                          AlwathbaRouteNames.semenSalesScreen);
                                    },
                                    child: StatCard(
                                        title: '',
                                        value:
                                            '${data.dashboard?.semenSale ?? 0}'.withCommas,
                                        color: Color(0xffE4C9F5)),
                                  ),
                                ),
                                Expanded(
                                  flex: 1,
                                  child: GestureDetector(
                                    onTap: () {
                                      context.pushNamed(AlwathbaRouteNames
                                          .semenPurchaseScreen);
                                    },
                                    child: StatCard(
                                        title: '',
                                        value:
                                            '${data.dashboard?.semenPurchase ?? 0}'.withCommas,
                                        color: Color(0xffF1D3B3)),
                                  ),
                                ),
                                Expanded(
                                  flex: 1,
                                  child: GestureDetector(
                                    onTap: () {
                                      context.pushNamed(AlwathbaRouteNames
                                          .semenTransferScreen);
                                    },
                                    child: StatCard(
                                        title: '',
                                        value:
                                            '${data.dashboard?.semenTransfer ?? 0}'.withCommas,
                                        color: Color(0xffCFE9FA)),
                                  ),
                                ),
                              ],
                            ),
                            Spacing.heightB(10),
                            Flex(
                              direction: Axis.horizontal,
                              spacing: 5.w,
                              children: [
                                Expanded(
                                    flex: 1,
                                    child: buildsText(
                                        title: "COLLECTION", size: 12.sp)),
                                Expanded(
                                    flex: 1,
                                    child:
                                        buildsText(title: "SALE", size: 12.sp)),
                                Expanded(
                                    flex: 1,
                                    child: buildsText(
                                        title: "PURCHASE", size: 12.sp)),
                                Expanded(
                                    flex: 1,
                                    child: buildsText(
                                        title: "TRANSFER", size: 12.sp))
                              ],
                            ),
                            SizedBox(height: 25.h),
                            DividerWidget(),
                            SizedBox(height: 5.h),
                            Spacing.heightB(10),
                            SectionTitle(
                                title:
                                    'BREEDING PROGRAM - ${data.dashboard?.breedYear ?? 0}'),
                            BreedingDonutChart(data: data.dashboard!),
                            const SizedBox(height: 40),
                          ],
                        );
                      },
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
