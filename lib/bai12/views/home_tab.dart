import 'package:flutter/material.dart';
import '../models/trip_model.dart';
import 'trip_detail_screen.dart';

class HomeTab extends StatefulWidget {
  const HomeTab({super.key});

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final String _pickup = '123 Đường ABC, Quận 1';
  final String _destination = '456 Đường XYZ, Quận 7';

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextPage() {
    _pageController.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void _confirmBooking() {
    final trip = TripModel(
      pickupLocation: _pickup,
      destinationLocation: _destination,
      driverName: 'Nguyễn Văn Tài',
      carPlate: '51G-123.45',
      price: 55000,
    );

    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => TripDetailScreen(trip: trip)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Bước hiện tại (Indicator)
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(3, (index) {
              return Container(
                width: 40,
                height: 8,
                margin: const EdgeInsets.symmetric(horizontal: 4),
                decoration: BoxDecoration(
                  color: _currentPage == index ? Colors.green : Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(4),
                ),
              );
            }),
          ),
        ),
        // PageView nội dung
        Expanded(
          child: PageView(
            controller: _pageController,
            onPageChanged: (int page) {
              setState(() {
                _currentPage = page;
              });
            },
            children: [
              _buildPage(
                'Bước 1: Chọn điểm đón',
                Icons.location_on,
                'Điểm đón hiện tại:',
                _pickup,
                'Tiếp theo',
                _nextPage,
              ),
              _buildPage(
                'Bước 2: Chọn điểm đến',
                Icons.flag,
                'Điểm đến dự kiến:',
                _destination,
                'Tiếp theo',
                _nextPage,
              ),
              _buildPage(
                'Bước 3: Xác nhận đặt xe',
                Icons.verified,
                'Tổng kết chuyến đi:',
                'Từ: $_pickup\nĐến: $_destination\nGiá: 55.000đ',
                'Confirm',
                _confirmBooking,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPage(String title, IconData icon, String label, String value, String btnText, VoidCallback onBtnPressed) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 80, color: Colors.green),
          const SizedBox(height: 24),
          Text(title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(color: Colors.grey)),
                const SizedBox(height: 8),
                Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
              ],
            ),
          ),
          const SizedBox(height: 48),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: onBtnPressed,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: Text(btnText, style: const TextStyle(fontSize: 18)),
            ),
          ),
        ],
      ),
    );
  }
}
