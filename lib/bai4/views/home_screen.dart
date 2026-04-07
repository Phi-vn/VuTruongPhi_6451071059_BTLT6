import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../widgets/product_card.dart';
import 'detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Product> products = [
      Product(
        name: 'iPhone 15 Pro',
        price: 999.99,
        description: 'Mẫu iPhone mới nhất với khung Titan và chip A17 Pro mạnh mẽ bậc nhất.',
      ),
      Product(
        name: 'Samsung Galaxy S24 Ultra',
        price: 1199.99,
        description: 'Điện thoại Android cao cấp với bút S-Pen tích hợp và camera zoom 100x.',
      ),
      Product(
        name: 'iPad Pro M2',
        price: 799.00,
        description: 'Chiếc iPad mạnh mẽ nhất phục vụ công việc đồ họa và chỉnh sửa video chuyên nghiệp.',
      ),
      Product(
        name: 'MacBook Air M3',
        price: 1099.00,
        description: 'Laptop mỏng nhẹ, pin trâu và hiệu năng vượt trội với chip Apple Silicone mới.',
      ),
      Product(
        name: 'Apple Watch Series 9',
        price: 399.00,
        description: 'Đồng hồ thông minh hỗ trợ theo dõi sức khỏe và luyện tập thể thao hoàn hảo.',
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Products - MSSV: 6451071059'),
        centerTitle: true,
        backgroundColor: Colors.orange.shade100,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 16),
        itemCount: products.length,
        itemBuilder: (context, index) {
          final p = products[index];
          return ProductCard(
            product: p,
            onTap: () {
              // Điều hướng sang trang chi tiết bằng MaterialPageRoute và truyền dữ liệu
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => DetailScreen(product: p)),
              );
            },
          );
        },
      ),
    );
  }
}
