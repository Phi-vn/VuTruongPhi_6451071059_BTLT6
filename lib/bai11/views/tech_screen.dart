import 'package:flutter/material.dart';
import '../utils/news_data.dart';
import '../widgets/news_list_view.dart';
import '../widgets/app_drawer.dart';

class TechScreen extends StatelessWidget {
  const TechScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Công nghệ - MSSV: 6451071059'),
          centerTitle: true,
          backgroundColor: Colors.blue,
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
            NewsListView(articles: NewsData.getByCategory('Công nghệ')),
            NewsListView(articles: NewsData.getByCategory('Công nghệ', onlyHot: true)),
          ],
        ),
      ),
    );
  }
}
