import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:moonlight/config/api.config.dart';

class AdminProductDetailPage extends StatelessWidget {
  final dynamic product;

  const AdminProductDetailPage({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final currencyFormatter = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Produk'),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            product.image != null
                ? Image.network(
                    '${ApiConfig.imageUrl}${product.image}',
                    width: double.infinity,
                    height: 300,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      height: 300,
                      color: const Color(0xFF2C2C2C),
                      child: const Center(child: Icon(Icons.broken_image, size: 80, color: Colors.grey)),
                    ),
                  )
                : Container(
                    height: 300,
                    color: const Color(0xFF2C2C2C),
                    child: const Center(child: Icon(Icons.image, size: 80, color: Colors.grey)),
                  ),
            
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    currencyFormatter.format(product.price),
                    style: const TextStyle(fontSize: 22, color: Color(0xFFF5E6D3), fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 16),
                  Chip(
                    label: Text('Kategori: ${product.categoryName}'),
                    backgroundColor: const Color(0xFF3E2723),
                    labelStyle: const TextStyle(color: Color(0xFFF5E6D3)),
                  ),
                  const SizedBox(height: 24),
                  const Divider(color: Color(0xFF2C2C2C)),
                  const SizedBox(height: 16),
                  const Text(
                    'Deskripsi',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    product.description.isNotEmpty ? product.description : 'Belum ada deskripsi untuk produk ini.',
                    style: const TextStyle(fontSize: 16, height: 1.5, color: Colors.grey),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      const Text('Stok Tersedia: ', style: TextStyle(fontSize: 16, color: Colors.grey)),
                      Text(
                        '${product.stock}',
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}