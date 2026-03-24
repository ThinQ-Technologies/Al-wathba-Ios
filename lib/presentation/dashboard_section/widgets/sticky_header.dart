import 'package:alwathba_ios_app/core/routes/route_names.dart';
import 'package:alwathba_ios_app/core/utils/custom_text.dart';
import 'package:alwathba_ios_app/presentation/login_section/controller/login_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:alwathba_ios_app/core/routes/route_names.dart';
import 'package:alwathba_ios_app/core/utils/custom_text.dart';
import 'package:alwathba_ios_app/presentation/login_section/controller/login_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class StickyHeaderWidget extends StatelessWidget {
  const StickyHeaderWidget({super.key});

  static const _storage = FlutterSecureStorage();

  Future<void> _logout(BuildContext context) async {
    await _storage.deleteAll();
    context.goNamed(AlwathbaRouteNames.loginScreen);
  }

  void _showLogoutDialog(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isDismissible: false,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.all(20.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                height: 5.h,
                width: 60.w,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(10.r),
                ),
              ),
              SizedBox(height: 20.h),
              Icon(Icons.power_settings_new, size: 48.sp, color: Colors.red),
              SizedBox(height: 12.h),
              Text('Logout',
                  style:
                      TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold)),
              SizedBox(height: 8.h),
              Text(
                'Are you sure you want to logout from your account?',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 13.sp, color: Colors.grey[600]),
              ),
              SizedBox(height: 20.h),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Cancel'),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () async {
                        Navigator.pop(context);
                        await _logout(context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                      ),
                      child: buildsText(title: "Logout", color: Colors.white),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12.h),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80.h,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(16.sp),
          bottomRight: Radius.circular(16.sp),
        ),
        gradient: const LinearGradient(
          colors: [Color(0xff0B3D2E), Color(0xff1E6F52)],
        ),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 22.r,
            backgroundColor: Colors.white,
            backgroundImage: const AssetImage('assets/images/app_icon.png'),
          ),
          SizedBox(width: 12.w),
          Consumer<LoginProvider>(builder: (context, data, child) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(data.staffName ?? "",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.bold)),
                Text(data.staffRole ?? 'Managing Director',
                    style: TextStyle(color: Colors.white70, fontSize: 11.sp)),
              ],
            );
          }),
          const Spacer(),
          GestureDetector(
            onTap: () => _showLogoutDialog(context),
            child: Container(
              padding: EdgeInsets.all(8.w),
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.power_settings_new, color: Colors.black),
            ),
          ),
        ],
      ),
    );
  }
}
