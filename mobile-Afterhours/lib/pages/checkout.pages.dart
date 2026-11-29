import 'package:afterhours/pages/homepage.dart';
import 'package:afterhours/providers/cart.providers.dart';
import 'package:afterhours/services/order.services.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

class CheckoutPage extends StatefulWidget {
  const CheckoutPage({super.key});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  bool _isLoading = false;
  final currencyFormatter = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);

  void _processCheckout() async {
    final cartProvider = Provider.of<CartProvider>(context, listen: false);
    
    if (cartProvider.items.isEmpty) return;

    setState(() => _isLoading = true);

    // 1. Buat Pesanan ke Backend
    final orderResponse = await OrderService.createOrder(cartProvider.items);

    if (orderResponse['success']) {
      final int orderId = orderResponse['data']['order_id'];

      // 2. Minta Snap Token Midtrans
      final paymentResponse = await OrderService.createPayment(orderId);

      if (paymentResponse['success']) {
        final String redirectUrl = paymentResponse['data']['redirect_url'];

        // 3. Bersihkan Keranjang
        cartProvider.clearCart();

        // 4. Buka URL Pembayaran Midtrans di Browser
        if (await canLaunchUrl(Uri.parse(redirectUrl))) {
          await launchUrl(Uri.parse(redirectUrl), mode: LaunchMode.externalApplication);
        }

        // 5. Kembali ke Beranda
        if (mounted) {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => const HomePage()),
            (route) => false,
          );
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Pesanan dibuat. Silakan selesaikan pembayaran di browser.')),
          );
        }
      } else {
        _showError(paymentResponse['message'] ?? 'Gagal membuat pembayaran');
      }
    } else {
      _showError(orderResponse['message'] ?? 'Gagal membuat pesanan');
    }

    setState(() => _isLoading = false);
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Checkout'),
        backgroundColor: Colors.brown,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text(
              'Ringkasan Pesanan',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: cartProvider.items.length,
                itemBuilder: (context, index) {
                  final item = cartProvider.items[index];
                  return ListTile(
                    title: Text(item.product.name),
                    subtitle: Text('${item.quantity} x ${currencyFormatter.format(item.product.price)}'),
                    trailing: Text(currencyFormatter.format(item.subtotal)),
                  );
                },
              ),
            ),
            const Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Total Pembayaran', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                Text(
                  currencyFormatter.format(cartProvider.totalPrice),
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.brown),
                ),
              ],
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _isLoading ? null : _processCheckout,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.brown,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: _isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text('Bayar Sekarang via Midtrans'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}