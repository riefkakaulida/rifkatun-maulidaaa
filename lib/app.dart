import 'package:flutter/material.dart';
import 'package:aplikasi_lms/core/theme/app_theme.dart';
import 'package:aplikasi_lms/core/constants/app_constants.dart';
import 'package:aplikasi_lms/features/splash/splash_screen.dart';
import 'package:aplikasi_lms/features/auth/login_page.dart';
import 'package:aplikasi_lms/pages/main_wrapper.dart';

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appName,
      theme: AppTheme.lightTheme(),
      debugShowCheckedModeBanner: false,
      initialRoute: AppConstants.splashRoute,
      routes: {
        AppConstants.splashRoute: (context) => const SplashScreen(),
        AppConstants.loginRoute: (context) => const LoginPage(),
        AppConstants.homeRoute: (context) => const MainWrapper(),
      },
    );
  }
}
