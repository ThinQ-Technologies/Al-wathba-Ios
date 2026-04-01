import 'dart:convert';
import 'dart:developer';

import 'package:alwathba_ios_app/core/api_services/dio_api_helper.dart';
import 'package:alwathba_ios_app/data/model_classes/sales_models/horse_semen_collection_item_model.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SemenManagementProvider extends ChangeNotifier {
  SemenManagementProvider(this.api);

  final DioApiHelper api;

  final Map<String, List<HorseSemenCollectionItemModel>> _items = {};
  final Map<String, bool> _loading = {};
  final Map<String, String?> _errors = {};
  final Map<String, String> _listedInfo = {};
  final Map<String, String> _totalRecordsText = {};
  final Map<String, String> _searchValue = {};

  List<HorseSemenCollectionItemModel> itemsForType(String keyType) =>
      _items[keyType] ?? const [];

  bool isLoadingForType(String keyType) => _loading[keyType] ?? false;

  String? errorForType(String keyType) => _errors[keyType];

  String listedInfoForType(String keyType) =>
      _listedInfo[keyType] ?? 'All Locations';

  String totalRecordsTextForType(String keyType) =>
      _totalRecordsText[keyType] ?? 'Total 0 records';

  void clearCache() {
    _items.clear();
    _loading.clear();
    _errors.clear();
    _listedInfo.clear();
    _totalRecordsText.clear();
    _searchValue.clear();
    notifyListeners();
  }

  Future<void> fetchSemenData({
    required String keyType,
    String? searchValue,
    String? filterType,
    bool forceRefresh = false,
  }) async {
    final normalizedSearch = (searchValue ?? '').trim();
    final cached = _items[keyType] ?? const <HorseSemenCollectionItemModel>[];

    if (!forceRefresh &&
        cached.isNotEmpty &&
        normalizedSearch.isEmpty &&
        (_searchValue[keyType] ?? '') == normalizedSearch) {
      return;
    }

    try {
      _loading[keyType] = true;
      _errors[keyType] = null;
      _searchValue[keyType] = normalizedSearch;
      if (forceRefresh) {
        _items[keyType] = [];
      }
      notifyListeners();

      String endpoint = 'semenSale.php';
      if (keyType == 'SEMMEN_SALE') endpoint = 'semenSale.php';
      if (keyType == 'SEMMEN_PURCHASE') endpoint = 'semenPurchase.php';
      if (keyType == 'SEMMEN_TRANSFER') endpoint = 'semenTransfer.php';

      final res = await api.callApi(
        null,
        endpoint,
        'get',
        queryParams: {
          'searchvalue': normalizedSearch,
          'filtertype': filterType ?? '',
          'companyName': '',
          'key_type': keyType,
          'key_id': '2026',
        },
      );

      log('res: $res');
      if (res is! Response) {
        _errors[keyType] = res is Map && res['message'] != null
            ? res['message'].toString()
            : 'Network error';
        _loading[keyType] = false;
        notifyListeners();
        return;
      }

      final dynamic raw = res.data;
      final dynamic decoded = raw is String ? jsonDecode(raw) : raw;
      List rawList = [];
      String listedInfo = 'All Locations';
      String totalRecordsText = 'Total 0 records';

      if (decoded is List && decoded.isNotEmpty) {
        if (decoded[0] is Map && decoded[0].containsKey('output')) {
          listedInfo = decoded[0]['listedInfo']?.toString() ?? 'All Locations';
          totalRecordsText =
              decoded[0]['totalrecords']?.toString() ?? 'Total 0 records';

          final outputValue = decoded[0]['output'];

          if (outputValue is List) {
            rawList = outputValue;
          } else {
            rawList = decoded;
          }
        } else {
          rawList = decoded;
          if (rawList.isNotEmpty && rawList[0] is Map) {
            listedInfo =
                rawList[0]['listedInfo']?.toString() ?? 'All Locations';
            totalRecordsText =
                rawList[0]['totalrecords']?.toString() ?? 'Total 0 records';
          }
        }
      }

      final items = rawList
          .map<HorseSemenCollectionItemModel>(
              (e) => HorseSemenCollectionItemModel.fromJson(e))
          .toList();

      _items[keyType] = items;
      if (items.isNotEmpty) {
        _listedInfo[keyType] =
            listedInfo.trim().isEmpty ? 'All Locations' : listedInfo;
        _totalRecordsText[keyType] = totalRecordsText.trim().isEmpty
            ? 'Total ${items.length} records'
            : totalRecordsText;
      } else {
        _listedInfo[keyType] = 'All Locations';
        _totalRecordsText[keyType] = 'Total 0 records';
      }

      _loading[keyType] = false;
      notifyListeners();
    } catch (e) {
      log('SemenManagementProvider error: $e');
      _loading[keyType] = false;
      _errors[keyType] = 'Something went wrong';
      notifyListeners();
    }
  }

  bool isPopupLoading = false;
  String? popupError;
  List<Map<String, dynamic>> popupDetails = [];
  final storage = FlutterSecureStorage();
  Future<void> fetchPopupDetails(String itemId, String passingtype) async {
    isPopupLoading = true;
    popupError = null;
    popupDetails = [];
    notifyListeners();

    try {
      const storage = FlutterSecureStorage();
      final userId = await storage.read(key: 'staffId') ?? '';
      final roleCode = await storage.read(key: 'rolecode') ?? 'HORSE MANAGER';

      final url =
          'passingvalues.php?passingtype=SEMEN_$passingtype&userid=$userId&role=$roleCode&recordid=$itemId&headvalue=';

      final res = await api.callApi(null, url, 'get');
      log('res: $res');
      if (res is Response) {
        final dynamic raw = res.data;
        final dynamic decoded = raw is String ? jsonDecode(raw) : raw;

        if (decoded is List && decoded.isNotEmpty) {
          final firstItem = decoded[0];
          final String mapKey =
              passingtype == 'COL' ? 'SEMEN_COL' : 'SEMMEN_$passingtype';
          if (firstItem is Map && firstItem[mapKey] is List) {
            popupDetails = List<Map<String, dynamic>>.from(firstItem[mapKey]);
            isPopupLoading = false;
            notifyListeners();
            return;
          }
        }
      }

      isPopupLoading = false;
      notifyListeners();
    } catch (e) {
      log('SemenCollectionProvider fetchPopup error: $e');
      popupError = 'Error fetching details';
      isPopupLoading = false;
      notifyListeners();
    }
  }
}
