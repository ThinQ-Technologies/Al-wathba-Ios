class RaceModel {
  final String listedInfo;
  final String totalRecordsText;
  final String output;
  final String itemId;
  final String raceName;
  final String date;
  final String time;
  final String trackType;
  final String location;
  final String distance;
  final String horseCount;
  final String gold;
  final String silver;
  final String bronze;

  const RaceModel({
    required this.listedInfo,
    required this.totalRecordsText,
    required this.output,
    required this.itemId,
    required this.raceName,
    required this.date,
    required this.time,
    required this.trackType,
    required this.location,
    required this.distance,
    required this.horseCount,
    required this.gold,
    required this.silver,
    required this.bronze,
  });

  factory RaceModel.fromJson(Map<String, dynamic> json) {
    return RaceModel(
      listedInfo: (json['listedInfo'] ?? '').toString(),
      totalRecordsText: (json['totalrecords'] ?? '').toString(),
      output: (json['output'] ?? '').toString(),
      itemId: (json['itemid'] ?? '').toString(),
      raceName: (json['raceName'] ?? '').toString(),
      date: (json['docdate'] ?? '').toString(),
      time: (json['time'] ?? '').toString(),
      trackType: (json['surface'] ?? '').toString(),
      location: (json['location'] ?? '').toString(),
      distance: (json['distance'] ?? '').toString(),
      horseCount: (json['horses'] ?? '').toString(),
      gold: (json['first'] ?? '0').toString(),
      silver: (json['second'] ?? '0').toString(),
      bronze: (json['third'] ?? '0').toString(),
    );
  }
}

