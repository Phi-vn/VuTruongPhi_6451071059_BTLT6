import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../utils/cart_manager.dart';
import '../widgets/app_drawer.dart';

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  final List<ProductModel> products = [
    ProductModel(id: '1', name: 'iPhone 15 Pro', price: 999, imageUrl: ''),
    ProductModel(id: '2', name: 'MacBook Air M3', price: 1299, imageUrl: ''),
    ProductModel(id: '3', name: 'iPad Pro', price: 799, imageUrl: ''),
    ProductModel(id: '4', name: 'Apple Watch Series 9', price: 399, imageUrl: ''),
    ProductModel(id: '5', name: 'AirPods Pro 2', price: 249, imageUrl: ''),
  ];

  void _showConfirmDialog(ProductModel product) async {
    // Hiển thị AlertDialog (Theo gợi ý đề bài)
    final bool? result = await showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Xác nhận'),
          content: Text('Bạn có chắc muốn thêm "${product.name}" vào giỏ hàng?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false), // Thoát trả về false
              child: const Text('No', style: TextStyle(color: Colors.grey)),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context, true), // Thoát trả về true
              child: const Text('Yes', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ],
        );
      },
    );

    // Nếu người dùng chọn Yes
    if (result == true && mounted) {
      CartManager().addToCart(product);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Đã thêm ${product.name} vào giỏ hàng!'),
          backgroundColor: Colors.green,
          duration: const Duration(seconds: 1),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sản phẩm - MSSV: 6451071059'),
        centerTitle: true,
        backgroundColor: Colors.orange.shade700,
        foregroundColor: Colors.white,
      ),
      drawer: const AppDrawer(),
      body: ListView.builder(
        itemCount: products.length,
        padding: const EdgeInsets.all(16),
        itemBuilder: (context, index) {
          final product = products[index];
          return Card(
            elevation: 3,
            margin: const EdgeInsets.only(bottom: 16),
            child: ListTile(
              leading: const Icon(Icons.phone_iphone, size: 40, color: Colors.orange),
              title: Text(product.name, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('\$${product.price}', style: const TextStyle(color: Colors.redAccent, fontSize: 16)),
              trailing: ElevatedButton(
                onPressed: () => _showConfirmDialog(product),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                child: const Text('Add to Cart', style: TextStyle(color: Colors.white)),
              ),
            ),
          );
        },
      ),
    );
  }
}
