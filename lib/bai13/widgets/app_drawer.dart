import 'package:flutter/material.dart';
import '../views/products_screen.dart';
import '../views/cart_screen.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          UserAccountsDrawerHeader(
            accountName: const Text('Shopping App'),
            accountEmail: const Text('MSSV: 6451071059'),
            currentAccountPicture: const CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(Icons.shopping_bag, color: Colors.orange, size: 40),
            ),
            decoration: BoxDecoration(
              color: Colors.orange.shade700,
            ),
          ),
          ListTile(
            leading: const Icon(Icons.list),
            title: const Text('Danh sách Sản phẩm'),
            onTap: () {
              Navigator.pop(context); // Đóng Drawer
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const ProductsScreen()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.shopping_cart),
            title: const Text('Giỏ hàng của tôi'),
            onTap: () {
              Navigator.pop(context); // Đóng Drawer
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const CartScreen()),
              );
            },
          ),
        ],
      ),
    );
  }
}
