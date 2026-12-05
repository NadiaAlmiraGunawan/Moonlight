
import 'package:flutter/material.dart';
import 'package:moonlight/models/product.models.dart';
import 'package:moonlight/services/product.services.dart';

class ProductProvider with ChangeNotifier {
  List<ProductModel> _products = [];
  bool _isLoading = false;
  String _errorMessage = '';

  // Getter untuk diakses dari UI (halaman)
  List<ProductModel> get products => _products;
  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;

  // Fungsi untuk mengambil data produk dari API
  Future<void> fetchProducts() async {
    _isLoading = true;
    _errorMessage = '';
    notifyListeners(); // Beritahu UI kalau sedang loading

    try {
      _products = await ProductService.getAllProducts();
    } catch (e) {
      _errorMessage = 'Gagal memuat produk. Periksa koneksi internet.';
      print('Error fetchProducts: $e');
    }

    _isLoading = false;
    notifyListeners(); // Beritahu UI kalau loading selesai
  }
}