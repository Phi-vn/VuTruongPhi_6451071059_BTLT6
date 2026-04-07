import 'package:flutter/material.dart';
import '../widgets/custom_button.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings - MSSV: 6451071059'),
        centerTitle: true,
        backgroundColor: Colors.teal.shade50,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.settings,
              size: 100,
              color: Colors.teal,
            ),
            const SizedBox(height: 24),
            const Text(
              'Đây là màn hình Cài đặt',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.teal,
              ),
            ),
            const SizedBox(height: 16),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 40),
              child: Text(
                'Bạn đã chuyển sang trang này bằng MaterialPageRoute mà không cần dùng tên route.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            ),
            const SizedBox(height: 48),
            CustomButton(
              text: 'Back',
              onPressed: () {
                Navigator.pop(context);
              },
              color: Colors.teal.shade400,
            ),
          ],
        ),
      ),
    );
  }
}
