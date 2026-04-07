import 'package:flutter/material.dart';
import '../utils/news_data.dart';
import '../widgets/news_list_view.dart';
import '../widgets/app_drawer.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Trang chủ - MSSV: 6451071059'),
          centerTitle: true,
          backgroundColor: Colors.blueGrey,
          foregroundColor: Colors.white,
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Tin mới'),
              Tab(text: 'Tin hot'),
            ],
            indicatorColor: Colors.white,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
          ),
        ),
        drawer: const AppDrawer(),
        body: TabBarView(
          children: [
            NewsListView(articles: NewsData.getByCategory('Trang chủ')),
            NewsListView(articles: NewsData.getByCategory('Trang chủ', onlyHot: true)),
          ],
        ),
      ),
    );
  }
}
