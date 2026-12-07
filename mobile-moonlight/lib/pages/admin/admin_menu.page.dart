import 'package:flutter/material.dart';
import 'admin_product.page.dart';
import 'admin_category.page.dart';

class AdminMenuPage extends StatelessWidget {
  const AdminMenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kelola Data'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 1.5,
          children: [
            _buildMenuCard(context, 'Kelola Produk', Icons.coffee, () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const AdminProductPage()));
            }),
            _buildMenuCard(context, 'Kelola Kategori', Icons.category, () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const AdminCategoryPage()));
            }),
            _buildMenuCard(context, 'Kelola Meja', Icons.table_restaurant, () {}),
            _buildMenuCard(context, 'Kelola Reservasi', Icons.event_seat, () {}),
            _buildMenuCard(context, 'Laporan', Icons.bar_chart, () {}),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuCard(BuildContext context, String title, IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF3E2723),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: const Color(0xFFF5E6D3)),
            const SizedBox(height: 12),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}