class SemenManagementItemModel {
  final String listedInfo;
  final String totalRecordsText;

  // Fields from racingList.php response
  final String id;
  final String raceName;
  final String docdate;
  final String raceType;
  final String raceTractlocation;
  final String raceDistance;
  final String trackSurface;
  final String trackColor;
  final String horseNo;
  final String horseName;
  final String trainerName;
  final String jockeyName;
  final String positionFinished;
  final String horsePic;
  final String position;

  const SemenManagementItemModel({
    required this.listedInfo,
    required this.totalRecordsText,
    required this.id,
    required this.raceName,
    required this.docdate,
    required this.raceType,
    required this.raceTractlocation,
    required this.raceDistance,
    required this.trackSurface,
    required this.trackColor,
    required this.horseNo,
    required this.horseName,
    required this.trainerName,
    required this.jockeyName,
    required this.positionFinished,
    required this.horsePic,
    required this.position,
  });

  factory SemenManagementItemModel.fromJson(Map<String, dynamic> json) {
    return SemenManagementItemModel(
      listedInfo: (json['listedInfo'] ?? '').toString(),
      totalRecordsText: (json['totalrecords'] ?? '').toString(),
      id: (json['id'] ?? '').toString(),
      raceName: (json['race_name'] ?? '').toString(),
      docdate: (json['docdate'] ?? '').toString(),
      raceType: (json['race_type'] ?? '').toString(),
      raceTractlocation: (json['race_tractlocation'] ?? '').toString(),
      raceDistance: (json['race_distance'] ?? '').toString(),
      trackSurface: (json['track_surface'] ?? '').toString(),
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
