class TrainerRaceListItem {
  final String id;
  final String raceName;
  final String docDate;
  final String raceType;
  final String raceLocation;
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
  final String gender;
  final String status;

  const TrainerRaceListItem({
    required this.id,
    required this.raceName,
    required this.docDate,
    required this.raceType,
    required this.raceLocation,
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
    required this.gender,
    required this.status,
  });

  factory TrainerRaceListItem.fromJson(Map<String, dynamic> json) {
    return TrainerRaceListItem(
      id: (json['id'] ?? '').toString(),
      raceName: (json['race_name'] ?? '').toString(),
      docDate: (json['docdate'] ?? '').toString(),
      raceType: (json['race_type'] ?? '').toString(),
      raceLocation: (json['race_tractlocation'] ?? '').toString(),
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
      gender: (json['gender'] ?? '').toString(),
      status: (json['status'] ?? '').toString(),
    );
  }
}
