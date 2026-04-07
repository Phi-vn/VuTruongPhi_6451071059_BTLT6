import 'package:flutter/material.dart';
import '../views/home_screen.dart';

class AppBai5 extends StatelessWidget {
  const AppBai5({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bài 5: Color Picker',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}
