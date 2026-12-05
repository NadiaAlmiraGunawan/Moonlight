import 'package:afterhours/services/order.services.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../config/api.config.dart';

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
        backgroundColor: Colors.brown,
        foregroundColor: Colors.white,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _order == null
              ? const Center(child: Text('Pesanan tidak ditemukan'))
              : Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Status: ${_order!['status']}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 8),
                          Text('Total: ${currencyFormatter.format(double.parse(_order!['total_price'].toString()))}'),
                        ],
                      ),
                    ),
                    const Divider(),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.0),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text('Produk yang dibeli:', style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                    ),
                    Expanded(
                      child: ListView.builder(
                        itemCount: _order!['items'].length,
                        itemBuilder: (context, index) {
                          final item = _order!['items'][index];
                          return ListTile(
                            leading: item['product_image'] != null
                                ? Image.network('${ApiConfig.imageUrl}${item['product_image']}', width: 40, fit: BoxFit.cover)
                                : const Icon(Icons.image),
                            title: Text(item['product_name']),
                            subtitle: Text('${item['quantity']} x ${currencyFormatter.format(double.parse(item['price_at_time'].toString()))}'),
                            trailing: Text(currencyFormatter.format(double.parse(item['subtotal'].toString()))),
                          );
                        },
                      ),
                    ),
                  ],
                ),
    );
  }
}