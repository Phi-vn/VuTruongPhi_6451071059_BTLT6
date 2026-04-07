import 'package:flutter/material.dart';
import '../views/home_screen.dart';

class AppBai11 extends StatelessWidget {
  const AppBai11({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bài 11: VNExpress Clone',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueGrey),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}
