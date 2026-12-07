import 'dart:io';
import 'package:afterhours/services/admin/product.services.dart';
import 'package:afterhours/services/category.services.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';



class AdminProductFormPage extends StatefulWidget {
  final dynamic product; 

  const AdminProductFormPage({super.key, this.product});

  @override
  State<AdminProductFormPage> createState() => _AdminProductFormPageState();
}

class _AdminProductFormPageState extends State<AdminProductFormPage> {
  final _nameController = TextEditingController();
  final _descController = TextEditingController();
  final _priceController = TextEditingController();
  final _stockController = TextEditingController();
  
  String? _selectedCategoryId;
  List<dynamic> _categories = [];
  File? _imageFile;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _fetchCategories();

    if (widget.product != null) {
      _nameController.text = widget.product.name;
      _descController.text = widget.product.description;
      _priceController.text = widget.product.price.toStringAsFixed(0);
      _stockController.text = widget.product.stock.toString();
      _selectedCategoryId = widget.product.categoryId.toString();
    }
  }

  void _fetchCategories() async {
    try {
      final data = await CategoryService.getAllCategories();
      setState(() => _categories = data);
    } catch (e) {
      debugPrint('Gagal load kategori: $e');
    }
  }

  Future<void> _pickImage() async {
    final pickedFile = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() => _imageFile = File(pickedFile.path));
    }
  }

  void _saveProduct() async {
    if (_nameController.text.isEmpty || _priceController.text.isEmpty || _selectedCategoryId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Nama, harga, dan kategori wajib diisi')),
      );
      return;
    }

    setState(() => _isLoading = true);

    Map<String, dynamic> response;
    if (widget.product == null) {
      response = await AdminProductService.createProduct(
        name: _nameController.text,
        description: _descController.text,
        price: _priceController.text,
        stock: _stockController.text,
        categoryId: _selectedCategoryId!,
        imagePath: _imageFile?.path,
      );
    } else {
      response = await AdminProductService.updateProduct(
        id: widget.product.id,
        name: _nameController.text,
        description: _descController.text,
        price: _priceController.text,
        stock: _stockController.text,
        categoryId: _selectedCategoryId!,
        imagePath: _imageFile?.path,
      );
    }

    setState(() => _isLoading = false);

    if (response['success']) {
      if (mounted) Navigator.pop(context);
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(response['message'] ?? 'Gagal menyimpan produk')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.product == null ? 'Tambah Produk' : 'Edit Produk'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            GestureDetector(
              onTap: _pickImage,
              child: Container(
                height: 150,
                decoration: BoxDecoration(
                  color: const Color(0xFF3E2723),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey),
                ),
                child: _imageFile != null
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.file(_imageFile!, fit: BoxFit.cover),
                      )
                    : const Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.add_photo_alternate, size: 50, color: Colors.grey),
                          SizedBox(height: 8),
                          Text('Pilih Gambar', style: TextStyle(color: Colors.grey)),
                        ],
                      ),
              ),
            ),
            const SizedBox(height: 20),
            
            TextField(
              controller: _nameController,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(labelText: 'Nama Produk', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 16),
            
            TextField(
              controller: _descController,
              style: const TextStyle(color: Colors.white),
              maxLines: 3,
              decoration: const InputDecoration(labelText: 'Deskripsi', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 16),
            
            TextField(
              controller: _priceController,
              style: const TextStyle(color: Colors.white),
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Harga', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 16),
            
            TextField(
              controller: _stockController,
              style: const TextStyle(color: Colors.white),
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Stok', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 16),
            
            DropdownButtonFormField<String>(
              value: _selectedCategoryId,
              dropdownColor: const Color(0xFF3E2723),
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(labelText: 'Kategori', border: OutlineInputBorder()),
              items: _categories.map((cat) {
                return DropdownMenuItem<String>(
                  value: cat['id'].toString(),
                  child: Text(cat['name'], style: const TextStyle(color: Colors.white)),
                );
              }).toList(),
              onChanged: (val) => setState(() => _selectedCategoryId = val),
            ),
            const SizedBox(height: 32),
            
            ElevatedButton(
              onPressed: _isLoading ? null : _saveProduct,
              child: _isLoading
                  ? const CircularProgressIndicator(color: Color(0xFF121212))
                  : const Text('Simpan Produk', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }
}