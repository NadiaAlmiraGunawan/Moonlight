import 'package:afterhours/services/admin/admin_orders.services.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class AdminOrderDetailPage extends StatefulWidget {
  final dynamic order;

  const AdminOrderDetailPage({super.key, required this.order});

  @override
  State<AdminOrderDetailPage> createState() => _AdminOrderDetailPageState();
}

class _AdminOrderDetailPageState extends State<AdminOrderDetailPage> {
  final currencyFormatter = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);
  bool _isLoading = false;
  late String _currentStatus;

  @override
  void initState() {
    super.initState();
    _currentStatus = widget.order['status'];
  }

  void _updateStatus(String newStatus) async {
    setState(() => _isLoading = true);
    final response = await AdminOrderService.updateOrderStatus(widget.order['id'], newStatus);
    
    setState(() => _isLoading = false);

    if (response['success']) {
      if (mounted) {
        setState(() => _currentStatus = newStatus);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Status berhasil diubah')),
        );
      }
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(response['message'] ?? 'Gagal mengubah status')),
        );
      }
    }
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'pending': return Colors.orange;
      case 'processing': return Colors.blue;
      case 'completed': return Colors.green;
      case 'cancelled': return Colors.red;
      default: return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Order #${widget.order['id']}'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: const Color(0xFF3E2723),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  )
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Informasi Pesanan', style: TextStyle(color: Colors.grey, fontSize: 14)),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: _getStatusColor(_currentStatus).withOpacity(0.2),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          _currentStatus.toUpperCase(),
                          style: TextStyle(color: _getStatusColor(_currentStatus), fontSize: 12, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                  const Divider(color: Colors.white24, height: 24),
                  Row(
                    children: [
                      const CircleAvatar(
                        backgroundColor: Color(0xFF2C1A10),
                        child: Icon(Icons.person, color: Color(0xFFF5E6D3)),
                      ),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Customer', style: TextStyle(color: Colors.grey, fontSize: 12)),
                          Text(
                            widget.order['customer_name'] ?? 'Customer',
                            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Text('Total Pembayaran', style: TextStyle(color: Colors.grey, fontSize: 12)),
                  const SizedBox(height: 4),
                  Text(
                    currencyFormatter.format(double.parse(widget.order['total_price'].toString())),
                    style: const TextStyle(color: Color(0xFFF5E6D3), fontWeight: FontWeight.bold, fontSize: 32),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            const Text(
              'Ubah Status Pesanan:',
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const SizedBox(height: 16),
            
            _isLoading 
              ? const Center(child: CircularProgressIndicator())
              : Wrap(
                  spacing: 12.0,
                  runSpacing: 12.0,
                  children: [
                    _buildStatusButton('pending', 'Pending', Colors.orange),
                    _buildStatusButton('processing', 'Processing', Colors.blue),
                    _buildStatusButton('completed', 'Completed', Colors.green),
                    _buildStatusButton('cancelled', 'Cancelled', Colors.red),
                  ],
                ),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusButton(String status, String label, Color color) {
    bool isActive = _currentStatus == status;
    return ElevatedButton(
      onPressed: isActive ? null : () => _updateStatus(status),
      style: ElevatedButton.styleFrom(
        backgroundColor: isActive ? color : const Color(0xFF1E1E1E),
        foregroundColor: isActive ? Colors.white : Colors.grey,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: isActive ? color : Colors.white24),
        ),
      ),
      child: Text(
        label, 
        style: TextStyle(fontWeight: isActive ? FontWeight.bold : FontWeight.normal),
      ),
    );
  }
}