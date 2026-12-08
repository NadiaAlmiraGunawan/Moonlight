import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../services/order.services.dart';
import '../../config/api.config.dart';

class OrderDetailPage extends StatefulWidget {
  final int orderId;

  const OrderDetailPage({super.key, required this.orderId});

  @override
  State<OrderDetailPage> createState() => _OrderDetailPageState();
}

class _OrderDetailPageState extends State<OrderDetailPage> {
  Map<String, dynamic>? _order;
  bool _isLoading = true;
  final currencyFormatter = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);

  @override
  void initState() {
    super.initState();
    _fetchDetail();
  }

  void _fetchDetail() async {
    setState(() => _isLoading = true);
    try {
      final response = await OrderService.getOrderDetail(widget.orderId);
      if (response['success']) {
        setState(() {
          _order = response['data'];
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() => _isLoading = false);
    }
  }

  void _cancelOrder() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF3E2723),
        title: const Text('Batalkan Pesanan', style: TextStyle(color: Colors.white)),
        content: const Text('Apakah Anda yakin ingin membatalkan pesanan ini?', style: TextStyle(color: Colors.grey)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Tidak', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(ctx);
              final response = await OrderService.cancelOrder(widget.orderId);
              if (response['success']) {
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Pesanan berhasil dibatalkan')),
                  );
                  _fetchDetail();
                }
              } else {
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(response['message'] ?? 'Gagal membatalkan pesanan')),
                  );
                }
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Ya, Batalkan', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Detail Pesanan #${widget.orderId}'),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _order == null
              ? const Center(child: Text('Pesanan tidak ditemukan', style: TextStyle(color: Colors.grey)))
              : Column(
                  children: [
                    // Card Informasi Pesanan
                    Container(
                      padding: const EdgeInsets.all(24.0),
                      margin: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: const Color(0xFF3E2723),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text('Status Pesanan', style: TextStyle(color: Colors.grey)),
                              Chip(
                                label: Text(_order!['status'].toUpperCase()),
                                backgroundColor: _order!['status'] == 'pending' ? Colors.orange : (_order!['status'] == 'cancelled' ? Colors.red : Colors.green),
                                labelStyle: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                          const Divider(color: Color(0xFF2C2C2C)),
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text('Total Pembayaran', style: TextStyle(color: Colors.grey)),
                              Text(
                                currencyFormatter.format(double.parse(_order!['total_price'].toString())),
                                style: const TextStyle(color: Color(0xFFF5E6D3), fontWeight: FontWeight.bold, fontSize: 18),
                              ),
                            ],
                          ),
                          
                          // Tombol Batalkan (Hanya muncul jika status pending)
                          if (_order!['status'] == 'pending') ...[
                            const SizedBox(height: 16),
                            SizedBox(
                              width: double.infinity,
                              child: OutlinedButton(
                                onPressed: _cancelOrder,
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: Colors.red,
                                  side: const BorderSide(color: Colors.red),
                                ),
                                child: const Text('Batalkan Pesanan'),
                              ),
                            ),
                          ]
                        ],
                      ),
                    ),
                    
                    // List Produk
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 8.0),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text('Produk yang dibeli:', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 16)),
                      ),
                    ),
                    Expanded(
                      child: ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemCount: _order!['items'].length,
                        itemBuilder: (context, index) {
                          final item = _order!['items'][index];
                          return Container(
                            margin: const EdgeInsets.only(bottom: 8),
                            decoration: BoxDecoration(
                              color: const Color(0xFF1E1E1E),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: ListTile(
                              leading: ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: item['product_image'] != null
                                    ? Image.network('${ApiConfig.imageUrl}${item['product_image']}', width: 40, height: 40, fit: BoxFit.cover)
                                    : const Icon(Icons.image, color: Colors.grey),
                              ),
                              title: Text(item['product_name'], style: const TextStyle(color: Colors.white)),
                              subtitle: Text(
                                '${item['quantity']} x ${currencyFormatter.format(double.parse(item['price_at_time'].toString()))}',
                                style: const TextStyle(color: Colors.grey),
                              ),
                              trailing: Text(
                                currencyFormatter.format(double.parse(item['subtotal'].toString())),
                                style: const TextStyle(color: Color(0xFFF5E6D3)),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
    );
  }
}