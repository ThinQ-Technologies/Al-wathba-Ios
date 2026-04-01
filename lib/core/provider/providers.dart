import 'package:alwathba_ios_app/core/api_services/dio_api_helper.dart';
import 'package:alwathba_ios_app/core/provider/network_connectivity.dart';
import 'package:alwathba_ios_app/presentation/dashboard_section/provider/dashboard_provider.dart';
import 'package:alwathba_ios_app/presentation/horse_list_section/provider/horse_list_provider.dart';
import 'package:alwathba_ios_app/presentation/login_section/controller/login_controller.dart';
import 'package:alwathba_ios_app/presentation/semen_sale_section/controller/semen_management_provider.dart';
import 'package:alwathba_ios_app/presentation/training_section/controller/trainning_provider.dart';
import 'package:alwathba_ios_app/presentation/semen_stock_section/controller/semen_stock_provider.dart';
import 'package:alwathba_ios_app/presentation/races_section/controller/race_provider.dart';
import 'package:alwathba_ios_app/presentation/races_section/controller/race_list_provider.dart';
import 'package:alwathba_ios_app/presentation/semen_horses_collectionm_section/controller/horse_semen_collection_provider.dart';
import 'package:alwathba_ios_app/presentation/breeding_program_section/controller/breeding_program_provider.dart';
import 'package:alwathba_ios_app/presentation/splash_section/controller/splash_controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

final GlobalKey<ScaffoldMessengerState> rootScaffoldMessengerKey =
    GlobalKey<ScaffoldMessengerState>();

class AlwathbaProviders {
  List<SingleChildWidget> getAllProvider(BuildContext context) {
    return [
      ChangeNotifierProvider(
        create: (context) => SplashController(),
      ),
      ChangeNotifierProvider(
        create: (context) => LoginProvider(DioApiHelper()),
      ),
      ChangeNotifierProvider(
        create: (context) => ConnectivityProvider(),
      ),
      ChangeNotifierProvider(
        create: (context) => DashboardProvider(DioApiHelper()),
      ),
      ChangeNotifierProvider(
        create: (context) => HorseListProvider(DioApiHelper(), {}),
      ),
      ChangeNotifierProvider(
        create: (context) => TrainningProvider(
          DioApiHelper(),
          context.read<LoginProvider>().user,
        ),
      ),
      ChangeNotifierProvider(
        create: (context) => SemenStockProvider(DioApiHelper()),
      ),
      ChangeNotifierProvider(
        create: (context) => RaceProvider(DioApiHelper()),
      ),
      ChangeNotifierProvider(
        create: (context) => RaceListProvider(DioApiHelper()),
      ),
      ChangeNotifierProvider(
        create: (context) => HorseSemenCollectionProvider(DioApiHelper()),
      ),
      ChangeNotifierProvider(
        create: (context) => SemenManagementProvider(DioApiHelper()),
      ),
      ChangeNotifierProvider(
        create: (context) => BreedingProgramProvider(DioApiHelper()),
      ),
    ];
  }
}
