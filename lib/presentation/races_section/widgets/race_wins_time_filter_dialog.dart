import 'dart:convert';

import 'package:alwathba_ios_app/core/api_services/dio_api_helper.dart';
import 'package:alwathba_ios_app/core/utils/custom_text.dart';
import 'package:alwathba_ios_app/core/utils/spacing.dart';
import 'package:alwathba_ios_app/data/model_classes/training_models/trainer_location_item_model.dart';
import 'package:alwathba_ios_app/presentation/login_section/controller/login_controller.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class RaceWinsTimeFilterDialog extends StatefulWidget {
  const RaceWinsTimeFilterDialog({
    super.key,
    required this.api,
    this.recordId = 'RACE',
    this.headValue = '',
  });

  final DioApiHelper api;
  final String recordId;
  final String headValue;

  @override
  State<RaceWinsTimeFilterDialog> createState() =>
      _RaceWinsTimeFilterDialogState();
}

class _RaceWinsTimeFilterDialogState extends State<RaceWinsTimeFilterDialog> {
  final TextEditingController _searchController = TextEditingController();

  bool _isLoading = false;
  String? _error;
  List<TrainerLocationItem> _items = const [];

  @override
  void initState() {
    super.initState();
    Future.microtask(_fetch);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _fetch() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final user = context.read<LoginProvider>().user;

      final res = await widget.api.callApi(
        null,
        'passingvalues.php',
        'get',
        queryParams: {
          'passingtype': 'EmpLocation',
          'userid': user?.userId ?? 'AWS0001',
          'searchValue': '',
          'recordid': widget.recordId,
          'headvalue': widget.headValue,
          'companycode': user?.companyCode ?? '101',
          'companygroupcode': '',
          'appDailyTId': '',
          'roleCode': user?.roleCode ?? 'HORSE MANAGER',
          'userGroup': user?.userGroup ?? '1005',
        },
      );

      if (res is! Response) {
        if (res is Map && res['message'] != null) {
          throw Exception(res['message'].toString());
        }
        throw Exception('Invalid response format');
      }

      final dynamic rawData = res.data;
      final dynamic decoded = rawData is String ? jsonDecode(rawData) : rawData;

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
        throw Exception('Invalid response format');
      }

      _items = listData
          .map((e) =>
              TrainerLocationItem.fromJson((e as Map).cast<String, dynamic>()))
          .toList();

      setState(() {
        _isLoading = false;
        _error = null;
      });
    } catch (_) {
      setState(() {
        _isLoading = false;
        _error = 'Something went wrong';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final query = _searchController.text.trim().toLowerCase();
    final filtered = query.isEmpty
        ? _items
        : _items
            .where((e) => e.lookName.toLowerCase().contains(query))
            .toList();

    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.r),
      ),
      insetPadding: EdgeInsets.symmetric(horizontal: 16.w),
      backgroundColor: Colors.white,
      child: Container(
        width: 375.w,
        height: 500.h,
        padding: EdgeInsets.only(top: 16.h, bottom: 8.h),
        child: Column(
          children: [
            buildsText(
              title: 'Select Time',
              size: 20.sp,
              color: const Color(0xFF7B4B36),
              fontWeight: FontWeight.w500,
            ),
            Spacing.heightB(12),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Container(
                height: 48.h,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade600, width: 1.w),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Row(
                  children: [
                    Spacing.widthB(12),
                    Expanded(
                      child: TextField(
                        controller: _searchController,
                        onChanged: (_) => setState(() {}),
                        style: TextStyle(fontSize: 14.sp),
                        decoration: InputDecoration(
                          hintText: 'Enter Search Keyword. . .',
                          hintStyle: TextStyle(
                            color: Colors.grey.shade500,
                            fontSize: 14.sp,
                          ),
                          border: InputBorder.none,
                          isDense: true,
                          contentPadding: EdgeInsets.zero,
                        ),
                      ),
                    ),
                    Icon(Icons.search,
                        color: const Color(0xFFC29048), size: 24.sp),
                    Spacing.widthB(8),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          _searchController.clear();
                        });
                      },
                      child: Icon(
                        Icons.close,
                        color: Colors.grey.shade400,
                        size: 24.sp,
                      ),
                    ),
                    Spacing.widthB(12),
                  ],
                ),
              ),
            ),
            Spacing.heightB(16),
            Expanded(
              child: _isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : _error != null
                      ? Center(
                          child: buildsText(
                            title: _error ?? 'Something went wrong',
                            size: 14.sp,
                            color: Colors.grey,
                            fontWeight: FontWeight.w400,
                          ),
                        )
                      : filtered.isEmpty
                          ? Center(
                              child: buildsText(
                                title: 'No options found',
                                size: 14.sp,
                                color: Colors.grey,
                                fontWeight: FontWeight.w400,
                              ),
                            )
                          : ListView.separated(
                              itemCount: filtered.length,
                              padding: EdgeInsets.only(
                                top: 8.h,
                                bottom: 16.h,
                              ),
                              separatorBuilder: (_, __) => Divider(
                                height: 1.h,
                                color: Colors.grey.shade300,
                              ),
                              itemBuilder: (context, index) {
                                final item = filtered[index];
                                return InkWell(
                                  onTap: () {
                                    Navigator.of(context)
                                        .pop<String>(item.lookCode);
                                  },
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 16.w,
                                      vertical: 12.h,
                                    ),
                                    child: Row(
                                      children: [
                                        _buildPrefixIcon(item.lookName),
                                        Spacing.widthB(16),
                                        Expanded(
                                          child: Text(
                                            item.lookName,
                                            style: TextStyle(
                                              fontSize: 16.sp,
                                              color: Colors.black87,
                                              fontWeight: FontWeight.w400,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPrefixIcon(String lookName) {
    final name = lookName.trim().toLowerCase();
    if (name == 'all') {
      return Transform.rotate(
        angle: -0.785398,
        child: Icon(
          Icons.arrow_forward,
          color: const Color(0xFF4A7D46),
          size: 24.sp,
        ),
      );
    } else if (name == 'uae') {
      return Image.asset(
        "assets/images/uae_flag.png",
        width: 24.w,
        height: 24.h,
        errorBuilder: (_, __, ___) =>
            Text("🇦🇪", style: TextStyle(fontSize: 22.sp)),
      );
    } else if (name == 'france') {
      return Image.asset(
        "assets/images/france_flag.png",
        width: 24.w,
        height: 24.h,
        errorBuilder: (_, __, ___) =>
            Text("🇫🇷", style: TextStyle(fontSize: 22.sp)),
      );
    }
    return Icon(
      Icons.arrow_forward,
      color: const Color(0xFF8C98A4),
      size: 24.sp,
    );
  }
}
