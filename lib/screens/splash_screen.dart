
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:my_doctor_app/theme/app_theme.dart';

import '../constants/app_cache.dart';
import '../constants/assets.dart';
import '../routing/app_pages.dart';

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}
class _SplashScreenState extends State<SplashScreen> {
  AppCache cache = AppCache();
  @override
  void initState() {
    super.initState();

    Timer(const Duration(seconds: 2), () async {
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual,
          overlays: SystemUiOverlay.values);
      context.go(AppPages.login);
      // bool isLoggedIn = await cache.isUserLoggedIn();
      // if (!mounted) return;
      // if (isLoggedIn) {
      //   context.go(AppPages.bottomBar);
      //
      // } else {
      //   // context.go(AppPages.onboard);
      // }
    });
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: []);
    return Scaffold(
        backgroundColor: const Color(0xFFF7F7F7),
        body: Container(
          height: context.screenHeight,
          width: context.screenWidth,
          child: Image.asset(
            Assets.splash,
            height: context.screenHeight,
            width: context.screenWidth,
            fit: BoxFit.fill,
          ),
        ));
  }
  @override
  void dispose() {
    super.dispose();

  }
}


