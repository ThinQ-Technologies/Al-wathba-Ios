import 'dart:convert';
import 'dart:developer';

import 'package:alwathba_ios_app/core/api_services/dio_api_helper.dart';
import 'package:alwathba_ios_app/data/model_classes/races_model/race_model.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class RaceProvider extends ChangeNotifier {
  final DioApiHelper api;

  RaceProvider(this.api);

  bool isLoading = false;
  String? errorMessage;

  String listedInfo = 'All Tracks';
  String totalRecordsText = '';

  String currentSearch = '';
  String currentFilterType = '';
  String currentKeyType = 'RACE_FLAT';
  String currentKeyId = '2026';

  final TextEditingController searchController = TextEditingController();
  List<RaceModel> races = [];

  Future<void> fetchRaces({
    String? searchValue,
    String? filterType,
    String? keyType,
    String? keyId,
  }) async {
    try {
      isLoading = true;
      errorMessage = null;
      currentSearch = searchValue ?? currentSearch;
      currentFilterType = filterType ?? currentFilterType;
      currentKeyType = keyType ?? currentKeyType;
      currentKeyId = keyId ?? currentKeyId;
      notifyListeners();

      final res = await api.callApi(
        null,
        'racingTypeList.php',
        'get',
        queryParams: {
          'searchvalue': currentSearch,
          'filtertype': currentFilterType,
          'companyType': '',
          'companyName': '',
          'key_type': currentKeyType,
          'key_id': currentKeyId,
        },
      );
      log('res: $res');
      if (res is! Response) {
        errorMessage = (res is Map && res['message'] != null)
            ? res['message'].toString()
            : 'Network error';
        isLoading = false;
        notifyListeners();
        return;
      }

      final dynamic raw = res.data;
      final dynamic decoded = raw is String ? jsonDecode(raw) : raw;

      if (decoded is! List) {
        if (decoded is Map) {
          races = [];
          listedInfo = 'All Tracks';
          totalRecordsText = 'Total 0 records';
          isLoading = false;
          errorMessage = null;
          notifyListeners();
          return;
        }
        errorMessage = 'Invalid response format';
        isLoading = false;
        notifyListeners();
        return;
      }

      final List<RaceModel> items = [];
      if (decoded.isNotEmpty) {
        final firstMap = decoded.first is Map ? decoded.first as Map : {};
        listedInfo = (firstMap['listedInfo'] ?? 'All Tracks').toString();
        totalRecordsText = (firstMap['totalrecords'] ?? 'Total 0 records').toString();
      } else {
        listedInfo = 'All Tracks';
        totalRecordsText = 'Total 0 records';
      }

      for (final e in decoded.cast<dynamic>()) {
        if (e is Map) {
          final map = e.cast<String, dynamic>();
          if (map['output'] != 'Empty') {
            items.add(RaceModel.fromJson(map));
          }
        }
      }

      races = items;

      isLoading = false;
      notifyListeners();
    } catch (e) {
      log('RaceProvider error: $e');
      isLoading = false;
      errorMessage = 'Something went wrong';
      notifyListeners();
    }
  }

  Future<void> onSearch() async {
    await fetchRaces(searchValue: searchController.text.trim());
  }

  Future<void> onRefresh() async {
    searchController.clear();
    await fetchRaces(
      searchValue: '',
      filterType: '',
      keyType: currentKeyType,
      keyId: currentKeyId,
    );
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }
}
