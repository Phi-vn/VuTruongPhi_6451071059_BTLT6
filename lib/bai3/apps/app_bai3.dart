import 'package:flutter/material.dart';
import '../views/home_screen.dart';

class AppBai3 extends StatelessWidget {
  const AppBai3({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bài 3: Settings Screen (No Named Routes)',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}
