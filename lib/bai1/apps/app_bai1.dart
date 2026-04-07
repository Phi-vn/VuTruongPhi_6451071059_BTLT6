import 'package:flutter/material.dart';
import '../utils/app_routes.dart';
import '../views/home_screen.dart';
import '../views/about_screen.dart';

class AppBai1 extends StatelessWidget {
  const AppBai1({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bài 1: Navigation',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      initialRoute: AppRoutes.home,
      routes: {
        AppRoutes.home: (context) => const HomeScreen(),
        AppRoutes.about: (context) => const AboutScreen(),
      },
    );
  }
}
