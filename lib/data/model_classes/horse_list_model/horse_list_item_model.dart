class HorseListItemModel {
  final String listedInfo;
  final String totalRecordsText;
  final String output;
  final String itemId;
  final String horseName;
  final String docDate;
  final String gender;
  final String status;
  final String horsePic;

  const HorseListItemModel({
    required this.listedInfo,
    required this.totalRecordsText,
    required this.output,
    required this.itemId,
    required this.horseName,
    required this.docDate,
    required this.gender,
    required this.status,
    required this.horsePic,
  });

  factory HorseListItemModel.fromJson(Map<String, dynamic> json) {
    return HorseListItemModel(
      listedInfo: (json['listedInfo'] ?? '').toString(),
      totalRecordsText: (json['totalrecords'] ?? '').toString(),
      output: (json['output'] ?? '').toString(),
      itemId: (json['itemid'] ?? '').toString(),
      horseName: (json['horseName'] ?? '').toString(),
      docDate: (json['docdate'] ?? '').toString(),
      gender: (json['gender'] ?? '').toString(),
      status: (json['status'] ?? '').toString(),
      horsePic: (json['horsePic'] ?? '').toString(),
    );
  }
}
