import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:alwathba_ios_app/core/api_services/dio_api_helper.dart';
import 'package:alwathba_ios_app/data/model_classes/login_models/login_response_model.dart';
import 'package:flutter/material.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:package_info_plus/package_info_plus.dart';

class LoginProvider extends ChangeNotifier {
  final DioApiHelper api;

  LoginProvider(this.api);

  LoginDetails? user;

  bool isLoading = false;
  bool isSuccess = false;
  String? errorMessage;

  var staffName;
  var staffRole;

  FlutterSecureStorage storage = FlutterSecureStorage();
  savingLogin(String saved, String staffName, String role, String staffId,
      String userGroup, String roleCode) async {
    await storage.write(key: "login", value: saved);
    await storage.write(key: "staffName", value: staffName);
    await storage.write(key: "staffRole", value: role);
    await storage.write(key: "staffId", value: staffId);
    await storage.write(key: "rolecode", value: roleCode);
    await storage.write(key: "userGroup", value: userGroup);
  }

  staffDetails() async {
    staffName = await storage.read(key: "staffName");
    staffRole = await storage.read(key: "staffRole");
  }

  Future<void> login(String userId, String password) async {
    try {
      isLoading = true;
      errorMessage = null;
      isSuccess = false;
      notifyListeners();

      final deviceInfo = DeviceInfoPlugin();
      final packageInfo = await PackageInfo.fromPlatform();

      String model = 'unknown';
      String osVersion = 'unknown';
      String sdk = 'unknown';

      if (Platform.isAndroid) {
        final android = await deviceInfo.androidInfo;
        model = android.model;
        osVersion = android.version.release;
        sdk = android.version.sdkInt.toString();
      } else if (Platform.isIOS) {
        final ios = await deviceInfo.iosInfo;
        model = ios.utsname.machine ?? 'iPhone';
        osVersion = ios.systemVersion ?? 'iOS';
        sdk = ios.systemVersion ?? 'iOS';
      }

      final res = await api.callApi(
        null,
        'login.php',
        'get',
        queryParams: {
          'userid': userId,
          'pwd': password,
          'token': '',
          'modelid': model,
          'versionid': osVersion,
          'sdk': sdk,
          'appversion': packageInfo.version,
          'viewVersion': 'V 1.0.0',
          'testVersion': '1.0',
          'appToken': 'IOS',
        },
      );
      final rawData = res.data;
      final Map<String, dynamic> jsonData = jsonDecode(rawData);
      final loginStatus = jsonData['logindetails'][0];

      log("DATA: $loginStatus");
      log("STATUS: ${res.statusCode}");

      if (res.statusCode == 200 && loginStatus['LOGIN'] == 'SUCCESS') {
        log("its entering to this 1");

        final loginResponse = LoginDetails.fromJson(loginStatus);
        user = loginResponse;
        log("its entering to this 2");

        await savingLogin(
          'true',
          user?.staffName ?? "",
          user?.roleInfo ?? "",
          user?.userId ?? "",
          user?.roleCode ?? "",
          user?.userGroup ?? "",
        );

        staffDetails();
        isSuccess = true;
      } else {
        errorMessage = 'Invalid credentials';
      }

      isLoading = false;
      notifyListeners();
    } catch (e) {
      isLoading = false;
      errorMessage = 'Something went wrong';
      notifyListeners();
      log("error :$e");
    }
  }
}
