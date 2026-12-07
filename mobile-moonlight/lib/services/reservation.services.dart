import 'dart:convert';
import 'package:afterhours/models/reservation.models.dart';

import 'api.service.dart';

class ReservationService {
  // Mengambil daftar meja yang tersedia
  static Future<List<dynamic>> getTables() async {
    final response = await ApiService.get('/tables');
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['data'];
    } else {
      throw Exception('Gagal memuat meja');
    }
  }

  // Mengirim data reservasi ke backend
  static Future<Map<String, dynamic>> createReservation(Map<String, dynamic> data) async {
    final response = await ApiService.post('/reservations', data);
    return jsonDecode(response.body);
  }

  // Mengambil riwayat reservasi milik customer
  static Future<List<ReservationModel>> getMyReservations() async {
    final response = await ApiService.get('/reservations/my-reservations');
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      List<dynamic> resJson = data['data'];
      return resJson.map((json) => ReservationModel.fromJson(json)).toList();
    } else {
      throw Exception('Gagal memuat reservasi');
    }
  }
}