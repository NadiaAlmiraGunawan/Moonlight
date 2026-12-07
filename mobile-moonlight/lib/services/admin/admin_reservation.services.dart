import 'dart:convert';

import 'package:afterhours/services/api.service.dart';

class AdminReservationService {
  static Future<List<dynamic>> getAllReservations() async {
    final response = await ApiService.get('/reservations');
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['data'];
    } else {
      throw Exception('Gagal memuat data reservasi');
    }
  }

  static Future<Map<String, dynamic>> updateStatus(int id, String status) async {
    final response = await ApiService.put('/reservations/$id/status', {'status': status});
    return jsonDecode(response.body);
  }
}