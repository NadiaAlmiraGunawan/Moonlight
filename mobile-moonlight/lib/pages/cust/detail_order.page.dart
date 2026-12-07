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
                    Container(
                      padding: const EdgeInsets.all(24.0),
                      margin: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1E1E1E),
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
                                backgroundColor: _order!['status'] == 'pending' ? Colors.orange : Colors.green,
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
                        ],
                      ),
                    ),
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