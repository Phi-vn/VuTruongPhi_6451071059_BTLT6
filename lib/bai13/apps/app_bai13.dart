import 'package:flutter/material.dart';
import '../views/products_screen.dart';

class AppBai13 extends StatelessWidget {
  const AppBai13({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bài 13: Shopping App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
        useMaterial3: true,
      ),
      home: const ProductsScreen(),
    );
  }
}
