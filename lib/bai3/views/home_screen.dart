import 'package:flutter/material.dart';
import '../widgets/custom_button.dart';
import 'settings_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home - MSSV: 6451071059'),
        centerTitle: true,
        backgroundColor: Colors.teal.shade100,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Màn hình chính (Bài 3)',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.teal,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Điều hướng không dùng Named Route',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 48),
            CustomButton(
              text: 'Go to Settings',
              onPressed: () {
                // Điều hướng bằng MaterialPageRoute
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const SettingsScreen()),
                );
              },
              color: Colors.teal.shade600,
            ),
          ],
        ),
      ),
    );
  }
}
