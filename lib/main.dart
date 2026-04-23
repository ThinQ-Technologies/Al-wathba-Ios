import 'package:alwathba_ios_app/core/constants/app_colors.dart';
import 'package:alwathba_ios_app/core/provider/network_connectivity.dart';
import 'package:alwathba_ios_app/core/provider/providers.dart';
import 'package:alwathba_ios_app/core/routes/route_config.dart';
import 'package:alwathba_ios_app/core/utils/network_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import 'package:flutter/services.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // Force portrait mode
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      systemNavigationBarColor: Colors.transparent,
      systemNavigationBarDividerColor: Colors.transparent,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );
  runApp(const AlWathbaApp());
}

class AlWathbaApp extends StatelessWidget {
  const AlWathbaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: AlwathbaProviders().getAllProvider(context),
      child: ScreenUtilInit(
        designSize: const Size(375, 812),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) {
          return Consumer<ConnectivityProvider>(
            builder: (context, net, _) {
              return MaterialApp.router(
                debugShowCheckedModeBanner: false,
                title: 'Al Wathba Stables',
                theme: ThemeData(
                  useMaterial3: true,
                  scaffoldBackgroundColor: AppColors.scaffoldColor,
                ),

                // 🔥 Global Network Gate
                routerConfig: net.isOnline ? AlWathbaRouteConfig.route : null,

                builder: (context, routerChild) {
                  if (!net.isOnline) {
                    return NoInternetScreen(
                      onRetry: () {},
                    );
                  }
                  return routerChild!;
                },
              );
            },
          );
        },
      ),
    );
  }
}
