import 'package:afterhours/services/admin/admin.report.services.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class AdminReportPage extends StatefulWidget {
  const AdminReportPage({super.key});

  @override
  State<AdminReportPage> createState() => _AdminReportPageState();
}

class _AdminReportPageState extends State<AdminReportPage> {
  final currencyFormatter = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);
  
  bool _isLoading = true;
  double _totalRevenue = 0;
  int _totalOrders = 0;
  int _totalReservations = 0;

  @override
  void initState() {
    super.initState();
    _fetchReport();
  }

  // Fungsi untuk mengambil data dari backend
  Future<void> _fetchReport() async {
    setState(() => _isLoading = true);
    try {
      final response = await ReportService.getSummary();
      if (response['success']) {
        setState(() {
          _totalRevenue = double.parse(response['data']['totalRevenue'].toString());
          _totalOrders = response['data']['totalOrders'];
          _totalReservations = response['data']['totalReservations'];
        });
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Gagal memuat data laporan')),
        );
      }
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Laporan'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Color(0xFFF5E6D3)),
            onPressed: _fetchReport,
          )
        ],
      ),
      // BUNGKUS DENGAN REFRESH INDICATOR AGAR BISA SWIPE DOWN
      body: RefreshIndicator(
        onRefresh: _fetchReport,
        color: const Color(0xFFF5E6D3),
        backgroundColor: const Color(0xFF3E2723),
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(), // Penting agar bisa di-refresh
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // --- RINGKASAN PENDAPATAN ---
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: const Color(0xFF3E2723), 
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Total Pendapatan (Sukses)', style: TextStyle(color: Colors.grey, fontSize: 14)),
                    const SizedBox(height: 8),
                    _isLoading 
                      ? const Center(child: CircularProgressIndicator())
                      : Text(
                          currencyFormatter.format(_totalRevenue),
                          style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Color(0xFFF5E6D3)),
                        ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        _buildMiniStat('Pesanan', _totalOrders.toString()),
                        const SizedBox(width: 24),
                        _buildMiniStat('Reservasi', _totalReservations.toString()),
                      ],
                    )
                  ],
                ),
              ),
              const SizedBox(height: 32),
              
              // ... (GRAFIK TETAP SAMA)
              const Text('Penjualan Mingguan', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
              const SizedBox(height: 16),
              Container(
                height: 200,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF3E2723),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    _buildBar(0.4, 'Sen'),
                    _buildBar(0.6, 'Sel'),
                    _buildBar(0.5, 'Rab'),
                    _buildBar(0.8, 'Kam'),
                    _buildBar(0.7, 'Jum'),
                    _buildBar(0.9, 'Sab'),
                    _buildBar(0.5, 'Min'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMiniStat(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
      ],
    );
  }

  Widget _buildBar(double percentage, String label) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          width: 24,
          height: 150 * percentage,
          decoration: BoxDecoration(
            color: const Color(0xFFF5E6D3),
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
      ],
    );
  }
}