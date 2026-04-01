import 'dart:convert';
import 'dart:developer';

import 'package:alwathba_ios_app/core/api_services/dio_api_helper.dart';
import 'package:alwathba_ios_app/data/model_classes/sales_models/horse_semen_collection_item_model.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class HorseSemenCollectionProvider extends ChangeNotifier {
  HorseSemenCollectionProvider(this.api);

  final DioApiHelper api;

  final Map<String, List<HorseSemenCollectionItemModel>> _tabItems = {};
  final Map<String, bool> _tabLoading = {};
  final Map<String, String?> _tabErrors = {};
  final Map<String, String> _tabListedInfo = {};
  final Map<String, String> _tabTotalRecordsText = {};
  final Map<String, String> _tabSearchValue = {};

  List<HorseSemenCollectionItemModel> itemsForTab(String keyType) =>
      _tabItems[keyType] ?? const [];

  bool isLoadingForTab(String keyType) => _tabLoading[keyType] ?? false;

  String? errorForTab(String keyType) => _tabErrors[keyType];

  String listedInfoForTab(String keyType) =>
      _tabListedInfo[keyType] ?? 'All Locations';

  String totalRecordsTextForTab(String keyType) =>
      _tabTotalRecordsText[keyType] ?? 'Total 0 records';

  void clearCache() {
    _tabItems.clear();
    _tabLoading.clear();
    _tabErrors.clear();
    _tabListedInfo.clear();
    _tabTotalRecordsText.clear();
    _tabSearchValue.clear();
    notifyListeners();
  }

  Future<void> fetchSemenCollection({
    required String keyType,
    required String keyId,
    String? searchValue,
    String? filterType,
    bool forceRefresh = false,
  }) async {
    final normalizedSearch = (searchValue ?? '').trim();
    final cached =
        _tabItems[keyType] ?? const <HorseSemenCollectionItemModel>[];

    if (!forceRefresh &&
        cached.isNotEmpty &&
        normalizedSearch.isEmpty &&
        (_tabSearchValue[keyType] ?? '') == normalizedSearch) {
      return;
    }

    try {
      final cacheKey = keyType;
      _tabLoading[cacheKey] = true;
      _tabErrors[cacheKey] = null;
      _tabSearchValue[cacheKey] = normalizedSearch;
      if (forceRefresh) {
        _tabItems[cacheKey] = [];
      }
      notifyListeners();

      final res = await api.callApi(
        null,
        'semenCollection.php',
        'get',
        queryParams: {
          'searchvalue': normalizedSearch,
          'filtertype': filterType ?? '',
          'companyType': '',
          'companyName': '',
          'key_type': keyType,
          'key_id': keyId,
        },
      );
      log('res: $res');
      if (res is! Response) {
        _tabErrors[cacheKey] = res is Map && res['message'] != null
            ? res['message'].toString()
            : 'Network error';
        _tabLoading[cacheKey] = false;
        notifyListeners();
        return;
      }

      final dynamic raw = res.data;
      final dynamic decoded = raw is String ? jsonDecode(raw) : raw;

      if (decoded is! List) {
        _tabErrors[cacheKey] = 'Invalid response format';
        _tabLoading[cacheKey] = false;
        notifyListeners();
        return;
      }

      final items = decoded
          .map<HorseSemenCollectionItemModel>(
              (e) => HorseSemenCollectionItemModel.fromJson(e))
          .toList();

      _tabItems[cacheKey] = items;
      if (items.isNotEmpty) {
        _tabListedInfo[cacheKey] = items.first.listedInfo.trim().isEmpty
            ? 'All Locations'
            : items.first.listedInfo;
        _tabTotalRecordsText[cacheKey] =
            items.first.totalRecordsText.trim().isEmpty
                ? 'Total ${items.length} records'
                : items.first.totalRecordsText;
      } else {
        _tabListedInfo[cacheKey] = 'All Locations';
        _tabTotalRecordsText[cacheKey] = 'Total 0 records';
      }

      _tabLoading[cacheKey] = false;
      notifyListeners();
    } catch (e) {
      log('HorseSemenCollectionProvider error: $e');
      _tabLoading[keyType] = false;
      _tabErrors[keyType] = 'Something went wrong';
      notifyListeners();
    }
  }

  bool isPopupLoading = false;
  String? popupError;
  List<Map<String, dynamic>> popupDetails = [];

  Future<void> fetchPopupDetails(String itemId, String passType) async {
    isPopupLoading = true;
    popupError = null;
    popupDetails = [];
    notifyListeners();

    try {
      const storage = FlutterSecureStorage();
      final userId = await storage.read(key: 'staffId') ?? '';
      final roleCode = await storage.read(key: 'rolecode') ?? 'HORSE MANAGER';

      final url = passType == 'COL'
          ? 'passingvalues.php?passingtype=SEMEN_$passType&userid=$userId&role=$roleCode&recordid=$itemId&headvalue='
          : 'passingvalues.php?passingtype=SEMMEN_$passType&userid=$userId&role=HORSE%20MANAGER&recordid=$itemId&headvalue=';
      log('url: $url');
      final res = await api.callApi(null, url, 'get');
      log('res: $res');
      if (res is Response) {
        final dynamic raw = res.data;
        final dynamic decoded = raw is String ? jsonDecode(raw) : raw;

        if (decoded is List && decoded.isNotEmpty) {
          final firstItem = decoded[0];
          final String mapKey =
              passType == 'COL' ? 'SEMEN_COL' : 'SEMMEN_$passType';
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
