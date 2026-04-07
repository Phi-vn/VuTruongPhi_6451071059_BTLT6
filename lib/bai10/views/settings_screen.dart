import 'package:flutter/material.dart';
import '../widgets/theme_card.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Nhận dữ liệu theme hiện tại (nếu có truyền từ arguments)
    final ThemeMode? currentTheme = ModalRoute.of(context)?.settings.arguments as ThemeMode?;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings - MSSV: 6451071059'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Chọn chế độ hiển thị:',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            ThemeCard(
              title: 'Chế độ Sáng (Light)',
              icon: Icons.light_mode,
              color: Colors.orange,
              isSelected: currentTheme == ThemeMode.light,
              onTap: () => Navigator.pop(context, ThemeMode.light),
            ),
            const SizedBox(height: 16),
            ThemeCard(
              title: 'Chế độ Tối (Dark)',
              icon: Icons.dark_mode,
              color: Colors.indigo,
              isSelected: currentTheme == ThemeMode.dark,
              onTap: () => Navigator.pop(context, ThemeMode.dark),
            ),
            const SizedBox(height: 32),
            Center(
              child: TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Hủy bỏ', style: TextStyle(fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
