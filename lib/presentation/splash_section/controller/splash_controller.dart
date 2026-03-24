import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SplashController extends ChangeNotifier {
  Future<bool> isLoggedIn() async {
    FlutterSecureStorage storage = FlutterSecureStorage();

    final isLogged = await storage.read(key: "login");

    return isLogged == 'true';
  }
}
