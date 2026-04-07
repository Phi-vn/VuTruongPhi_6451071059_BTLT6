class NewsArticle {
  final String title;
  final String description;
  final String content;
  final String category;
  final bool isHot;

  NewsArticle({
    required this.title,
    required this.description,
    required this.content,
    required this.category,
    this.isHot = false,
  });
}
