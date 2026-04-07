import 'package:flutter/material.dart';

class OrderDetailScreen extends StatelessWidget {
  const OrderDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Nhận nhiều đối số từ arguments và ép kiểu sang Map
    final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;

    final orderId = args?['id'] ?? 0;
    final customerName = args?['name'] ?? 'Unknown Member';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Order Detail - MSSV: 6451071059'),
        centerTitle: true,
        backgroundColor: Colors.brown.shade50,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(32),
                decoration: BoxDecoration(
                  color: Colors.brown.shade50,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.brown, width: 2),
                ),
                child: Column(
                  children: [
                    const Icon(Icons.receipt, size: 64, color: Colors.brown),
                    const SizedBox(height: 24),
                    const Text(
                      'Thông tin chi tiết:',
                      style: TextStyle(fontSize: 18, color: Colors.grey),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Order #$orderId for $customerName',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: Colors.brown,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 48),
              TextButton.icon(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.arrow_back),
                label: const Text('Quay lại danh sách', style: TextStyle(fontSize: 16)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
