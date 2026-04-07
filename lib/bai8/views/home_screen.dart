import 'package:flutter/material.dart';
import 'confirm_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Confirm Action - MSSV: 6451071059'),
        centerTitle: true,
        backgroundColor: Colors.red.shade50,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.delete_forever, size: 100, color: Colors.red),
            const SizedBox(height: 24),
            const Text(
              'Xóa dữ liệu quan trọng',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.red),
            ),
            const SizedBox(height: 48),
            ElevatedButton.icon(
              onPressed: () async {
                // Chờ kết quả từ màn hình xác nhận
                final bool? result = await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ConfirmScreen()),
                );

                // Hiển thị SnackBar dựa trên kết quả trả về
                if (context.mounted) {
                  String message = (result == true) ? 'Đã xóa thành công!' : 'Hành động đã bị hủy.';
                  Color color = (result == true) ? Colors.green : Colors.red;

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(message),
                      backgroundColor: color,
                      behavior: SnackBarBehavior.floating,
                      duration: const Duration(seconds: 2),
                    ),
                  );
                }
              },
              icon: const Icon(Icons.delete),
              label: const Text('Delete Item', style: TextStyle(fontSize: 18)),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
