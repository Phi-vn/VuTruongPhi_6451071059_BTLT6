import 'package:flutter/material.dart';
import '../views/home_screen.dart';

class AppBai9 extends StatelessWidget {
  const AppBai9({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bài 9: Bài Viết',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}
