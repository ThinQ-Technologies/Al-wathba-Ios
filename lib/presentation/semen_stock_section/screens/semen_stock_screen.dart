import 'package:flutter/material.dart';
import 'package:alwathba_ios_app/presentation/horse_list_section/screens/horse_list_screen.dart';

class SemenStockScreen extends StatelessWidget {
  const SemenStockScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const HorseListScreen(
      appBarTitle: "Semen Stallion List",
      keyType: "SEMENSTALLIONS",
    );
  }
}
