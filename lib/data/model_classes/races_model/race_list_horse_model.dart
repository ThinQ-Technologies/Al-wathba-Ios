class RaceListHorseResponseGroup {
  final String listedInfo;
  final String totalRecordsText;
  final String output;
  final List<RaceListHorseModel> items;

  const RaceListHorseResponseGroup({
    required this.listedInfo,
    required this.totalRecordsText,
    required this.output,
    required this.items,
  });

  factory RaceListHorseResponseGroup.fromJson(Map<String, dynamic> json) {
    final rawItems = json['output'];
    final list = <RaceListHorseModel>[];

    if (rawItems is List) {
      for (final e in rawItems) {
        if (e is Map<String, dynamic>) {
          list.add(
            RaceListHorseModel.fromJson(
              e,
              listedInfo: (json['listedInfo'] ?? '').toString(),
              totalRecordsText: (json['totalrecords'] ?? '').toString(),
            ),
          );
        } else if (e is Map) {
          list.add(
            RaceListHorseModel.fromJson(
              e.cast<String, dynamic>(),
              listedInfo: (json['listedInfo'] ?? '').toString(),
              totalRecordsText: (json['totalrecords'] ?? '').toString(),
            ),
          );
        }
      }
    }

    return RaceListHorseResponseGroup(
      listedInfo: (json['listedInfo'] ?? '').toString(),
      totalRecordsText: (json['totalrecords'] ?? '').toString(),
      output: (json['output'] ?? '').toString(),
      items: list,
    );
  }
}

class RaceListHorseModel {
  final String listedInfo;
  final String totalRecordsText;
  final String id;
  final String raceName;
  final String docDate;
  final String raceType;
  final String raceTrackLocation;
  final String raceDistance;
  final String surface;
  final String trackColor;
  final String horseNo;
  final String horseName;
  final String trainerName;
  final String jockeyName;
  final String positionFinished;
  final String horsePic;
  final String position;

  // Backward-compatible aliases used by existing UI
  String get location => raceTrackLocation;

  const RaceListHorseModel({
    required this.listedInfo,
    required this.totalRecordsText,
    required this.id,
    required this.raceName,
    required this.docDate,
    required this.raceType,
    required this.raceTrackLocation,
    required this.raceDistance,
    required this.surface,
    required this.trackColor,
    required this.horseNo,
    required this.horseName,
    required this.trainerName,
    required this.jockeyName,
    required this.positionFinished,
    required this.horsePic,
    required this.position,
  });

  factory RaceListHorseModel.fromJson(
    Map<String, dynamic> json, {
    required String listedInfo,
    required String totalRecordsText,
  }) {
    return RaceListHorseModel(
      listedInfo: listedInfo,
      totalRecordsText: totalRecordsText,
      id: (json['id'] ?? '').toString(),
      raceName: (json['race_name'] ?? '').toString(),
      docDate: (json['docdate'] ?? '').toString(),
      raceType: (json['race_type'] ?? '').toString(),
      raceTrackLocation: (json['race_tractlocation'] ?? '').toString(),
      raceDistance: (json['race_distance'] ?? '').toString(),
      surface: (json['track_surface'] ?? '').toString().trim(),
      trackColor: (json['trackColor'] ?? '').toString(),
      horseNo: (json['horse_no'] ?? '').toString(),
      horseName: (json['horseName'] ?? '').toString(),
      trainerName: (json['trainerName'] ?? '').toString(),
      jockeyName: (json['jockeyName'] ?? '').toString(),
      positionFinished: (json['position_finished'] ?? '').toString(),
      horsePic: (json['horsePic'] ?? '').toString(),
      position: (json['position'] ?? '').toString(),
    );
  }
}
