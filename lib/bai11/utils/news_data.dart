import '../models/news_article.dart';

class NewsData {
  static final List<NewsArticle> articles = [
    // Trang chủ
    NewsArticle(
      title: 'VNExpress: Tin tức mới nhât trong ngày',
      description: 'Cập nhật tin tức nhanh chóng và chính xác nhất.',
      content: 'Nội dung chi tiết về các sự kiện đang diễn ra trên toàn thế giới...',
      category: 'Trang chủ',
    ),
    NewsArticle(
      title: 'Thế giới đang thay đổi ra sao?',
      description: 'Phân tích các xu hướng mới toàn cầu.',
      content: 'Một cái nhìn sâu sắc về những biến đổi kinh tế và xã hội...',
      category: 'Trang chủ',
      isHot: true,
    ),
    // Thể thao
    NewsArticle(
      title: 'Kết quả trận chung kết bóng đá',
      description: 'Một trận đấu đầy kịch tính đến phút cuối cùng.',
      content: 'Đội tuyển đã giành chiến thắng thuyết phục với tỉ số 3-1...',
      category: 'Thể thao',
      isHot: true,
    ),
    NewsArticle(
      title: 'Giải quần vợt thế giới sắp khởi tranh',
      description: 'Quy tụ những tay vợt hàng đầu thế giới.',
      content: 'Lịch thi đấu và các thông tin liên quan đến giải đấu...',
      category: 'Thể thao',
    ),
    // Công nghệ
    NewsArticle(
      title: 'Ra mắt dòng điện thoại mới tích hợp AI',
      description: 'Công nghệ tiên tiến nhất hiện nay.',
      content: 'AI sẽ thay đổi cách chúng ta tương tác với smartphone như thế nào...',
      category: 'Công nghệ',
      isHot: true,
    ),
    NewsArticle(
      title: 'Tương lai của năng lượng sạch',
      description: 'Giải pháp bền vững cho môi trường.',
      content: 'Các đột phá mới trong việc khai thác năng lượng mặt trời...',
      category: 'Công nghệ',
    ),
  ];

  static List<NewsArticle> getByCategory(String category, {bool onlyHot = false}) {
    return articles.where((a) => a.category == category && (!onlyHot || a.isHot)).toList();
  }
}
