import 'dart:convert';

import 'package:moonlight/models/product.models.dart';
import 'package:moonlight/services/api.service.dart';


class ProductService {
  // Mengambil semua daftar produk dari backend
  static Future<List<ProductModel>> getAllProducts() async {
    // Memanggil fungsi GET dari ApiService yang sudah kita buat di Auth
    final response = await ApiService.get('/products');
    
    if (response.statusCode == 200) {
      // Jika sukses, ubah JSON menjadi list of ProductModel
      final data = jsonDecode(response.body);
      List<dynamic> productsJson = data['data'];
      return productsJson.map((json) => ProductModel.fromJson(json)).toList();
    } else {
      throw Exception('Gagal memuat produk');
    }
  }
}