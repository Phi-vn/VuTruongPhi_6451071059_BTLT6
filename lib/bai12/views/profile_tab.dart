import 'package:flutter/material.dart';

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Container(
            height: 200,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.green.shade50,
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 50,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.person, size: 60, color: Colors.green),
                ),
                SizedBox(height: 16),
                Text(
                  'Nguyễn Văn A',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                Text('MSSV: 6451071059', style: TextStyle(color: Colors.grey)),
              ],
            ),
          ),
          const SizedBox(height: 24),
          _buildProfileItem(Icons.payment, 'Phương thức thanh toán'),
          _buildProfileItem(Icons.card_giftcard, 'Ưu đãi & Khuyến mãi'),
          _buildProfileItem(Icons.help_outline, 'Trung tâm hỗ trợ'),
          _buildProfileItem(Icons.settings, 'Cài đặt tài khoản'),
          _buildProfileItem(Icons.logout, 'Đăng xuất', isLogout: true),
        ],
      ),
    );
  }

  Widget _buildProfileItem(IconData icon, String title, {bool isLogout = false}) {
    return ListTile(
      leading: Icon(icon, color: isLogout ? Colors.red : Colors.green),
      title: Text(
        title,
        style: TextStyle(color: isLogout ? Colors.red : Colors.black87, fontWeight: isLogout ? FontWeight.bold : FontWeight.normal),
      ),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: () {},
    );
  }
}
