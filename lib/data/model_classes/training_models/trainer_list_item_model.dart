class TrainerListItem {
  final String listedInfo;
  final String totalRecordsText;
  final String output;
  final String itemId;
  final String empId;
  final String employeeName;
  final String costCenter;
  final String horseCount;
  final String staffPic;
  final String location;

  const TrainerListItem({
    required this.listedInfo,
    required this.totalRecordsText,
    required this.output,
    required this.itemId,
    required this.empId,
    required this.employeeName,
    required this.costCenter,
    required this.horseCount,
    required this.staffPic,
    required this.location,
  });

  factory TrainerListItem.fromJson(Map<String, dynamic> json) {
    return TrainerListItem(
      listedInfo: (json['listedInfo'] ?? '').toString(),
      totalRecordsText: (json['totalrecords'] ?? '').toString(),
      output: (json['output'] ?? '').toString(),
      itemId: (json['itemid'] ?? '').toString(),
      empId: (json['empid'] ?? '').toString(),
      employeeName: (json['employeeName'] ?? '').toString(),
      costCenter: (json['costcenter'] ?? '').toString(),
      horseCount: (json['horseCount'] ?? '').toString(),
      staffPic: (json['staffPic'] ?? '').toString(),
      location: (json['location'] ?? '').toString(),
    );
  }
}

