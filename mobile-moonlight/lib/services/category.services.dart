import 'dart:convert';
import 'api.service.dart';

class CategoryService {
  static Future<List<dynamic>> getAllCategories() async {
    final response = await ApiService.get('/categories');
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['data'];
    } else {
      throw Exception('Gagal memuat kategori');
    }
  }

  static Future<Map<String, dynamic>> createCategory(String name) async {
    final response = await ApiService.post('/categories', {'name': name});
    return jsonDecode(response.body);
  }

  static Future<Map<String, dynamic>> updateCategory(int id, String name) async {
    final response = await ApiService.put('/categories/$id', {'name': name});
    return jsonDecode(response.body);
  }

  static Future<Map<String, dynamic>> deleteCategory(int id) async {
    final response = await ApiService.delete('/categories/$id');
    return jsonDecode(response.body);
  }
}