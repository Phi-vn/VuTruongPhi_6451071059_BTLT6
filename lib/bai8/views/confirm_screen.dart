import 'package:flutter/material.dart';
import '../widgets/custom_confirm_button.dart';

class ConfirmScreen extends StatelessWidget {
  const ConfirmScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Confirm - MSSV: 6451071059'),
        centerTitle: true,
        backgroundColor: Colors.red.shade100,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.warning_amber_rounded, size: 80, color: Colors.orange),
              const SizedBox(height: 24),
              const Text(
                'Bạn có chắc chắn muốn xóa không?',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              const Text(
                'Hành động này không thể hoàn tác.',
                style: TextStyle(color: Colors.grey, fontSize: 16),
              ),
              const SizedBox(height: 48),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  CustomConfirmButton(
                    text: 'Yes',
                    onPressed: () => Navigator.pop(context, true),
                    color: Colors.red,
                  ),
                  CustomConfirmButton(
                    text: 'No',
                    onPressed: () => Navigator.pop(context, false),
                    color: Colors.grey,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
