import 'package:flutter/material.dart';
import '../models/course_model.dart';

class CourseDetailScreen extends StatefulWidget {
  const CourseDetailScreen({super.key});

  @override
  State<CourseDetailScreen> createState() => _CourseDetailScreenState();
}

class _CourseDetailScreenState extends State<CourseDetailScreen> {
  final PageController _pageController = PageController();
  int _activePage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Nhận dữ liệu course từ Named Route arguments
    final Course? course = ModalRoute.of(context)?.settings.arguments as Course?;

    if (course == null) {
      return const Scaffold(body: Center(child: Text('Không tìm thấy khóa học.')));
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('${course.title} - MSSV: 6451071059'),
        centerTitle: true,
        backgroundColor: Colors.blue.shade700,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          // Indicator cho PageView
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildIndicatorItem(0, 'Overview', Icons.info_outline),
                _buildIndicatorItem(1, 'Lessons', Icons.play_lesson),
                _buildIndicatorItem(2, 'Reviews', Icons.star_outline),
              ],
            ),
          ),
          // PageView nội dung chính
          Expanded(
            child: PageView(
              controller: _pageController,
              onPageChanged: (page) {
                setState(() {
                  _activePage = page;
                });
              },
              children: [
                _buildOverviewTab(course),
                _buildLessonsTab(course),
                _buildReviewsTab(course),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // Logic đăng ký khóa học
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue.shade700,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text('Đăng ký ngay!', style: TextStyle(fontSize: 18)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIndicatorItem(int index, String title, IconData icon) {
    bool isActive = _activePage == index;
    return GestureDetector(
      onTap: () {
        _pageController.animateToPage(
          index,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      },
      child: Column(
        children: [
          Icon(icon, color: isActive ? Colors.blue.shade700 : Colors.grey, size: 28),
          const SizedBox(height: 4),
          Text(
            title,
            style: TextStyle(
              color: isActive ? Colors.blue.shade700 : Colors.grey,
              fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          const SizedBox(height: 4),
          Container(
            width: 60,
            height: 3,
            decoration: BoxDecoration(
              color: isActive ? Colors.blue.shade700 : Colors.transparent,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOverviewTab(Course course) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Về khóa học', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Text(
            course.description,
            style: const TextStyle(fontSize: 17, height: 1.6, color: Colors.black87),
          ),
          const SizedBox(height: 24),
          const Text('Giảng viên', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const CircleAvatar(child: Icon(Icons.person)),
            title: Text(course.instructor, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: const Text('Chuyên gia công nghệ & Đào tạo'),
          ),
        ],
      ),
    );
  }

  Widget _buildLessonsTab(Course course) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: course.lessons.length,
      itemBuilder: (context, index) {
        return Card(
          elevation: 2,
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.blue.shade50,
              child: Text('${index + 1}', style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.bold)),
            ),
            title: Text(course.lessons[index], style: const TextStyle(fontWeight: FontWeight.w500)),
            trailing: const Icon(Icons.play_circle_fill, color: Colors.blue),
            onTap: () {},
          ),
        );
      },
    );
  }

  Widget _buildReviewsTab(Course course) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(5, (index) {
              return Icon(
                Icons.star,
                size: 40,
                color: index < 4 ? Colors.amber : Colors.grey.shade300,
              );
            }),
          ),
          const SizedBox(height: 16),
          Text(
            '${course.rating}/5.0',
            style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
          ),
          const Text('Dựa trên đánh giá của học viên', style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}
