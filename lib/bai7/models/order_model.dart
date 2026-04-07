class OrderModel {
  final int id;
  final String customerName;

  OrderModel({required this.id, required this.customerName});

  // Chuyển đổi sang Map để truyền qua arguments (theo gợi ý đề bài)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': customerName,
    };
  }
}
