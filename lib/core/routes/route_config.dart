import 'package:alwathba_ios_app/core/routes/route_names.dart';
import 'package:alwathba_ios_app/core/utils/transitions.dart';
import 'package:alwathba_ios_app/presentation/broodmares_section/screens/broodmares_screen.dart';
import 'package:alwathba_ios_app/presentation/dashboard_section/screens/dashboard_screen.dart';
import 'package:alwathba_ios_app/presentation/foaled_section/screens/foaled_screen.dart';
import 'package:alwathba_ios_app/presentation/horse_list_section/screens/horse_list_screen.dart';
import 'package:alwathba_ios_app/presentation/login_section/screen/login_screen.dart';
import 'package:alwathba_ios_app/presentation/races_section/screens/races_screen.dart';
import 'package:alwathba_ios_app/presentation/semen_horses_collectionm_section/screens/horse_semen_collection.dart';
import 'package:alwathba_ios_app/presentation/semen_purchase_section/screens/semen_purchase_screen.dart';
import 'package:alwathba_ios_app/presentation/semen_sale_section/screens/semen_sales_screen.dart';
import 'package:alwathba_ios_app/presentation/semen_stock_section/screens/semen_stock_screen.dart';
import 'package:alwathba_ios_app/presentation/semen_transfer_section/screens/semen_transfer_screen.dart';
import 'package:alwathba_ios_app/presentation/breeding_program_section/screens/breeding_program_screen.dart';
import 'package:alwathba_ios_app/presentation/splash_section/screens/splash_screen.dart';
import 'package:alwathba_ios_app/presentation/stud_stallion/screens/stud_stallion_screen.dart';
import 'package:alwathba_ios_app/presentation/training_section/screens/training_details_section/training_details_screen.dart';
import 'package:alwathba_ios_app/presentation/training_section/screens/training_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AlWathbaRouteConfig {
  static GoRouter route = GoRouter(initialLocation: '/', routes: [
    GoRoute(
      path: '/',
      name: AlwathbaRouteNames.splashScreen,
      pageBuilder: (context, state) {
        return MaterialPage(
          child: SplashScreen(),
        );
      },
    ),
    GoRoute(
      path: '/loginScreen',
      name: AlwathbaRouteNames.loginScreen,
      pageBuilder: (context, state) {
        return CustomTransitionPage(
            child: const LoginScreen(),
            transitionDuration: const Duration(milliseconds: 350),
            transitionsBuilder: ScreenTransitions().slideTransitionRightToLeft);
      },
    ),
    GoRoute(
      path: '/dashboard',
      name: AlwathbaRouteNames.dashboardScreen,
      pageBuilder: (context, state) {
        return CustomTransitionPage(
            child: const DashboardScreen(),
            transitionDuration: const Duration(milliseconds: 350),
            transitionsBuilder: ScreenTransitions().slideTransitionRightToLeft);
      },
    ),
    GoRoute(
      path: '/horseListScreen',
      name: AlwathbaRouteNames.horseListScreen,
      pageBuilder: (context, state) {
        return CustomTransitionPage(
            child: const HorseListScreen(),
            transitionDuration: const Duration(milliseconds: 350),
            transitionsBuilder: ScreenTransitions().slideTransitionRightToLeft);
      },
    ),
    GoRoute(
      path: '/broodmaresScreen',
      name: AlwathbaRouteNames.broodmaresListScreen,
      pageBuilder: (context, state) {
        return CustomTransitionPage(
            child: const BroodmaresScreen(),
            transitionDuration: const Duration(milliseconds: 350),
            transitionsBuilder: ScreenTransitions().slideTransitionRightToLeft);
      },
    ),
    GoRoute(
      path: '/studStallionScreen',
      name: AlwathbaRouteNames.studStallionListScreen,
      pageBuilder: (context, state) {
        return CustomTransitionPage(
            child: const StudStallionScreen(),
            transitionDuration: const Duration(milliseconds: 350),
            transitionsBuilder: ScreenTransitions().slideTransitionRightToLeft);
      },
    ),
    GoRoute(
      path: '/trainingScreen',
      name: AlwathbaRouteNames.traingScreen,
      pageBuilder: (context, state) {
        return CustomTransitionPage(
            child: const TrainingScreen(),
            transitionDuration: const Duration(milliseconds: 350),
            transitionsBuilder: ScreenTransitions().slideTransitionRightToLeft);
      },
    ),
    GoRoute(
      path: '/semenStockScreen',
      name: AlwathbaRouteNames.semenStockScreen,
      pageBuilder: (context, state) {
        return CustomTransitionPage(
            child: const SemenStockScreen(),
            transitionDuration: const Duration(milliseconds: 350),
            transitionsBuilder: ScreenTransitions().slideTransitionRightToLeft);
      },
    ),
    GoRoute(
      path: '/foaledScreen',
      name: AlwathbaRouteNames.foaledScreen,
      pageBuilder: (context, state) {
        return CustomTransitionPage(
            child: const FoaledScreen(),
            transitionDuration: const Duration(milliseconds: 350),
            transitionsBuilder: ScreenTransitions().slideTransitionRightToLeft);
      },
    ),
    GoRoute(
      path: '/trainingDetailsScreen',
      name: AlwathbaRouteNames.trainingDetailsScreen,
      pageBuilder: (context, state) {
        final args = state.extra as Map<String, dynamic>? ?? {};
        final keyType = state.pathParameters['keyType'] ?? '';
        return CustomTransitionPage(
            child: TrainersDetailsScreen(args: args, keyType: keyType),
            transitionDuration: const Duration(milliseconds: 350),
            transitionsBuilder: ScreenTransitions().slideTransitionRightToLeft);
      },
    ),
    GoRoute(
      path: '/racesScreen',
      name: AlwathbaRouteNames.racesScreen,
      pageBuilder: (context, state) {
        final args = state.extra as String? ?? '';
        return CustomTransitionPage(
            child: RaceListScreen(
              keyType: args,
            ),
            transitionDuration: const Duration(milliseconds: 350),
            transitionsBuilder: ScreenTransitions().slideTransitionRightToLeft);
      },
    ),
    GoRoute(
      path: '/semenCollectionScreen',
      name: AlwathbaRouteNames.semenCollectionScreen,
      pageBuilder: (context, state) {
        return CustomTransitionPage(
            child: HorseSemenCollectionScreen(),
            transitionDuration: const Duration(milliseconds: 350),
            transitionsBuilder: ScreenTransitions().slideTransitionRightToLeft);
      },
    ),
    GoRoute(
      path: '/semenSalesScreen',
      name: AlwathbaRouteNames.semenSalesScreen,
      pageBuilder: (context, state) {
        return CustomTransitionPage(
            child: const SemenSalesScreen(),
            transitionDuration: const Duration(milliseconds: 350),
            transitionsBuilder: ScreenTransitions().slideTransitionRightToLeft);
      },
    ),
    GoRoute(
      path: '/semenPurchaseScreen',
      name: AlwathbaRouteNames.semenPurchaseScreen,
      pageBuilder: (context, state) {
        return CustomTransitionPage(
            child: const SemenPurchaseScreen(),
            transitionDuration: const Duration(milliseconds: 350),
            transitionsBuilder: ScreenTransitions().slideTransitionRightToLeft);
      },
    ),
    GoRoute(
      path: '/semenTransferScreen',
      name: AlwathbaRouteNames.semenTransferScreen,
      pageBuilder: (context, state) {
        return CustomTransitionPage(
            child: const SemenTransferScreen(),
            transitionDuration: const Duration(milliseconds: 350),
            transitionsBuilder: ScreenTransitions().slideTransitionRightToLeft);
      },
    ),
    GoRoute(
      path: '/embryoTransferScreen',
      name: AlwathbaRouteNames.embryoTransferScreen,
      pageBuilder: (context, state) {
        return CustomTransitionPage(
            child: const BreedingProgramScreen(
              title: "Embryo Transfer",
              keyType: "EMBRYO_TRANSFER",
            ),
            transitionDuration: const Duration(milliseconds: 350),
            transitionsBuilder: ScreenTransitions().slideTransitionRightToLeft);
      },
    ),
    GoRoute(
      path: '/naturalCoveringScreen',
      name: AlwathbaRouteNames.naturalCoveringScreen,
      pageBuilder: (context, state) {
        return CustomTransitionPage(
            child: const BreedingProgramScreen(
              title: "Natural Covering",
              keyType: "NATURAL_COVERING",
            ),
            transitionDuration: const Duration(milliseconds: 350),
            transitionsBuilder: ScreenTransitions().slideTransitionRightToLeft);
      },
    ),
    GoRoute(
      path: '/artificialInseminationScreen',
      name: AlwathbaRouteNames.artificialInseminationScreen,
      pageBuilder: (context, state) {
        return CustomTransitionPage(
            child: const BreedingProgramScreen(
              title: "Artificial Insemination",
              keyType: "ARTIFICIAL_INSEMINATION",
            ),
            transitionDuration: const Duration(milliseconds: 350),
            transitionsBuilder: ScreenTransitions().slideTransitionRightToLeft);
      },
    ),
  ]);
}
