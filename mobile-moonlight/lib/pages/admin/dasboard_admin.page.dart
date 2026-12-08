import 'package:afterhours/pages/admin/admin_detailproduct.page.dart';
import 'package:afterhours/services/admin/admin.report.services.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../providers/auth.providers.dart';
import '../../providers/product.providers.dart';
import '../../providers/category.providers.dart';
import '../../config/api.config.dart';
import 'admin_product.page.dart';
import 'admin_category.page.dart';

class AdminDashboardPage extends StatefulWidget {
  const AdminDashboardPage({super.key});

  @override
  State<AdminDashboardPage> createState() => _AdminDashboardPageState();
}

class _AdminDashboardPageState extends State<AdminDashboardPage> {
  // State untuk menampung data statistik
  int _totalOrders = 0;
  int _totalReservations = 0;
  bool _isLoadingStats = true;

  @override
  void initState() {
    super.initState();
    _fetchData();
  }

  void _fetchData() async {
    // Ambil data produk, kategori, dan statistik secara bersamaan
    Future.microtask(() {
      Provider.of<ProductProvider>(context, listen: false).fetchProducts();
      Provider.of<CategoryProvider>(context, listen: false).fetchCategories();
    });
    
    _fetchStats();
  }

  void _fetchStats() async {
    setState(() => _isLoadingStats = true);
    try {
      final response = await ReportService.getSummary();
      if (response['success']) {
        setState(() {
          _totalOrders = response['data']['totalOrders'];
          _totalReservations = response['data']['totalReservations'];
          _isLoadingStats = false;
        });
      }
    } catch (e) {
      setState(() => _isLoadingStats = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    final productProvider = Provider.of<ProductProvider>(context);

    return Scaffold(
      body: RefreshIndicator( 
        onRefresh: () async {
          _fetchData();
          await Future.delayed(const Duration(seconds: 1));
        },
        color: const Color(0xFFF5E6D3),
        backgroundColor: const Color(0xFF3E2723),
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  Image.asset(
                    'assets/logo/header.png',
                    width: double.infinity,
                    height: 200,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      height: 200,
                      color: const Color(0xFF1E1E1E),
                      child: const Center(child: Text('Gambar belum ada', style: TextStyle(color: Colors.grey))),
                    ),
                  ),
                  Container(
                    height: 200,
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.transparent, Color(0xFF121212)],
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 20,
                    left: 20,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Halo, ${authProvider.user?.name ?? 'Admin'}!',
                          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Selamat datang di dashboard Moonlight.',
                          style: TextStyle(color: Colors.grey, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // --- STATISTIK DINAMIS ---
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: _isLoadingStats 
                  ? const Center(child: CircularProgressIndicator())
                  : Row(
                      children: [
                        Expanded(
                          child: _buildStatCard(
                            'Total Pesanan', 
                            _totalOrders.toString(), 
                            Icons.shopping_bag, 
                            true, 
                            '+12%'
                          )
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: _buildStatCard(
                            'Total Reservasi', 
                            _totalReservations.toString(), 
                            Icons.calendar_month, 
                            false, 
                            '-5%'
                          )
                        ),
                      ],
                    ),
              ),
              const SizedBox(height: 24),

              // ... (SISA KODE KATEGORI DAN PRODUK POPULER TETAP SAMA SEPERTI SEBELUMNYA)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Kategori', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                    TextButton(
                      onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => const AdminCategoryPage()))
                            .then((_) => Provider.of<CategoryProvider>(context, listen: false).fetchCategories());
                      },
                      child: const Text('Kelola', style: TextStyle(color: Color(0xFFF5E6D3))),
                    )
                  ],
                ),
              ),
              
              Consumer<CategoryProvider>(
                builder: (context, categoryProvider, child) {
                  if (categoryProvider.isLoading) {
                    return const SizedBox(height: 100, child: Center(child: CircularProgressIndicator()));
                  }
                  if (categoryProvider.categories.isEmpty) {
                    return const SizedBox(height: 100, child: Center(child: Text('Belum ada kategori', style: TextStyle(color: Colors.grey))));
                  }
                  return SizedBox(
                    height: 100,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      itemCount: categoryProvider.categories.length,
                      itemBuilder: (context, index) {
                        final category = categoryProvider.categories[index];
                        return _buildCategoryCircle(category['name'], _getCategoryIcon(category['name']));
                      },
                    ),
                  );
                },
              ),
              const SizedBox(height: 24),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Produk Populer', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                    TextButton(
                      onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => const AdminProductPage()))
                            .then((_) => Provider.of<ProductProvider>(context, listen: false).fetchProducts());
                      },
                      child: const Text('Lihat Semua', style: TextStyle(color: Color(0xFFF5E6D3))),
                    )
                  ],
                ),
              ),
              productProvider.isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : SizedBox(
                      height: 230,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        itemCount: productProvider.products.length,
                        itemBuilder: (context, index) {
                          final product = productProvider.products[index];
                          return InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => AdminProductDetailPage(product: product)),
                              );
                            },
                            child: Container(
                              width: 160,
                              margin: const EdgeInsets.only(right: 16),
                              decoration: BoxDecoration(
                                color: const Color(0xFF3E2723),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  ClipRRect(
                                    borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                                    child: product.image != null
                                        ? Image.network(
                                            '${ApiConfig.imageUrl}${product.image}',
                                            width: double.infinity,
                                            height: 100,
                                            fit: BoxFit.cover,
                                          )
                                        : Container(
                                            height: 100,
                                            color: Colors.grey[800],
                                            child: const Icon(Icons.image, color: Colors.grey),
                                          ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(12.0),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          product.name, 
                                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14), 
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          product.description ?? 'Tanpa deskripsi',
                                          style: const TextStyle(color: Colors.grey, fontSize: 10),
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        const SizedBox(height: 8),
                                        Text(
                                          NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0).format(product.price),
                                          style: const TextStyle(color: Color(0xFFF5E6D3), fontWeight: FontWeight.bold, fontSize: 12),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  IconData _getCategoryIcon(String categoryName) {
    String name = categoryName.toLowerCase();
    if (name.contains('coffee') || name.contains('kopi')) return Icons.coffee;
    if (name.contains('non') || name.contains('milk') || name.contains('susu')) return Icons.local_drink;
    if (name.contains('snack') || name.contains('makanan')) return Icons.bakery_dining;
    if (name.contains('shake') || name.contains('minuman')) return Icons.icecream;
    return Icons.local_cafe;
  }

  Widget _buildCategoryCircle(String title, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(right: 20.0),
      child: Column(
        mainAxisSize: MainAxisSize.min, 
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: const BoxDecoration(
              color: Color(0xFF3E2723), // Cokelat Gelap
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: const Color(0xFFF5E6D3), size: 30),
          ),
          const SizedBox(height: 8),
          Text(title, style: const TextStyle(fontSize: 12, color: Colors.white), maxLines: 1, overflow: TextOverflow.ellipsis),
        ],
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, bool isUp, String percentage) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF3E2723), // Cokelat Gelap
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: const Color(0xFFF5E6D3), size: 28),
          const SizedBox(height: 12),
          Text(value, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white)),
          const SizedBox(height: 4),
          Text(title, style: const TextStyle(color: Colors.grey, fontSize: 12)),
          const SizedBox(height: 8),
          Row(
            children: [
              Icon(isUp ? Icons.arrow_upward : Icons.arrow_downward, color: isUp ? Colors.green : Colors.red, size: 14),
              const SizedBox(width: 4),
              Text(percentage, style: TextStyle(color: isUp ? Colors.green : Colors.red, fontSize: 12, fontWeight: FontWeight.bold)),
            ],
          )
        ],
      ),
    );
  }
}