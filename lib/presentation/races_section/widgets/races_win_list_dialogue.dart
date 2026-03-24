import 'package:alwathba_ios_app/data/model_classes/races_model/race_list_horse_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RacesWinListDialogue extends StatelessWidget {
  final RaceListHorseModel race;

  const RacesWinListDialogue({super.key, required this.race});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        width: 340.w,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            /// HEADER
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: 18.h, horizontal: 10.w),
              decoration: BoxDecoration(
                color: const Color(0xFFE9EDF0),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20.r),
                  topRight: Radius.circular(20.r),
                ),
              ),
              child: Center(
                child: Text(
                  race.horseName.isNotEmpty ? race.horseName : "Race Details",
                  style: TextStyle(
                    fontSize: 22.sp,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF7B4B36),
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),

            if (race.raceName.isNotEmpty) _row("Race Name", race.raceName),
            if (race.raceName.isNotEmpty) _divider(),

            if (race.docDate.isNotEmpty) _row("Racing Date", race.docDate),
            if (race.docDate.isNotEmpty) _divider(),

            if (race.raceType.isNotEmpty) _row("Racing Type", race.raceType),
            if (race.raceType.isNotEmpty) _divider(),

            if (race.raceTrackLocation.isNotEmpty)
              _row("Location", race.raceTrackLocation),
            if (race.raceTrackLocation.isNotEmpty) _divider(),

            if (race.surface.isNotEmpty)
              _row("Track Surface", race.surface),
            if (race.surface.isNotEmpty) _divider(),

            if (race.raceDistance.isNotEmpty)
              _row("Distance", race.raceDistance),

            if (race.positionFinished.isNotEmpty &&
                race.positionFinished != 'null') ...[
              _divider(),
              _row("Position", race.positionFinished),
            ],

            if (race.jockeyName.isNotEmpty && race.jockeyName != 'null') ...[
              _divider(),
              _row("Jockey", race.jockeyName),
            ],

            SizedBox(height: 12.h)
          ],
        ),
      ),
    );
  }

  Widget _row(String title, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
      child: Row(
        children: [
          Expanded(
            child: Text(
              "$title : $value",
              style: TextStyle(
                fontSize: 16.sp,
                color: Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _divider() {
    return Divider(
      height: 1,
      thickness: 1,
      color: Colors.grey.shade300,
    );
  }
}
