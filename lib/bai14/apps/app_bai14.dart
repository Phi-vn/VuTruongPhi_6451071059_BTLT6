import 'package:flutter/material.dart';
import '../utils/app_routes.dart';
import '../views/home_screen.dart';
import '../views/course_detail_screen.dart';

class AppBai14 extends StatelessWidget {
  const AppBai14({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bài 14: Online Learning',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      initialRoute: AppRoutes.home,
      routes: {
        AppRoutes.home: (context) => const HomeScreen(),
        AppRoutes.courseDetail: (context) => const CourseDetailScreen(),
      },
    );
  }
}
