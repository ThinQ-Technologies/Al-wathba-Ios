import 'dart:convert';
import 'dart:developer';

import 'package:alwathba_ios_app/core/api_services/dio_api_helper.dart';
import 'package:alwathba_ios_app/data/model_classes/horse_list_model/horse_list_filter_model.dart';
import 'package:alwathba_ios_app/data/model_classes/horse_list_model/horse_list_item_model.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class HorseListProvider extends ChangeNotifier {
  final DioApiHelper api;

  HorseListProvider(this.api, this.totalRecord);

  final Map<String, List<HorseListItemModel>> _tabHorses = {};
  final Map<String, bool> _tabLoading = {};
  final Map<String, String?> _tabErrors = {};
  final Map<String, String> _tabListedInfo = {};
  final Map<String, int> _tabTotalRecordsText = {};
  final Map<String, String> _tabSearchValue = {};

  final Map<String, int> totalRecord;
  // Location filter state
  bool isLocationLoading = false;
  String? locationError;
  List<LocationItem> locationItems = [];

  // Convenience getters for current UI
  List<HorseListItemModel> horsesForTab(String tabKey,
          {String keyType = 'HORSE'}) =>
      _tabHorses['${keyType}_$tabKey'] ?? const [];

  bool isLoadingForTab(String tabKey, {String keyType = 'HORSE'}) =>
      _tabLoading['${keyType}_$tabKey'] ?? false;

  String? errorForTab(String tabKey, {String keyType = 'HORSE'}) =>
      _tabErrors['${keyType}_$tabKey'];

  String listedInfoForTab(String tabKey, {String keyType = 'HORSE'}) =>
      _tabListedInfo['${keyType}_$tabKey'] ?? 'All Locations';

  totalRecordsTextForTab(String tabKey, {String keyType = 'HORSE'}) {
    final cacheKey = '${keyType}_$tabKey';
    if (_tabTotalRecordsText.containsKey(cacheKey)) {
      final count = _tabTotalRecordsText[cacheKey] ?? 0;
      return 'Total $count records';
    }
    final count = horsesForTab(tabKey, keyType: keyType).length;
    return 'Total $count records';
  }

 /*  tabUnderListedInfo(String tabKey, {String keyType = 'HORSE'}) {
   _tabListedInfo[keyType] =tabKey??""
  } */

  Future<void> fetchHorseListForTab(String tabKey,
      {bool forceRefresh = false,
      String? searchValue,
      String? filterType,
      String keyType = 'HORSE',
      String? listedInfoOverride}) async {
    final cacheKey = '${keyType}_$tabKey';
    final normalizedSearch = searchValue ?? _tabSearchValue[cacheKey] ?? '';

    // If user clicked a filter, we want to immediately reflect that selection
    // in the header (_tabListedInfo) even before the API metadata loads.
    if (listedInfoOverride != null) {
      final raw = listedInfoOverride.trim();
      final normalized = raw.toLowerCase();
      final display =
          (raw.isEmpty || normalized == 'all') ? 'All Locations' : raw;
      _tabListedInfo[cacheKey] = display;
    }

    if (!forceRefresh &&
        horsesForTab(tabKey, keyType: keyType).isNotEmpty &&
        normalizedSearch == (_tabSearchValue[cacheKey] ?? '')) {
      return;
    }

    try {
      _tabLoading[cacheKey] = true;
      _tabErrors[cacheKey] = null;
      _tabSearchValue[cacheKey] = normalizedSearch;
      notifyListeners();

      final queryParams = _buildQueryParamsForTab(
          tabKey == 'FRANCE' ? 'France' : tabKey,
          normalizedSearch,
          filterType,
          keyType);

      String endpoint = 'horseList.php';
      if (keyType == 'FOALED') {
        endpoint = 'foaled.php';
      }

      final res = await api.callApi(
        null,
        endpoint,
        'get',
        queryParams: queryParams,
      );
      log("response horse:${res.data}");
      if (res is! Response) {
        final msg = (res is Map && res['message'] != null)
            ? res['message'].toString()
            : 'Network error';
        _tabErrors[cacheKey] = msg;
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

      final list = decoded.cast<dynamic>();
      final items = <HorseListItemModel>[];

      // Parse metadata from the very first object, even if it's a dummy empty data object.
      if (list.isNotEmpty) {
        final firstRaw = list.first;
        if (firstRaw is Map) {
          final dynListedInfo = firstRaw['listedInfo']?.toString() ?? '';
          final dynTotal = firstRaw['totalrecords']?.toString() ?? '';

          // If an override exists, keep it (user-selected value).
          if (listedInfoOverride == null &&
              dynListedInfo.trim().isNotEmpty) {
            _tabListedInfo[cacheKey] = dynListedInfo;
          }
          if (dynTotal.trim().isNotEmpty) {
            final match = RegExp(r'\d+').firstMatch(dynTotal);
            if (match != null) {
              _tabTotalRecordsText[cacheKey] =
                  int.parse(match.group(0)!);
            }
          }
        }
      }

      for (final e in list) {
        if (e is Map) {
          final mapStr = e.cast<String, dynamic>();

          if (mapStr['output'] == 'Empty') continue;

          final item = HorseListItemModel.fromJson(mapStr);
          // Only add valid valid horses that have a name or an id.
          // This prevents empty blank cards from showing up when the API returns an empty structure.
          if (item.horseName.trim().isNotEmpty ||
              item.itemId.trim().isNotEmpty) {
            items.add(item);
          }
        }
      }

      _tabHorses[cacheKey] = items;

      // Update total records display safely
      if (items.isEmpty) {
        _tabTotalRecordsText[cacheKey] = 0;
      } else if (!(_tabTotalRecordsText.containsKey(cacheKey)) ||
          _tabTotalRecordsText[cacheKey] == 0) {
        _tabTotalRecordsText[cacheKey] = items.length;
      }

      _tabLoading[cacheKey] = false;
      notifyListeners();
    } catch (e) {
      log('HorseList error: $e');
      _tabLoading[cacheKey] = false;
      _tabErrors[cacheKey] = 'Something went wrong';
      notifyListeners();
    }
  }

  Map<String, String> _buildQueryParamsForTab(
      String tabKey, String searchValue, String? filterType, String keyType) {
    // If a specific filter (like a location code) is selected from the dialogue,
    // we use it. Otherwise, we fallback to our generic tab values (UAE or France).

    String resolvedFilter = '';

    if (filterType != null && filterType.isNotEmpty) {
      // If the passed code specifically matches 'All' or is literally empty, we clear it out.
      resolvedFilter = (filterType.toLowerCase() == 'all') ? '' : filterType;
    } else {
      // Otherwise strictly use our general tab categories.
      if (tabKey == 'UAE' || tabKey == 'France' || tabKey == 'FRANCE') {
        resolvedFilter = tabKey == 'FRANCE' ? 'France' : tabKey;
      }
    }

    return {
      'searchvalue': searchValue,
      'filtertype': resolvedFilter,
      'companyType': '',
      'companyName': '',
      'key_type': keyType,
      'key_id': '',
      'key_trainer_id': '',
    };
  }

  void clearCache({String? keyType}) async {
    if (keyType != null) {
      _tabHorses.removeWhere((key, _) => key.startsWith('${keyType}_'));
      _tabLoading.removeWhere((key, _) => key.startsWith('${keyType}_'));
      _tabErrors.removeWhere((key, _) => key.startsWith('${keyType}_'));
      _tabListedInfo.removeWhere((key, _) => key.startsWith('${keyType}_'));
      _tabTotalRecordsText
          .removeWhere((key, _) => key.startsWith('${keyType}_'));
      _tabSearchValue.removeWhere((key, _) => key.startsWith('${keyType}_'));
    } else {
      _tabHorses.clear();
      _tabLoading.clear();
      _tabErrors.clear();
      _tabListedInfo.clear();
      _tabTotalRecordsText.clear();
      _tabSearchValue.clear();
    }
  }

  // Backwards-compatible single-call method (used if needed elsewhere)
  Future<void> fetchHorseList() =>
      fetchHorseListForTab('ALL', forceRefresh: true);
  String? roleCode;
  String? userGroup;
  String? userId;
  Future<void> getUserDetails() async {
    const storage = FlutterSecureStorage();
    roleCode = await storage.read(key: 'rolecode');
    userGroup = await storage.read(key: 'userGroup');
    userId = await storage.read(key: 'staffId');
  }

  /// Fetches location filter list used in the location filter dialog.
  Future<void> fetchLocationFilters(
      {String keyType = 'HORSE', String tabKey = 'ALL'}) async {
    try {
      isLocationLoading = true;
      locationError = null;
      await getUserDetails();
      notifyListeners();

      String headValue = '';
      if (tabKey.toUpperCase() == 'UAE') {
        headValue = 'UAE';
      } else if (tabKey.toUpperCase() == 'FRANCE') {
        headValue = 'France';
      }

      final res = await api.callApi(
        null,
        'passingvalues.php?passingtype=Location&userid=$userId&searchValue=&recordid=$keyType&headvalue=$headValue&companycode=101&companygroupcode=&appDailyTId=&roleCode=$roleCode&userGroup=$userGroup',
        'get',
      );

      if (res is! Response) {
        isLocationLoading = false;
        locationError = 'Network error';
        notifyListeners();
        return;
      }

      final dynamic raw = res.data;
      final dynamic decoded = raw is String ? jsonDecode(raw) : raw;

      if (decoded is List && decoded.isNotEmpty) {
        final firstItem = decoded[0];
        if (firstItem is Map && firstItem['Location'] is List) {
          final List locList = firstItem['Location'];
          if (locList.isNotEmpty) {
            List<LocationItem> parsedItems =
                locList.map((e) => LocationItem.fromJson(e)).toList();

            // Explicitly ensure 'All' is always the first option just in case the API omits it or it gets missed
            if (parsedItems.isEmpty ||
                parsedItems.first.lookname?.trim().toLowerCase() != 'all') {
              parsedItems.insert(
                  0, LocationItem(lookname: 'All', lookcode: ''));
            }

            locationItems = parsedItems;
            isLocationLoading = false;
            notifyListeners();
            return;
          }
        }
      }

      isLocationLoading = false;
      locationError = 'No location found';
      notifyListeners();
    } catch (e) {
      log('Location filter error: $e');
      isLocationLoading = false;
      locationError = 'Something went wrong';
      notifyListeners();
    }
  }
}
