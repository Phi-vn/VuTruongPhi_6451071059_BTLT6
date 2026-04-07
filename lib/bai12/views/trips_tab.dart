import 'package:flutter/material.dart';

class TripsTab extends StatelessWidget {
  const TripsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.history, size: 80, color: Colors.blueGrey),
          SizedBox(height: 16),
          Text(
            'Lịch sử chuyến đi',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.blueGrey),
          ),
          SizedBox(height: 8),
          Text(
            'Bạn chưa có chuyến đi nào gần đây.',
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
