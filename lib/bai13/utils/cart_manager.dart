import '../models/product_model.dart';

class CartManager {
  // Sử dụng Singleton để quản lý giỏ hàng đơn giản cho bài tập này
  static final CartManager _instance = CartManager._internal();
  factory CartManager() => _instance;
  CartManager._internal();

  final List<ProductModel> _items = [];

  List<ProductModel> get items => List.unmodifiable(_items);

  void addToCart(ProductModel product) {
    _items.add(product);
  }

  void removeFromCart(String productId) {
    _items.removeWhere((item) => item.id == productId);
  }

  void clearCart() {
    _items.clear();
  }

  double get totalAmount {
    return _items.fold(0, (sum, item) => sum + item.price);
  }
}
