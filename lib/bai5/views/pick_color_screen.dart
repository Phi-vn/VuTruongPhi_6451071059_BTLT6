import 'package:flutter/material.dart';
import '../models/color_item.dart';

class PickColorScreen extends StatelessWidget {
  const PickColorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<ColorItem> colors = [
      ColorItem(name: 'Red', color: Colors.red),
      ColorItem(name: 'Blue', color: Colors.blue),
      ColorItem(name: 'Green', color: Colors.green),
      ColorItem(name: 'Orange', color: Colors.orange),
      ColorItem(name: 'Purple', color: Colors.purple),
      ColorItem(name: 'Teal', color: Colors.teal),
      ColorItem(name: 'Pink', color: Colors.pink),
      ColorItem(name: 'Amber', color: Colors.amber),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pick Color - MSSV: 6451071059'),
        centerTitle: true,
        backgroundColor: Colors.grey.shade200,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(24),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
        ),
        itemCount: colors.length,
        itemBuilder: (context, index) {
          final item = colors[index];
          return InkWell(
            onTap: () {
              // Trả về màu đã chọn cho màn hình trước đó
              Navigator.pop(context, item.color);
            },
            child: Container(
              decoration: BoxDecoration(
                color: item.color,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Center(
                child: Text(
                  item.name,
                  style: TextStyle(
                    color: item.color.computeLuminance() > 0.5 ? Colors.black : Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
