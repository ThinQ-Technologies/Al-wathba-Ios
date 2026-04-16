import 'dart:developer';

import 'package:alwathba_ios_app/core/constants/app_colors.dart';
import 'package:alwathba_ios_app/core/errors/alwathba_snackbar.dart';
import 'package:alwathba_ios_app/core/routes/route_names.dart';
import 'package:alwathba_ios_app/core/utils/custom_button.dart';
import 'package:alwathba_ios_app/core/utils/spacing.dart';
import 'package:alwathba_ios_app/presentation/login_section/controller/login_controller.dart';
import 'package:alwathba_ios_app/presentation/login_section/widgets/textfield_widget.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController userName = TextEditingController();
  TextEditingController userPass = TextEditingController();

  Future<void> _launchUrl() async {
    final Uri url = Uri.parse('https://www.intigen.in');
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Padding(
        padding: EdgeInsets.only(
          left: 8.0,
          right: 8.0,
          top: 8.0 + MediaQuery.of(context).padding.top,
          bottom: 8.0 + MediaQuery.of(context).padding.bottom,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              // crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Spacing.heightB(25),
                Center(
                  child: Image.asset(
                    'assets/images/app_icon.png',
                    width: 180.w,
                  ),
                ),
                Spacing.heightB(35),
                Container(
                  width: 330.w,
                  padding: EdgeInsetsDirectional.all(15.sp),
                  decoration: BoxDecoration(
                      color: AppColors.grey,
                      border: Border.all(color: AppColors.green),
                      borderRadius: BorderRadius.circular(12.sp)),
                  child: Column(
                    children: [
                      TextfieldWidgets(
                          controller: userName,
                          hintText: 'Enter UserName',
                          prefixIcon: Image.asset('assets/images/login.png')),
                      Spacing.heightB(30),
                      TextfieldWidgets(
                        controller: userPass,
                        prefixIcon: Icon(
                          Icons.lock,
                          color: AppColors.buttonColor,
                        ),
                        hintText: 'Enter Password',
                        isPassword: true,
                      ),
                      Spacing.heightB(30),
                      Consumer<LoginProvider>(builder: (context, data, child) {
                        return CustomButton(
                          color: AppColors.buttonColor,
                          onpress: () async {
                            if (userName.text.isEmpty) {
                              AppSnackbar.showError(
                                  context, "Please Enter Username");
                            } else if (userPass.text.isEmpty) {
                              AppSnackbar.showError(
                                context,
                                "Please Enter Password",
                              );
                            } else {
                              await data.login(userName.text, userPass.text);
                              if (data.isSuccess) {
                                log("its working");
                                HapticFeedback.lightImpact();
                                context.goNamed(
                                    AlwathbaRouteNames.dashboardScreen);
                              } else {
                                AppSnackbar.showError(
                                  context,
                                  data.errorMessage.toString(),
                                );
                              }
                            }
                          },
                          title: 'LOGIN',
                          isLoading: data.isLoading,
                        );
                      })
                    ],
                  ),
                ),
              ],
            ),
            Column(
              children: [
                Image.asset(
                  'assets/images/login2.png',
                  height: 90.h,
                ),
                Text(
                  'Copyright © Intigen Technologies, All Rights Reserved.',
                  style: TextStyle(
                    fontFamily: 'noto serif',
                    fontSize: 14.sp,
                  ),
                ),
                Spacing.heightB(5),
                RichText(
                    text: TextSpan(
                        text: 'powered by Radius ERP ',
                        style: TextStyle(
                          fontSize: 13.sp,
                          fontFamily: 'noto serif',
                          color: Colors.black,
                        ),
                        children: [
                      TextSpan(
                          text: ' www.intigen.in.',
                          recognizer: TapGestureRecognizer()
                            ..onTap = _launchUrl,
                          style: TextStyle(
                            color: Colors.blue,
                            fontSize: 13.sp,
                            fontFamily: 'noto serif',
                          ))
                    ]))
              ],
            ),
          ],
        ),
      ),
    );
  }
}
