import 'package:flutter/material.dart';
import '../utils/app_routes.dart';
import '../views/login_screen.dart';
import '../views/settings_screen.dart';

class AppBai15 extends StatelessWidget {
  const AppBai15({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bài 15 - App Cài Đặt',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      initialRoute: AppRoutes.login,
      routes: {
        AppRoutes.login: (context) => const LoginScreen(),
        AppRoutes.settings: (context) => const SettingsScreen(),
      },
    );
  }
}
