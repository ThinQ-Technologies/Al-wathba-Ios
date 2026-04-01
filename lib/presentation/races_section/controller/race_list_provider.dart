import 'dart:convert';
import 'dart:developer';

import 'package:alwathba_ios_app/core/api_services/dio_api_helper.dart';
import 'package:alwathba_ios_app/data/model_classes/races_model/race_list_horse_model.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class RaceListProvider extends ChangeNotifier {
  RaceListProvider(this.api);

  final DioApiHelper api;
  final TextEditingController searchController = TextEditingController();

  String currentRaceItemId = '';
  String currentSurfaceFilter = ''; // '' means All
  String listedInfo = 'All Locations';
  String currentTab = 'ALL';
  bool isLoading = false;
  String? errorMessage;

  final Map<String, List<RaceListHorseModel>> _tabItems = {};

  List<RaceListHorseModel> itemsForTab(String tab) =>
      _tabItems[tab] ?? const [];

  void initialize({
    required String raceItemId,
  }) {
    currentRaceItemId = raceItemId;
    currentSurfaceFilter = '';
    listedInfo = 'All Locations';
    currentTab = 'ALL';
    errorMessage = null;
    searchController.clear();
    _tabItems.clear();
    notifyListeners();
  }

  void setSurfaceFilter(String surfaceValue) {
    final normalized = surfaceValue.trim();
    final lower = normalized.toLowerCase();
    currentSurfaceFilter = lower == 'all'
        ? ''
        : (lower == 'synthetic' ? 'Sysnthetic' : normalized);
    // Surface affects `filtertype`, so cached results by tab may become stale.
    _tabItems.clear();
    notifyListeners();
  }

  Future<void> fetchForTab(
    String tab, {
    bool forceRefresh = false,
    String? searchValue,
  }) async {
    final tabKey = tab.toUpperCase();
    final normalizedSearch = (searchValue ?? searchController.text).trim();
    final cached = _tabItems[tabKey] ?? const <RaceListHorseModel>[];
    if (!forceRefresh && cached.isNotEmpty && normalizedSearch.isEmpty) {
      currentTab = tabKey;
      notifyListeners();
      return;
    }

    currentTab = tabKey;
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      // filtertype comes from the surface dialog (All/Turf/Dirt/Synthetic).
      final filterType = currentSurfaceFilter;
      final keyIdValue =
          tabKey == 'ALL' ? '' : (tabKey == 'FRANCE' ? 'France' : tabKey);

      final res = await api.callApi(
        null,
        'racingList.php',
        'get',
        queryParams: {
          'searchvalue': normalizedSearch,
          'filtertype': filterType,
          'companyName': '',
          'key_type': 'RACELIST_HORSES',
          'key_id': keyIdValue,
          'key_trainer_id': currentRaceItemId,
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
        errorMessage = 'Invalid response format';
        isLoading = false;
        notifyListeners();
        return;
      }

      final list = decoded.cast<dynamic>();
      final items = <RaceListHorseModel>[];

      for (final e in list) {
        if (e is Map<String, dynamic>) {
          final group = RaceListHorseResponseGroup.fromJson(e);
          items.addAll(group.items);
        } else if (e is Map) {
          final group =
              RaceListHorseResponseGroup.fromJson(e.cast<String, dynamic>());
          items.addAll(group.items);
        }
      }

      _tabItems[tabKey] = items;
      listedInfo = items.isNotEmpty && items.first.listedInfo.trim().isNotEmpty
          ? items.first.listedInfo
          : 'All Locations';
      isLoading = false;
      notifyListeners();
    } catch (e) {
      log('RaceListProvider error: $e');
      errorMessage = 'Something went wrong';
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> onSearch() async {
    await fetchForTab(currentTab, forceRefresh: true);
  }

  Future<void> onRefresh() async {
    searchController.clear();
    _tabItems.clear();
    await fetchForTab(currentTab, forceRefresh: true, searchValue: '');
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }
}
