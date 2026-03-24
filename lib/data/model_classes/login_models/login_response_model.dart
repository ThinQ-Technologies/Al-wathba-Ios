class LoginResponse {
  final List<LoginDetails> loginDetails;

  LoginResponse({required this.loginDetails});

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    final list = (json['logindetails'] as List<dynamic>? ?? [])
        .map((e) => LoginDetails.fromJson(e as Map<String, dynamic>))
        .toList();

    return LoginResponse(loginDetails: list);
  }
}

class LoginDetails {
  final String login;
  final String userId;
  final String roleCode;
  final String staffName;
  final String staffCode;
  final String? staffPhoto;
  final String todayDate;
  final String dateValue;
  final String companyCode;
  final String userGroup;
  final String? moveInMenu;
  final String alertCount;
  final String roleInfo;
  final int imagePickerCompress;
  final int imagePickerMaxW;
  final int imagePickerMaxH;
  final String appUpdate;
  final String? appUpdateClose;
  final String? appUpdateTitle;
  final String? appUpdateMessage;
  final String? appUpdateButton;
  final String? appUpdateLink;

  LoginDetails({
    required this.login,
    required this.userId,
    required this.roleCode,
    required this.staffName,
    required this.staffCode,
    this.staffPhoto,
    required this.todayDate,
    required this.dateValue,
    required this.companyCode,
    required this.userGroup,
    this.moveInMenu,
    required this.alertCount,
    required this.roleInfo,
    required this.imagePickerCompress,
    required this.imagePickerMaxW,
    required this.imagePickerMaxH,
    required this.appUpdate,
    this.appUpdateClose,
    this.appUpdateTitle,
    this.appUpdateMessage,
    this.appUpdateButton,
    this.appUpdateLink,
  });

  factory LoginDetails.fromJson(Map<String, dynamic> json) {
    int _parseInt(dynamic val) {
      if (val is int) return val;
      if (val is String) return int.tryParse(val) ?? 0;
      return 0;
    }

    return LoginDetails(
      login: json['LOGIN']?.toString() ?? '',
      userId: json['userid']?.toString() ?? '',
      roleCode: json['rolecode']?.toString() ?? '',
      staffName: json['staffname']?.toString() ?? '',
      staffCode: json['staffcode']?.toString() ?? '',
      staffPhoto: json['staffphoto']?.toString(),
      todayDate: json['todaydate']?.toString() ?? '',
      dateValue: json['dateValue']?.toString() ?? '',
      companyCode: json['companycode']?.toString() ?? '',
      userGroup: json['usergroup']?.toString() ?? '',
      moveInMenu: json['moveinmenu']?.toString(),
      alertCount: json['alertcount']?.toString() ?? '0',
      roleInfo: json['roleinfo']?.toString() ?? '',
      imagePickerCompress: _parseInt(json['imagePickerCompress']),
      imagePickerMaxW: _parseInt(json['imagePickerMaxW']),
      imagePickerMaxH: _parseInt(json['imagePickerMaxH']),
      appUpdate: json['appUpdate']?.toString() ?? 'NO',
      appUpdateClose: json['appUpdateClose']?.toString(),
      appUpdateTitle: json['appUpdateTitle']?.toString(),
      appUpdateMessage: json['appUpdateMessage']?.toString(),
      appUpdateButton: json['appUpdateButton']?.toString(),
      appUpdateLink: json['appUpdateLink']?.toString(),
    );
  }
}