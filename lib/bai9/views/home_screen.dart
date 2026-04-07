import 'package:flutter/material.dart';
import '../models/article_model.dart';
import '../widgets/article_card.dart';
import 'article_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Article> articles = [
      Article(
        title: 'Lập trình Flutter cơ bản',
        content: 'Flutter là một SDK mã nguồn mở dùng để phát triển ứng dụng di động cho cả Android và iOS...',
        author: 'Nguyễn Văn A',
        date: '07/04/2026',
      ),
      Article(
        title: 'Tìm hiểu về Widget trong Flutter',
        content: 'Trong Flutter, mọi thứ đều là Widget. Từ các thành phần giao diện nhỏ nhất đến toàn bộ ứng dụng...',
        author: 'Trần Thị B',
        date: '06/04/2026',
      ),
      Article(
        title: 'Quản lý state với Provider',
        content: 'Provider là một gói quản lý state phổ biến và mạnh mẽ dành cho Flutter, giúp tách biệt logic và giao diện...',
        author: 'Lê Văn C',
        date: '05/04/2026',
      ),
      Article(
        title: 'Xây dựng giao diện responsive',
        content: 'Làm thế nào để ứng dụng của bạn trông tuyệt vời trên cả điện thoại, máy tính bảng và web...',
        author: 'Phạm Thị D',
        date: '04/04/2026',
      ),
      Article(
        title: 'Triển khai bảo mật trong ứng dụng',
        content: 'Bảo mật dữ liệu người dùng là một phần cực kỳ quan trọng trong vòng đời phát triển phần mềm...',
        author: 'Hoàng Văn E',
        date: '03/04/2026',
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Articles - MSSV: 6451071059'),
        centerTitle: true,
        backgroundColor: Colors.blueAccent.shade100,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 16),
        itemCount: articles.length,
        itemBuilder: (context, index) {
          final article = articles[index];
          return ArticleCard(
            article: article,
            onTap: () {
              // Điều hướng sang trang chi tiết bằng MaterialPageRoute (Không dùng Named Routes)
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ArticleScreen(article: article),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
