import 'package:flutter/material.dart';
import '../utils/app_routes.dart';
import '../views/home_screen.dart';
import '../views/order_detail_screen.dart';

class AppBai7 extends StatelessWidget {
  const AppBai7({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bài 7: Order Detail',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.brown),
        useMaterial3: true,
      ),
      initialRoute: AppRoutes.home,
      routes: {
        AppRoutes.home: (context) => const HomeScreen(),
        AppRoutes.orderDetail: (context) => const OrderDetailScreen(),
      },
    );
  }
}
