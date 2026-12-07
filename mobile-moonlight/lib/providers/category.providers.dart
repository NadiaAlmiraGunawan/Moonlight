import 'package:flutter/material.dart';
import '../services/category.services.dart';

class CategoryProvider with ChangeNotifier {
  List<dynamic> _categories = [];
  bool _isLoading = false;

  List<dynamic> get categories => _categories;
  bool get isLoading => _isLoading;

  Future<void> fetchCategories() async {
    _isLoading = true;
    notifyListeners();

    try {
      _categories = await CategoryService.getAllCategories();
    } catch (e) {
      debugPrint('Gagal memuat kategori: $e');
    }

    _isLoading = false;
    notifyListeners();
  }
}