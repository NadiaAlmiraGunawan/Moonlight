import 'dart:convert';
import 'package:afterhours/services/api.service.dart';

class OrderService {
  // 1. Membuat pesanan baru
  static Future<Map<String, dynamic>> createOrder(List<dynamic> cartItems) async {
    // Ubah format keranjang agar sesuai dengan backend
    List<Map<String, dynamic>> items = cartItems.map((item) => {
      'product_id': item.product.id,
      'quantity': item.quantity,
    }).toList();

    final response = await ApiService.post('/orders', {
      'items': items,
    });

    return jsonDecode(response.body);
  }

  // 2. Meminta Snap Token Midtrans berdasarkan ID Pesanan
  static Future<Map<String, dynamic>> createPayment(int orderId) async {
    final response = await ApiService.post('/orders/$orderId/pay', {});
    return jsonDecode(response.body);
  }
}