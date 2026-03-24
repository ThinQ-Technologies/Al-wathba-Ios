import 'package:flutter/material.dart';
import 'package:alwathba_ios_app/presentation/horse_list_section/screens/horse_list_screen.dart';

class StudStallionScreen extends StatelessWidget {
  const StudStallionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const HorseListScreen(
      appBarTitle: "Stud Stallion",
      keyType: "STUDSTALLIONS",
    );
  }
}
