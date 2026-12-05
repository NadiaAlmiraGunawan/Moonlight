import 'package:afterhours/models/cart.models.dart';
import 'package:afterhours/models/product.models.dart';
import 'package:flutter/material.dart';

class CartProvider with ChangeNotifier {
  List<CartItem> _items = [];

  List<CartItem> get items => _items;

  // Hitung total harga semua barang di keranjang
  double get totalPrice {
    return _items.fold(0, (sum, item) => sum + item.subtotal);
  }

  // Tambah barang ke keranjang
  void addToCart(ProductModel product) {
    int index = _items.indexWhere((item) => item.product.id == product.id);

    if (index != -1) {
      _items[index].quantity++;
    } else {
      _items.add(CartItem(product: product));
    }
    notifyListeners();
  }

  // Kurangi jumlah barang
  void removeFromCart(ProductModel product) {
    int index = _items.indexWhere((item) => item.product.id == product.id);

    if (index != -1) {
      if (_items[index].quantity > 1) {
        _items[index].quantity--;
      } else {
        _items.removeAt(index); 
      }
      notifyListeners();
    }
  }

  // Hapus semua keranjang
  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}