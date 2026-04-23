import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:alwathba_ios_app/core/api_services/dio_api_helper.dart';
import 'package:alwathba_ios_app/data/model_classes/dashboard_model/dashboard_model.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:package_info_plus/package_info_plus.dart';

class DashboardProvider extends ChangeNotifier {
  final DioApiHelper api;
  bool isSuccess = false;
  String? errorMessage;

  DashboardProvider(this.api);

  DashboardResponse? dashboard;
  bool isLoading = false;
  FlutterSecureStorage storage = FlutterSecureStorage();

  var staffName;
  var staffRole;

  staffDetails() async {
    staffName = await storage.read(key: "staffName");
    staffRole = await storage.read(key: "staffRole");
    notifyListeners();
  }

  Future<DashboardResponse?> getHomeData() async {
    final dio = Dio();
    try {
      final response = await dio.get(
        'https://aws.radiusstables.com/androidiosFphpV1/homeDashboard.php',
        queryParameters: null,
        options: Options(
          headers: {
            'Accept': 'application/json',
          },
        ),
      );
      // await staffDetails();

      log('STATUS: ${response.statusCode}');
      log('TYPE: ${response.data.runtimeType}');
      log('DATA: ${response.data}');
      if (response.statusCode == 200) {
        final dynamic rawData =
            response.data is String ? jsonDecode(response.data) : response.data;

        final List list = rawData as List; // API returns List

        dashboard = DashboardResponse.fromJson(list.first); // take first item
        isSuccess = true;
        isLoading = false;
        notifyListeners();
      } else {
        print("somthing went wrong");
      }
    } catch (e) {
      log('DIO ERROR: $e');
      rethrow;
    }
  }
}
