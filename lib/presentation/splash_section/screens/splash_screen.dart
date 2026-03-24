import 'package:alwathba_ios_app/core/routes/route_names.dart';
import 'package:alwathba_ios_app/presentation/login_section/controller/login_controller.dart';
import 'package:alwathba_ios_app/presentation/splash_section/controller/splash_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  bool isLogged = false;

  @override
  void initState() {
    super.initState();
    _initSplash();
  }

  Future<void> _initSplash() async {
    // start animation
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    );

    _scaleAnimation = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween(begin: 0.1, end: 1.1)
            .chain(CurveTween(curve: Curves.easeOut)),
        weight: 70,
      ),
      TweenSequenceItem(
        tween:
            Tween(begin: 1.1, end: 0.8).chain(CurveTween(curve: Curves.easeIn)),
        weight: 30,
      ),
    ]).animate(_controller);

    _controller.forward();

    // wait for both: minimum splash time + login check
    final results = await Future.wait([
      Future.delayed(const Duration(seconds: 3)),
      context.read<SplashController>().isLoggedIn(),
    ]);
    context.read<LoginProvider>().staffDetails();
    isLogged = results[1] as bool;

    if (!mounted) return;

    if (isLogged) {
      context.goNamed(AlwathbaRouteNames.dashboardScreen);
    } else {
      context.goNamed(AlwathbaRouteNames.loginScreen);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ScaleTransition(
          scale: _scaleAnimation,
          child: Image.asset(
            'assets/images/app_icon.png',
            width: 280.w,
          ),
        ),
      ),
    );
  }
}
