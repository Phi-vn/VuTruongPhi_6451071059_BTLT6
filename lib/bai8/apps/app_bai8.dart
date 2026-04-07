import 'package:flutter/material.dart';
import '../views/home_screen.dart';

class AppBai8 extends StatelessWidget {
  const AppBai8({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bài 8: Confirmation Screen',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.red),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}
