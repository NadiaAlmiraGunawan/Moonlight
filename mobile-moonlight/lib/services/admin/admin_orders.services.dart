import 'dart:convert';

import 'package:afterhours/services/api.service.dart';
import 'package:http/http.dart';

class AdminOrderService {
  static Future<List<dynamic>> getAllOrders() async {
    final response = await ApiService.get('/orders');
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['data'];
    } else {
      throw Exception('Gagal memuat pesanan');
    }
  }

  static Future<Map<String, dynamic>> updateOrderStatus(int id, String status) async {
    final response = await ApiService.put('/orders/$id/status', {'status': status});
    return jsonDecode(response.body);
  }
}