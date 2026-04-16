import 'dart:convert';
import 'dart:developer';

import 'package:alwathba_ios_app/core/api_services/dio_api_helper.dart';
import 'package:alwathba_ios_app/data/model_classes/login_models/login_response_model.dart';
import 'package:alwathba_ios_app/data/model_classes/training_models/trainer_horse_model.dart';
import 'package:alwathba_ios_app/data/model_classes/training_models/trainer_list_item_model.dart';
import 'package:alwathba_ios_app/data/model_classes/training_models/trainer_location_item_model.dart';
import 'package:alwathba_ios_app/data/model_classes/training_models/trainer_race_model.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class TrainningProvider extends ChangeNotifier {
  final DioApiHelper api;
  final LoginDetails? login;

  TrainningProvider(this.api, this.login);

  final Map<String, List<TrainerListItem>> _tabTrainers = {};
  final Map<String, bool> _tabLoading = {};
  final Map<String, String?> _tabErrors = {};
  final Map<String, String> _tabListedInfo = {};
  final Map<String, String> _tabTotalRecordsText = {};
  final Map<String, String> _tabSearchValue = {};
  final Map<String, String> _tabFilterType = {};

  List<TrainerListItem> trainersForTab(String tabKey) =>
      _tabTrainers[tabKey] ?? const [];
  bool isLoadingForTab(String tabKey) => _tabLoading[tabKey] ?? false;
  String? errorForTab(String tabKey) => _tabErrors[tabKey];
  String listedInfoForTab(String tabKey) =>
      _tabListedInfo[tabKey] ?? 'All Locations';
  String totalRecordsTextForTab(String tabKey) {
    if (_tabTotalRecordsText.containsKey(tabKey)) {
      return _tabTotalRecordsText[tabKey]!;
    }
    final count = trainersForTab(tabKey).length;
    return 'Total $count ticket';
  }

  void clearCache() {
    _tabTrainers.clear();
    _tabLoading.clear();
    _tabErrors.clear();
    _tabListedInfo.clear();
    _tabTotalRecordsText.clear();
    _tabSearchValue.clear();
    _tabFilterType.clear();
  }

  // Location filter state
  bool isFilterLoading = false;
  String? filterError;
  List<TrainerLocationItem> locations = [];

  void setManualFilterName(String tabKey, String name) {
    _tabListedInfo[tabKey] = name;
    notifyListeners();
  }

  Future<void> fetchTrainers(
    String tabKey, {
    bool forceRefresh = false,
    String? searchValue,
    String? filterType,
  }) async {
    final normalizedSearch = searchValue ?? _tabSearchValue[tabKey] ?? '';
    final normalizedFilter = filterType ?? _tabFilterType[tabKey] ?? '';

    if (!forceRefresh &&
        trainersForTab(tabKey).isNotEmpty &&
        normalizedSearch == (_tabSearchValue[tabKey] ?? '') &&
        normalizedFilter == (_tabFilterType[tabKey] ?? '')) {
      return;
    }

    try {
      _tabLoading[tabKey] = true;
      _tabErrors[tabKey] = null;
      _tabSearchValue[tabKey] = normalizedSearch;
      _tabFilterType[tabKey] = normalizedFilter;
      notifyListeners();

      String keyId = '';
      if (tabKey == 'UAE') keyId = 'UAE';
      if (tabKey == 'France') keyId = 'France';

      final res = await api.callApi(
        null,
        'trainersList.php',
        'get',
        queryParams: {
          'searchvalue': normalizedSearch,
          'filtertype': normalizedFilter,
          'companyName': '',
          'key_type': 'TRAINERS',
          'key_id': keyId,
        },
      );

      if (res is! Response) {
        final msg = (res is Map && res['message'] != null)
            ? res['message'].toString()
            : 'Network error';
        _tabErrors[tabKey] = msg;
        _tabLoading[tabKey] = false;
        notifyListeners();
        return;
      }

      final dynamic raw = res.data;
      final dynamic decoded = raw is String ? jsonDecode(raw) : raw;

      if (decoded is! List) {
        _tabErrors[tabKey] = 'Invalid response format';
        _tabLoading[tabKey] = false;
        notifyListeners();
        return;
      }

      final list = decoded.cast<dynamic>();
      final items = <TrainerListItem>[];

      bool hasTotalRecords = false;

      if (list.isNotEmpty) {
        final firstMap = list.first is Map ? list.first as Map : {};
        final info = (firstMap['listedInfo'] ?? '').toString();
        final total = (firstMap['totalrecords'] ?? '').toString();

        if (info.isNotEmpty) _tabListedInfo[tabKey] = info;
        if (total.isNotEmpty) {
          _tabTotalRecordsText[tabKey] = total;
          hasTotalRecords = true;
        }
      }

      for (final e in list) {
        if (e is Map) {
          final map = e.cast<String, dynamic>();
          if (map['output'] == 'Empty') continue;

          final empId = (map['empid'] ?? '').toString();
          final empName = (map['employeeName'] ?? '').toString();

          if (empId.isNotEmpty || empName.isNotEmpty) {
            items.add(TrainerListItem.fromJson(map));
          }
        }
      }

      _tabTrainers[tabKey] = items;
      if (!hasTotalRecords && items.isEmpty) {
        _tabTotalRecordsText[tabKey] = 'Total 0 ticket';
      }

      _tabLoading[tabKey] = false;
      notifyListeners();
    } catch (e) {
      log('Trainers error: $e');
      _tabLoading[tabKey] = false;
      _tabErrors[tabKey] = 'Something went wrong';
      notifyListeners();
    }
  }

  Future<void> refreshTrainers(String tabKey) async {
    _tabSearchValue[tabKey] = '';
    _tabFilterType[tabKey] = '';
    await fetchTrainers(tabKey, forceRefresh: true);
  }

  Future<void> fetchTrainerLocations(String headValue,
      {String recordId = 'TRAINERS'}) async {
    try {
      isFilterLoading = true;
      filterError = null;
      notifyListeners();

      final res = await api.callApi(
        null,
        'passingvalues.php',
        'get',
        queryParams: {
          'passingtype': 'EmpLocation',
          'userid': login?.userId ?? 'AWS0001',
          'searchValue': '',
          'recordid': recordId,
          'headvalue': headValue,
          'companycode': login?.companyCode ?? '101',
          'companygroupcode': '',
          'appDailyTId': '',
          'roleCode': login?.roleCode ?? 'HORSE MANAGER',
          'userGroup': login?.userGroup ?? '1005',
        },
      );

      if (res is! Response) {
        final msg = (res is Map && res['message'] != null)
            ? res['message'].toString()
            : 'Network error';
        filterError = msg;
        isFilterLoading = false;
        notifyListeners();
        return;
      }

      final dynamic raw = res.data;
      final dynamic decoded = raw is String ? jsonDecode(raw) : raw;

      dynamic listData;
      if (decoded is List && decoded.isNotEmpty) {
        final first = decoded.first;
        if (first is Map && first['EmpLocation'] is List) {
          listData = first['EmpLocation'];
        }
      } else if (decoded is Map && decoded['EmpLocation'] is List) {
        listData = decoded['EmpLocation'];
      }

      if (listData is! List) {
        filterError = 'Invalid response format';
        isFilterLoading = false;
        notifyListeners();
        return;
      }

      locations = listData
          .map((e) =>
              TrainerLocationItem.fromJson((e as Map).cast<String, dynamic>()))
          .toList();

      isFilterLoading = false;
      notifyListeners();
    } catch (e) {
      log('Trainer locations error: $e');
      isFilterLoading = false;
      filterError = 'Something went wrong';
      notifyListeners();
    }
  }

  // Trainer Horses state
  bool isHorsesLoading = false;
  String? horsesError;
  List<TrainerHorseListItem> trainerHorses = [];
  String horsesListedInfo = 'All Locations';
  String horsesTotalRecords = '';

  // Trainer Races state
  bool isRacesLoading = false;
  String? racesError;
  List<TrainerRaceListItem> trainerRaces = [];
  String racesListedInfo = '';
  String racesTotalRecords = '';

  // Track if API fetched
  bool hasFetchedHorses = false;
  bool hasFetchedRaces = false;

  Future<void> fetchTrainerHorses({
    required String empId,
    required String location,
    String searchValue = '',
    bool force = false,
  }) async {
    if (hasFetchedHorses && !force && searchValue.isEmpty) return;

    try {
      isHorsesLoading = true;
      horsesError = null;
      notifyListeners();

      final res = await api.callApi(
        null,
        'horseList.php',
        'get',
        queryParams: {
          'searchvalue': searchValue,
          'filtertype': '',
          'companyType': '',
          'companyName': '',
          'key_type': 'TRAINERS_HORSES',
          'key_id': location,
          'key_trainer_id': empId,
        },
      );

      if (res is! Response) {
        horsesError = 'Network error';
        isHorsesLoading = false;
        notifyListeners();
        return;
      }

      final dynamic raw = res.data;
      final dynamic decoded = raw is String ? jsonDecode(raw) : raw;

      if (decoded is! List) {
        horsesError = 'Invalid response format';
        isHorsesLoading = false;
        notifyListeners();
        return;
      }

      final items = <TrainerHorseListItem>[];
      for (final e in decoded) {
        if (e is Map) {
          final listedInfo = (e['listedInfo'] ?? '').toString();
          final totalRecordsText = (e['totalrecords'] ?? '').toString();

          if (listedInfo.isNotEmpty) {
            horsesListedInfo = listedInfo;
          }
          if (totalRecordsText.isNotEmpty) {
            horsesTotalRecords = totalRecordsText;
          }

          if (e['itemid'] != null) {
            items.add(TrainerHorseListItem.fromJson(e.cast<String, dynamic>()));
          }
        }
      }

      trainerHorses = items;
      hasFetchedHorses = true;

      isHorsesLoading = false;
      notifyListeners();
    } catch (e) {
      log('Trainer horses error: $e');
      isHorsesLoading = false;
      horsesError = 'Something went wrong';
      notifyListeners();
    }
  }

  Future<void> fetchTrainerRaces({
    required String empId,
    required String location,
    String searchValue = '',
    bool force = false,
  }) async {
    if (hasFetchedRaces && !force && searchValue.isEmpty) return;

    try {
      isRacesLoading = true;
      racesError = null;
      notifyListeners();

      final res = await api.callApi(
        null,
        'racingList.php',
        'get',
        queryParams: {
          'searchvalue': searchValue,
          'filtertype': '',
          'companyName': '',
          'key_type': 'TRAINERS_WINS',
          'key_id': '', // Intentionally blank based on curl reference
          'key_trainer_id': empId,
        },
      );

      if (res is! Response) {
        racesError = 'Network error';
        isRacesLoading = false;
        notifyListeners();
        return;
      }

      final dynamic raw = res.data;
      final dynamic decoded = raw is String ? jsonDecode(raw) : raw;

      if (decoded is! List) {
        racesError = 'Invalid response format';
        isRacesLoading = false;
        notifyListeners();
        return;
      }

      final items = <TrainerRaceListItem>[];
      for (final e in decoded) {
        if (e is Map) {
          final listedInfo = (e['listedInfo'] ?? '').toString();
          final totalRecordsText = (e['totalrecords'] ?? '').toString();

          if (listedInfo.isNotEmpty) {
            racesListedInfo = listedInfo;
          }
          if (totalRecordsText.isNotEmpty) {
            racesTotalRecords = totalRecordsText;
          }

          final out = e['output'];
          if (out is List) {
            for (final raceItem in out) {
              if (raceItem is Map) {
                items.add(TrainerRaceListItem.fromJson(
                    raceItem.cast<String, dynamic>()));
              }
            }
          }
        }
      }

      trainerRaces = items;
      hasFetchedRaces = true;

      isRacesLoading = false;
      notifyListeners();
    } catch (e) {
      log('Trainer races error: $e');
      isRacesLoading = false;
      racesError = 'Something went wrong';
      notifyListeners();
    }
  }

  void resetDetails() {
    isHorsesLoading = false;
    horsesError = null;
    trainerHorses = [];
    horsesListedInfo = 'All Locations';
    horsesTotalRecords = '';
    hasFetchedHorses = false;

    isRacesLoading = false;
    racesError = null;
    trainerRaces = [];
    racesListedInfo = 'All Locations';
    racesTotalRecords = '';
    hasFetchedRaces = false;
  }
}
