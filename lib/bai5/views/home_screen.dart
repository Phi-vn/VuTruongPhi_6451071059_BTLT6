import 'package:flutter/material.dart';
import 'pick_color_screen.dart';
import '../widgets/color_preview_box.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Color _currentColor = Colors.blue;

  Future<void> _pickColor() async {
    // Chờ kết quả trả về từ màn hình PickColorScreen
    final Color? selectedColor = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const PickColorScreen()),
    );

    // Nếu người dùng có chọn màu thì cập nhật trạng thái
    if (selectedColor != null && mounted) {
      setState(() {
        _currentColor = selectedColor;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Color Picker - MSSV: 6451071059'),
        centerTitle: true,
        backgroundColor: _currentColor.withOpacity(0.2),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Màu hiện tại:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            ColorPreviewBox(color: _currentColor),
            const SizedBox(height: 48),
            ElevatedButton.icon(
              onPressed: _pickColor,
              icon: const Icon(Icons.colorize),
              label: const Text('Pick Color'),
              style: ElevatedButton.styleFrom(
                backgroundColor: _currentColor,
                foregroundColor: _currentColor.computeLuminance() > 0.5 ? Colors.black : Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
