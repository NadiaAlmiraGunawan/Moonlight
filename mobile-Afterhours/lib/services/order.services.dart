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

    // 3. Mengambil riwayat pesanan milik customer
  static Future<List<dynamic>> getMyOrders() async {
    final response = await ApiService.get('/orders/my-orders');
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['data'];
    } else {
      throw Exception('Gagal memuat riwayat pesanan');
    }
  }

  // 4. Mengambil detail pesanan (termasuk produk yang dibeli)
  static Future<Map<String, dynamic>> getOrderDetail(int orderId) async {
    final response = await ApiService.get('/orders/$orderId');
    return jsonDecode(response.body);
  }
}