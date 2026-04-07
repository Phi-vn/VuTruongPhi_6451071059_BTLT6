import 'package:flutter/material.dart';
import '../utils/app_routes.dart';
import '../views/home_screen.dart';
import '../views/page1_screen.dart';
import '../views/page2_screen.dart';

class AppBai6 extends StatelessWidget {
  const AppBai6({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bài 6: Navigation Stack',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      initialRoute: AppRoutes.home,
      routes: {
        AppRoutes.home: (context) => const HomeScreen(),
        AppRoutes.page1: (context) => const Page1Screen(),
        AppRoutes.page2: (context) => const Page2Screen(),
      },
    );
  }
}
