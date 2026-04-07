import 'package:flutter/material.dart';
import '../models/course_model.dart';
import '../utils/app_routes.dart';
import '../widgets/course_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Course> allCourses = [
      Course(
        id: '1',
        title: 'Lập trình Flutter từ Zero',
        instructor: 'Sơn Tùng M-TP',
        description: 'Khóa học cung cấp kiến thức nền tảng vững chắc về Flutter và Dart cho người mới bắt đầu...',
        lessons: ['Giới thiệu Flutter', 'Cài đặt môi trường', 'Widget cơ bản', 'State Management'],
        rating: 4.9,
      ),
      Course(
        id: '2',
        title: 'Thiết kế UI/UX hiện đại',
        instructor: 'Đen Vâu',
        description: 'Học cách thiết kế giao diện người dùng đẹp mắt và trải nghiệm người dùng tối ưu trên di động...',
        lessons: ['Nguyên lý thiết kế', 'Sử dụng Figma', 'Color & Typography', 'Prototyping'],
        rating: 4.7,
      ),
      Course(
        id: '3',
        title: 'Backend NestJS Masterclass',
        instructor: 'Suboi',
        description: 'Xây dựng hệ thống backend mạnh mẽ và có khả năng mở rộng tốt với NestJS...',
        lessons: ['Module & Controller', 'Service & Dependency Injection', 'TypeORM', 'Authentication'],
        rating: 4.8,
      ),
    ];

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Học Online - MSSV: 6451071059'),
          centerTitle: true,
          backgroundColor: Colors.blue.shade700,
          foregroundColor: Colors.white,
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.school), text: 'Courses'),
              Tab(icon: Icon(Icons.bookmark), text: 'My Learning'),
            ],
            indicatorColor: Colors.white,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
          ),
        ),
        body: TabBarView(
          children: [
            // Tab Courses
            ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: allCourses.length,
              itemBuilder: (context, index) {
                final course = allCourses[index];
                return CourseCard(
                  course: course,
                  onTap: () {
                    // Navigate to details using Named Route
                    Navigator.pushNamed(
                      context,
                      AppRoutes.courseDetail,
                      arguments: course,
                    );
                  },
                );
              },
            ),
            // Tab My Learning
            const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.auto_stories, size: 80, color: Colors.grey),
                  SizedBox(height: 16),
                  Text('Bạn chưa tham gia khóa học nào!', style: TextStyle(color: Colors.grey, fontSize: 18)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
