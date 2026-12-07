import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../providers/cart.providers.dart';
import '../../config/api.config.dart';
import 'checkout.pages.dart';

class CartPage extends StatelessWidget {
  CartPage({super.key});

  final currencyFormatter = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Keranjang Belanja'),
      ),
      body: cartProvider.items.isEmpty
          ? const Center(child: Text('Keranjang masih kosong', style: TextStyle(color: Colors.grey)))
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: cartProvider.items.length,
                    itemBuilder: (context, index) {
                      final item = cartProvider.items[index];
                      return Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        decoration: BoxDecoration(
                          color: const Color(0xFF3E2723), // Cokelat Gelap
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: ListTile(
                          leading: ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: item.product.image != null
                                ? Image.network(
                                    '${ApiConfig.imageUrl}${item.product.image}',
                                    width: 50, height: 50, fit: BoxFit.cover,
                                  )
                                : Container(
                                    width: 50, height: 50, color: Colors.grey[800],
                                    child: const Icon(Icons.image, color: Colors.grey),
                                  ),
                          ),
                          title: Text(item.product.name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                          subtitle: Text(
                            currencyFormatter.format(item.product.price),
                            style: const TextStyle(color: Color(0xFFF5E6D3)),
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.remove_circle_outline, color: Colors.grey),
                                onPressed: () => cartProvider.removeFromCart(item.product),
                              ),
                              Text('${item.quantity}', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
                              IconButton(
                                icon: const Icon(Icons.add_circle_outline, color: Color(0xFFF5E6D3)),
                                onPressed: () => cartProvider.addToCart(item.product),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: const BoxDecoration(
                    color: Color(0xFF2C1A10),
                    borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Total Harga', style: TextStyle(fontSize: 16, color: Colors.grey)),
                          Text(
                            currencyFormatter.format(cartProvider.totalPrice),
                            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFFF5E6D3)),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => const CheckoutPage()),
                            );
                          },
                          child: const Text('Lanjut ke Pembayaran', style: TextStyle(fontWeight: FontWeight.bold)),
                        ),
                      )
                    ],
                  ),
                )
              ],
            ),
    );
  }
}