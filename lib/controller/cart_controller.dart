import 'package:get/get.dart';
import '../model/product.dart';

class CartController extends GetxController {
  final RxList<Product> _cartItems = <Product>[].obs;

  List<Product> get cartItems => _cartItems;
  int get itemCount => _cartItems.length;

  double get totalPrice => _cartItems.fold(
        0.0,
        (sum, product) => sum + product.price,
      );

  void addToCart(Product product) {
    _cartItems.add(product);
    Get.snackbar(
      'Keranjang',
      '${product.title} ditambahkan ke keranjang',
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 2),
    );
  }

  void removeFromCart(int index) {
    final productTitle = _cartItems[index].title;
    _cartItems.removeAt(index);
    Get.snackbar(
      'Keranjang',
      '$productTitle dihapus dari keranjang',
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 2),
    );
  }

  bool isInCart(Product product) {
    return _cartItems.any((item) => item.id == product.id);
  }
}
