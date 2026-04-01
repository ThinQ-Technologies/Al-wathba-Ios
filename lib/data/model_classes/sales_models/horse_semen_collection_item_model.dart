class HorseSemenCollectionItemModel {
  final String listedInfo;
  final String totalRecordsText;
  final String itemId;
  final String horseName;
  final String docDate;
  final String season;
  final String status;
  final String horsePic;

  const HorseSemenCollectionItemModel({
    required this.listedInfo,
    required this.totalRecordsText,
    required this.itemId,
    required this.horseName,
    required this.docDate,
    required this.season,
    required this.status,
    required this.horsePic,
  });

  factory HorseSemenCollectionItemModel.fromJson(Map<String, dynamic> json) {
    return HorseSemenCollectionItemModel(
      listedInfo: (json['listedInfo'] ?? '').toString(),
      totalRecordsText: (json['totalrecords'] ?? '').toString(),
      itemId: (json['itemid'] ?? '').toString(),
      horseName: (json['horseName'] ?? '').toString(),
      docDate: (json['docdate'] ?? '').toString(),
      // In your API response, `gender` already contains "Season: 2026"
      season: (json['gender'] ?? '').toString(),
      status: (json['status'] ?? '').toString(),
      horsePic: (json['horsePic'] ?? '').toString(),
    );
  }
}

