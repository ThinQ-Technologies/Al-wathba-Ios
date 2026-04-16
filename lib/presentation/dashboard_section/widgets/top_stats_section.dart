import 'package:alwathba_ios_app/core/routes/route_names.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'gradient_stat_card.dart';

class TopStatsSection extends StatelessWidget {
  final int horses;
  final int horsesUae;
  final int horsesFrance;

  final int broodmares;
  final int broodmaresUae;
  final int broodmaresFrance;

  final int studStallions;
  final int studStallionsUae;
  final int studStallionsFrance;

  final int training;
  final int trainingUae;
  final int trainingFrance;

  final int foaled;
  final int foaledUae;
  final int foaledFrance;

  final int semenStock;
  final int semenStockUae;
  final int semenStockFrance;

  const TopStatsSection({
    super.key,
    required this.horses,
    required this.horsesUae,
    required this.horsesFrance,
    required this.broodmares,
    required this.broodmaresUae,
    required this.broodmaresFrance,
    required this.studStallions,
    required this.studStallionsUae,
    required this.studStallionsFrance,
    required this.training,
    required this.trainingUae,
    required this.trainingFrance,
    required this.foaled,
    required this.foaledUae,
    required this.foaledFrance,
    required this.semenStock,
    required this.semenStockUae,
    required this.semenStockFrance,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        /// HORSES (full width)
        GestureDetector(
          onTap: () {
            context.pushNamed(AlwathbaRouteNames.horseListScreen);
          },
          child: GradientStatCard(
            title: 'Horses',
            total: horses,
            uaeCount: horsesUae,
            franceCount: horsesFrance,
            gradient: const [
              Color(0xff099db1),
              //  Color(0xff6DB7F2)
              Color(0xff83f587)
            ],
          ),
        ),

        SizedBox(height: 12.h),

        Row(
          children: [
            Expanded(
              child: GestureDetector(
                onTap: () {
                  context.pushNamed(AlwathbaRouteNames.broodmaresListScreen);
                },
                child: GradientStatCard(
                  title: 'Broodmares',
                  total: broodmares,
                  uaeCount: broodmaresUae,
                  franceCount: broodmaresFrance,
                  gradient: const [
                    // Color(0xffA44AFF) old one,
                    /*  Color(0xffeb30db),
                    Color(0xffD9A7FF), */
                    Color(0xffFFD194), Color(0xffFFB347)
                  ],
                ),
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: GestureDetector(
                onTap: () {
                  context.pushNamed(AlwathbaRouteNames.studStallionListScreen);
                },
                child: GradientStatCard(
                  title: 'Stud Stallions',
                  total: studStallions,
                  uaeCount: studStallionsUae,
                  franceCount: studStallionsFrance,
                  gradient: const [
                    /*  Color(0xffFFD194), Color(0xffFFB347) */
                    Color(0xffA7D7F9),
                    //  Color(0xff6DB7F2)
                    Color(0xff2397f3)
                  ],
                ),
              ),
            ),
          ],
        ),

        SizedBox(height: 12.h),

        Row(
          children: [
            Expanded(
              child: GestureDetector(
                onTap: () {
                  context.pushNamed(AlwathbaRouteNames.traingScreen);
                },
                child: GradientStatCard(
                  title: 'Training',
                  total: training,
                  uaeCount: trainingUae,
                  franceCount: trainingFrance,
                  gradient: const [
                    /*     Color(0xffFFB3A7), Color(0xffFF6F61) */
                    Color(0xffD9A7FF),
                    //  Color(0xffA44AFF)
                    Color(0xff9e2ab1)
                  ],
                ),
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: GestureDetector(
                onTap: () {
                  context.pushNamed(AlwathbaRouteNames.foaledScreen);
                },
                child: GradientStatCard(
                  title: 'Foaled',
                  total: foaled,
                  uaeCount: foaledUae,
                  franceCount: foaledFrance,
                  gradient: const [
                    /*  Color(0xffD9A7FF),
                    //  Color(0xffA44AFF)
                    Color(0xff9e2ab1) */
                    Color(0xffFFB3A7),
                    Color(0xffFF6F61)
                  ],
                ),
              ),
            ),
          ],
        ),

        SizedBox(height: 12.h),

        GestureDetector(
          onTap: () {
            context.pushNamed(AlwathbaRouteNames.semenStockScreen);
          },
          child: GradientStatCard(
            title: 'Semen Stock',
            total: semenStock,
            uaeCount: semenStockUae,
            franceCount: semenStockFrance,
            gradient: const [Color(0xffB2E8EF), Color(0xff00BCD4)],
          ),
        ),
      ],
    );
  }
}
