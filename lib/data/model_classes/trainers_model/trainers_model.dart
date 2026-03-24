class HorseEmployeeResponseModel {
  final String listedInfo;
  final String totalRecords;
  final String output;
  final List<HorseEmployeeItem> employees;

  HorseEmployeeResponseModel({
    required this.listedInfo,
    required this.totalRecords,
    required this.output,
    required this.employees,
  });

  factory HorseEmployeeResponseModel.fromJson(List<dynamic> json) {
    if (json.isEmpty) {
      return HorseEmployeeResponseModel(
        listedInfo: '',
        totalRecords: '',
        output: '',
        employees: [],
      );
    }

    return HorseEmployeeResponseModel(
      listedInfo: json.first['listedInfo'] ?? '',
      totalRecords: json.first['totalrecords'] ?? '',
      output: json.first['output'] ?? '',
      employees: json
          .map((e) => HorseEmployeeItem.fromJson(e))
          .toList(),
    );
  }
}

class HorseEmployeeItem {
  final String itemId;
  final String empId;
  final String employeeName;
  final String costCenter;
  final String horseCount;
  final String staffPic;
  final String location;

  HorseEmployeeItem({
    required this.itemId,
    required this.empId,
    required this.employeeName,
    required this.costCenter,
    required this.horseCount,
    required this.staffPic,
    required this.location,
  });

  factory HorseEmployeeItem.fromJson(Map<String, dynamic> json) {
    return HorseEmployeeItem(
      itemId: json['itemid'] ?? '',
      empId: json['empid'] ?? '',
      employeeName: json['employeeName'] ?? '',
      costCenter: json['costcenter'] ?? '',
      horseCount: json['horseCount'] ?? '',
      staffPic: json['staffPic'] ?? '',
      location: json['location'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'itemid': itemId,
      'empid': empId,
      'employeeName': employeeName,
      'costcenter': costCenter,
      'horseCount': horseCount,
      'staffPic': staffPic,
      'location': location,
    };
  }
}