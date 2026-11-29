import 'package:afterhours/models/product.models.dart';

class CartItem {
  final ProductModel product;
  int quantity;

  CartItem({
    required this.product,
    this.quantity = 1,
  });

  // Menghitung subtotal (harga x jumlah)
  double get subtotal => product.price * quantity;
}