import 'package:afterhours/services/admin/admin_reservation.services.dart';
import 'package:flutter/material.dart';

class AdminReservationPage extends StatefulWidget {
  const AdminReservationPage({super.key});

  @override
  State<AdminReservationPage> createState() => _AdminReservationPageState();
}

class _AdminReservationPageState extends State<AdminReservationPage> {
  List<dynamic> _reservations = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchReservations();
  }

  void _fetchReservations() async {
    setState(() => _isLoading = true);
    try {
      final data = await AdminReservationService.getAllReservations();
      setState(() {
        _reservations = data;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Gagal memuat reservasi')),
        );
      }
    }
  }

  void _updateStatus(int id, String newStatus) async {
    final response = await AdminReservationService.updateStatus(id, newStatus);
    if (response['success']) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Status reservasi diubah')),
        );
        _fetchReservations(); 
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
      case 'confirmed': return Colors.green;
      case 'cancelled': return Colors.red;
      case 'completed': return Colors.blueGrey;
      default: return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Reservations'),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _reservations.isEmpty
              ? const Center(child: Text('Belum ada reservasi', style: TextStyle(color: Colors.grey)))
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: _reservations.length,
                  itemBuilder: (context, index) {
                    final res = _reservations[index];
                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: const Color(0xFF3E2723), // Cokelat Gelap
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Rsv #${res['id']}',
                                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(
                                  color: _getStatusColor(res['status']).withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  res['status'].toString().toUpperCase(),
                                  style: TextStyle(color: _getStatusColor(res['status']), fontSize: 10, fontWeight: FontWeight.bold),
                                ),
                              ),
                            ],
                          ),
                          const Divider(color: Colors.white24, height: 24),
                          Text('Customer: ${res['customer_name'] ?? 'Customer'}', style: const TextStyle(color: Colors.white)),
                          const SizedBox(height: 4),
                          Text(
                            '${res['reservation_date']} | ${res['start_time']} | ${res['number_of_people']} Orang',
                            style: const TextStyle(color: Colors.grey, fontSize: 12),
                          ),
                          const SizedBox(height: 16),
                          
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              if (res['status'] == 'pending') ...[
                                OutlinedButton(
                                  onPressed: () => _updateStatus(res['id'], 'cancelled'),
                                  style: OutlinedButton.styleFrom(foregroundColor: Colors.red),
                                  child: const Text('Tolak'),
                                ),
                                const SizedBox(width: 8),
                                ElevatedButton(
                                  onPressed: () => _updateStatus(res['id'], 'confirmed'),
                                  style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFF5E6D3), foregroundColor: const Color(0xFF121212)),
                                  child: const Text('Konfirmasi'),
                                ),
                              ] else if (res['status'] == 'confirmed') ...[
                                ElevatedButton(
                                  onPressed: () => _updateStatus(res['id'], 'completed'),
                                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blueGrey, foregroundColor: Colors.white),
                                  child: const Text('Selesai'),
                                )
                              ]
                            ],
                          )
                        ],
                      ),
                    );
                  },
                ),
    );
  }
}