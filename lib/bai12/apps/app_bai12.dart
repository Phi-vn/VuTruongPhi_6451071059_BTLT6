import 'package:flutter/material.dart';
import '../views/main_nav_screen.dart';

class AppBai12 extends StatelessWidget {
  const AppBai12({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bài 12: Ride App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
      home: const MainNavScreen(),
    );
  }
}
