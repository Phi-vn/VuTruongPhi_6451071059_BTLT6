import 'package:flutter/material.dart';
import '../utils/app_routes.dart';

class HomeScreen extends StatefulWidget {
  final ThemeMode currentTheme;
  final Function(ThemeMode) onThemeChanged;

  const HomeScreen({
    super.key,
    required this.currentTheme,
    required this.onThemeChanged,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final isDark = widget.currentTheme == ThemeMode.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Home - MSSV: 6451071059'),
        centerTitle: true,
        backgroundColor: isDark ? Colors.indigo.shade800 : Colors.indigo.shade100,
        foregroundColor: isDark ? Colors.white : Colors.indigo.shade900,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isDark ? Icons.dark_mode : Icons.light_mode,
              size: 100,
              color: isDark ? Colors.indigoAccent : Colors.orangeAccent,
            ),
            const SizedBox(height: 24),
            Text(
              'Giao diện hiện tại: ${isDark ? "Tối (Dark Mode)" : "Sáng (Light Mode)"}',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 48),
            ElevatedButton.icon(
              onPressed: () async {
                // Điều hướng sang trang Settings bằng Named Route và truyền theme hiện tại
                final ThemeMode? selectedTheme = await Navigator.pushNamed(
                  context,
                  AppRoutes.settings,
                  arguments: widget.currentTheme,
                );

                // Nếu người dùng chọn theme mới thì cập nhật giao diện
                if (selectedTheme != null && mounted) {
                  widget.onThemeChanged(selectedTheme);
                }
              },
              icon: const Icon(Icons.palette),
              label: const Text('Change Theme', style: TextStyle(fontSize: 18)),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
