import 'dart:convert';
import 'package:afterhours/services/api.service.dart';
import 'package:http/http.dart' as http;

class AdminProductService {
  static Future<Map<String, dynamic>> createProduct({
    required String name,
    required String description,
    required String price,
    required String stock,
    required String categoryId,
    String? imagePath,
  }) async {
    final fields = {
      'name': name,
      'description': description,
      'price': price,
      'stock': stock,
      'category_id': categoryId,
    };

    final streamedResponse = await ApiService.postMultipart('/products', fields, imagePath);
    final response = await http.Response.fromStream(streamedResponse);
    
    return jsonDecode(response.body);
  }

  static Future<Map<String, dynamic>> updateProduct({
    required int id,
    required String name,
    required String description,
    required String price,
    required String stock,
    required String categoryId,
    String? imagePath,
  }) async {
    final fields = {
      'name': name,
      'description': description,
      'price': price,
      'stock': stock,
      'category_id': categoryId,
    };

    final streamedResponse = await ApiService.putMultipart('/products/$id', fields, imagePath);
    final response = await http.Response.fromStream(streamedResponse);
    
    return jsonDecode(response.body);
  }

  static Future<Map<String, dynamic>> deleteProduct(int id) async {
    final response = await ApiService.delete('/products/$id');
    return jsonDecode(response.body);
  }
}