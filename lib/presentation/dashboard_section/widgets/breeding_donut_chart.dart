import 'package:alwathba_ios_app/core/constants/app_colors.dart';
import 'package:alwathba_ios_app/data/model_classes/dashboard_model/dashboard_model.dart';
import 'package:alwathba_ios_app/core/routes/route_names.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class BreedingDonutChart extends StatefulWidget {
  const BreedingDonutChart({super.key, required this.data});
  final DashboardResponse data;

  @override
  State<BreedingDonutChart> createState() => _BreedingDonutChartState();
}

class _BreedingDonutChartState extends State<BreedingDonutChart>
    with AutomaticKeepAliveClientMixin {
  late List<BreedingData> chartData;
  bool _hasAnimated = false;
  int _previousTotal = 0;
  List<String> code = [];
  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    _prepareChartData();
    _previousTotal = widget.data.breedTotal ?? 0;
  }

  @override
  void didUpdateWidget(covariant BreedingDonutChart oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.data.breedTotal != widget.data.breedTotal) {
      _hasAnimated = false;
      _prepareChartData();
    }
  }

  void _prepareChartData() {
    List<int> counts = widget.data.breedingMethod.map((item) {
      return int.tryParse(item.count ?? '0') ?? 0;
    }).toList();

    code = widget.data.breedingMethod
        .map(
          (e) => e.colorKey ?? "",
        )
        .toList();

    chartData = [
      BreedingData(
          widget.data.embryo ?? "", counts[0], const Color(0xffF26B6B)),
      BreedingData(
          widget.data.natural ?? "", counts[1], const Color(0xff4CD7A5)),
      BreedingData(
          widget.data.artificial ?? "", counts[2], const Color(0xff4A90E2)),
    ];
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    final int total = widget.data.breedTotal ?? 0;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.buttonColor, width: 1.2),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 6.r),
        ],
      ),
      child: Row(
        children: [
          SizedBox(
            width: 165.w,
            height: 180.w,
            child: Stack(
              alignment: Alignment.center,
              children: [
                SfCircularChart(
                  margin: EdgeInsets.zero,
                  series: <CircularSeries>[
                    DoughnutSeries<BreedingData, String>(
                      dataSource: chartData,
                      xValueMapper: (d, _) => d.title,
                      yValueMapper: (d, _) => d.value,
                      pointColorMapper: (d, _) => d.color,
                      innerRadius: '55%',
                      strokeWidth: 4,
                      strokeColor: Colors.white,
                      explode: true,
                      explodeIndex: -1,
                      explodeOffset: '8%',
                      explodeGesture: ActivationMode.singleTap,
                      radius: '85%',

                      /// 🔥 KEY LINE
                      animationDuration: _hasAnimated ? 0 : 900,

                      dataLabelSettings: const DataLabelSettings(
                        isVisible: true,
                        labelPosition: ChartDataLabelPosition.inside,
                        textStyle: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Total Count',
                      style: TextStyle(fontSize: 11.sp, color: Colors.grey),
                    ),
                    Text(
                      '$total',
                      style: TextStyle(
                        fontSize: 22.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                CircleAvatar(
                  radius: 60.w,
                  backgroundColor: Colors.white.withOpacity(0.3),
                ),
              ],
            ),
          ),
          SizedBox(width: 1.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: chartData.map((e) {
                return Padding(
                  padding: EdgeInsets.symmetric(vertical: 3.h),
                  child: GestureDetector(
                    onTap: () {
                      if (e.title.contains('Embryo')) {
                        context
                            .pushNamed(AlwathbaRouteNames.embryoTransferScreen);
                      } else if (e.title.contains('Natural')) {
                        context.pushNamed(
                            AlwathbaRouteNames.naturalCoveringScreen);
                      } else if (e.title.contains('Artificial')) {
                        context.pushNamed(
                            AlwathbaRouteNames.artificialInseminationScreen);
                      }
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          width: 16.w,
                          height: 16.w,
                          decoration: BoxDecoration(
                            color: e.title.contains('Natural Covering')
                                ? Color(0xff4A90E2)
                                : e.title.contains('Artificial Insemination')
                                    ? Color(0xff4CD7A5)
                                    : e.color,
                            shape: BoxShape.circle,
                          ),
                        ),
                        SizedBox(width: 4.w),
                        Expanded(
                          child: Text(
                            e.title,
                            style: TextStyle(fontSize: 11.sp),
                            // overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (!_hasAnimated) {
      Future.microtask(() {
        if (mounted) {
          setState(() {
            _hasAnimated = true;
          });
        }
      });
    }
  }
}

class BreedingData {
  final String title;
  final int value;
  final Color color;

  BreedingData(this.title, this.value, this.color);
}
