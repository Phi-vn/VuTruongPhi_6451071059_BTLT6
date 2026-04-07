import 'package:flutter/material.dart';
import '../utils/app_routes.dart';
import '../widgets/order_button.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Orders - MSSV: 6451071059'),
        centerTitle: true,
        backgroundColor: Colors.brown.shade100,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.shopping_cart, size: 80, color: Colors.brown),
            const SizedBox(height: 16),
            const Text(
              'Danh sách Đơn hàng',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.brown),
            ),
            const SizedBox(height: 48),
            OrderButton(
              text: 'View Order #101 (Alice)',
              onPressed: () {
                // Truyền nhiều đối số thông qua Map
                Navigator.pushNamed(
                  context,
                  AppRoutes.orderDetail,
                  arguments: {'id': 101, 'name': 'Alice'},
                );
              },
            ),
            const SizedBox(height: 16),
            OrderButton(
              text: 'View Order #102 (Bob)',
              onPressed: () {
                Navigator.pushNamed(
                  context,
                  AppRoutes.orderDetail,
                  arguments: {'id': 102, 'name': 'Bob'},
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
