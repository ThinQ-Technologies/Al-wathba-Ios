import 'dart:convert';
import 'dart:developer';

import 'package:alwathba_ios_app/core/api_services/dio_api_helper.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class SemenStockDetailsItem {
  final Map<String, dynamic> rawData;

  SemenStockDetailsItem(this.rawData);

  String get date {
    for (var k in [
      'batchNo',
      'batch_no',
      'doc_date',
      'date',
      'stock_date',
      'docdate',
      'docDate'
    ]) {
      if (rawData[k] != null && rawData[k].toString().isNotEmpty)
        return rawData[k].toString();
    }
    return '';
  }

  String get refId {
    for (var k in ['straw_ref', 'ref_no', 'id', 'strawRef', 'stallion_id']) {
      if (rawData[k] != null && rawData[k].toString().isNotEmpty)
        return rawData[k].toString();
    }
    return '';
  }

  String get containerNo {
    for (var k in [
      'container_no',
      'ContainerNo',
      'containerNo',
      'container',
      'containerno',
      'Container'
    ]) {
      if (rawData[k] != null && rawData[k].toString().isNotEmpty)
        return rawData[k].toString();
    }
    return '-';
  }

  String get canisterNo {
    for (var k in [
      'canister_no',
      'CanisterNo',
      'canisterNo',
      'canister',
      'canisterno',
      'Canister'
    ]) {
      if (rawData[k] != null && rawData[k].toString().isNotEmpty)
        return rawData[k].toString();
    }
    return '-';
  }

  String get noOfStraws {
    for (var k in [
      'noofStraws',
      'NoOfStraws',
      'noOfStraws',
      'qty',
      'straws',
      'no_of_straws',
      'Straws'
    ]) {
      if (rawData[k] != null && rawData[k].toString().isNotEmpty)
        return rawData[k].toString();
    }
    return '-';
  }

  String get debugDump => rawData.toString();
}

class SemenStockProvider extends ChangeNotifier {
  final DioApiHelper api;

  SemenStockProvider(this.api);

  final Map<String, List<SemenStockDetailsItem>> _tabData = {};
  final Map<String, bool> _tabLoading = {};
  final Map<String, String?> _tabErrors = {};

  List<SemenStockDetailsItem> dataForTab(String tabKey, String keyId) =>
      _tabData['${tabKey}_$keyId'] ?? [];
  bool isLoadingForTab(String tabKey, String keyId) =>
      _tabLoading['${tabKey}_$keyId'] ?? false;
  String? errorForTab(String tabKey, String keyId) =>
      _tabErrors['${tabKey}_$keyId'];

  Future<void> fetchSemenStock(String tabKey,
      {required String keyId,
      required String loc,
      bool forceRefresh = false}) async {
    final cacheKey = '${tabKey}_$keyId';

    if (!forceRefresh && dataForTab(tabKey, keyId).isNotEmpty) {
      return;
    }

    try {
      _tabLoading[cacheKey] = true;
      _tabErrors[cacheKey] = null;
      notifyListeners();

      final keyType =
          (tabKey == 'FRANCE') ? 'SEMMEN_STOCK_FRANCE' : 'SEMMEN_STOCK_UAE';

      final queryParams = {
        'searchvalue': '',
        'filtertype': '',
        'companyType': '',
        'companyName': '',
        'key_type': keyType,
        'key_id': keyId,
      };

      final res = await api.callApi(
        null,
        'stockList.php',
        'get',
        queryParams: queryParams,
      );

      if (res is! Response) {
        _tabErrors[cacheKey] = 'Network error';
        _tabLoading[cacheKey] = false;
        notifyListeners();
        return;
      }

      final dynamic raw = res.data;
      log('SEMEN STOCK RAW RESP: $raw');
      final dynamic decoded = raw is String ? jsonDecode(raw) : raw;

      if (decoded is! List) {
        _tabErrors[cacheKey] = 'Invalid response format';
        _tabLoading[cacheKey] = false;
        notifyListeners();
        return;
      }

      final list = decoded.cast<dynamic>();
      final items = <SemenStockDetailsItem>[];

      for (final e in list) {
        if (e is Map) {
          final out = e['output'];
          if (out is List && out.isNotEmpty) {
            for (final nested in out) {
              if (nested is Map) {
                items
                    .add(SemenStockDetailsItem(nested.cast<String, dynamic>()));
              }
            }
          } else if (e.isNotEmpty) {
            // If there is no output array, add it directly.
            items.add(SemenStockDetailsItem(e.cast<String, dynamic>()));
          }
        }
      }

      _tabData[cacheKey] = items;
      _tabLoading[cacheKey] = false;
      notifyListeners();
    } catch (e) {
      log('SemenStockProvider error: $e');
      _tabLoading[cacheKey] = false;
      _tabErrors[cacheKey] = 'Something went wrong';
      notifyListeners();
    }
  }

  void resetDetails() {
    _tabData.clear();
    _tabErrors.clear();
    _tabLoading.clear();
  }
}
