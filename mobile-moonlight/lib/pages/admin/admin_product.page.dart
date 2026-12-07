import 'package:afterhours/config/api.config.dart';
import 'package:afterhours/pages/admin/admin_detailproduct.page.dart';
import 'package:afterhours/pages/admin/admin_product_form.page.dart';
import 'package:afterhours/providers/product.providers.dart';
import 'package:afterhours/services/admin/product.services.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';


class AdminProductPage extends StatefulWidget {
  const AdminProductPage({super.key});

  @override
  State<AdminProductPage> createState() => _AdminProductPageState();
}

class _AdminProductPageState extends State<AdminProductPage> {
  final currencyFormatter = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);

  @override
  void initState() {
    super.initState();
    Future.microtask(() => Provider.of<ProductProvider>(context, listen: false).fetchProducts());
  }

  void _deleteProduct(int id) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF3E2723),
        title: const Text('Hapus Produk', style: TextStyle(color: Colors.white)),
        content: const Text('Apakah Anda yakin ingin menghapus produk ini?', style: TextStyle(color: Colors.grey)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Batal', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(ctx);
              final response = await AdminProductService.deleteProduct(id);
              if (response['success']) {
                if (mounted) {
                  Provider.of<ProductProvider>(context, listen: false).fetchProducts();
                }
              } else {
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(response['message'] ?? 'Gagal menghapus')),
                  );
                }
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Hapus', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final productProvider = Provider.of<ProductProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Manajemen Produk'),
      ),
      body: productProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : productProvider.products.isEmpty
              ? const Center(child: Text('Belum ada produk', style: TextStyle(color: Colors.grey)))
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: productProvider.products.length,
                  itemBuilder: (context, index) {
                    final product = productProvider.products[index];
                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      decoration: BoxDecoration(
                        color: const Color(0xFF3E2723),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: ListTile(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => AdminProductDetailPage(product: product),
                            ),
                          );
                        },
                        leading: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: product.image != null
                              ? Image.network(
                                  '${ApiConfig.imageUrl}${product.image}',
                                  width: 50, height: 50, fit: BoxFit.cover,
                                )
                              : Container(
                                  width: 50, height: 50, color: Colors.grey[800],
                                  child: const Icon(Icons.image, color: Colors.grey),
                                ),
                        ),
                        title: Text(product.name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                        subtitle: Text(
                          currencyFormatter.format(product.price),
                          style: const TextStyle(color: Color(0xFFF5E6D3)),
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.edit, color: Color(0xFFF5E6D3)),
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => AdminProductFormPage(product: product),
                                  ),
                                ).then((_) {
                                  if (mounted) {
                                    Provider.of<ProductProvider>(context, listen: false).fetchProducts();
                                  }
                                });
                              },
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () => _deleteProduct(product.id),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AdminProductFormPage()),
          ).then((_) {
            if (mounted) {
              Provider.of<ProductProvider>(context, listen: false).fetchProducts();
            }
          });
        },
        backgroundColor: const Color(0xFFF5E6D3),
        child: const Icon(Icons.add, color: Color(0xFF121212)),
      ),
    );
  }
}