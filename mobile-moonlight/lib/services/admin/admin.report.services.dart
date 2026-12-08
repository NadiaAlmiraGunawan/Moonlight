import 'dart:convert';
import '../api.service.dart';

class ReportService {
  static Future<Map<String, dynamic>> getSummary() async {
    final response = await ApiService.get('/reports/summary');
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Gagal memuat laporan');
    }
  }
}