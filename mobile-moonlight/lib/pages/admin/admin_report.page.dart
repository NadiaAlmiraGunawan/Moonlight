import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class AdminReportPage extends StatefulWidget {
  const AdminReportPage({super.key});

  @override
  State<AdminReportPage> createState() => _AdminReportPageState();
}

class _AdminReportPageState extends State<AdminReportPage> {
  final currencyFormatter = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);
  String _selectedPeriod = '7 Hari';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Laporan'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: ['7 Hari', '30 Hari'].map((period) {
                bool isSelected = _selectedPeriod == period;
                return Padding(
                  padding: const EdgeInsets.only(right: 12.0),
                  child: ChoiceChip(
                    label: Text(period),
                    selected: isSelected,
                    selectedColor: const Color(0xFFF5E6D3),
                    backgroundColor: const Color(0xFF3E2723),
                    labelStyle: TextStyle(
                      color: isSelected ? const Color(0xFF121212) : Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                    onSelected: (bool selected) {
                      setState(() {
                        _selectedPeriod = period;
                      });
                    },
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 24),

            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF3E2723), // Cokelat Gelap
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Ringkasan Penjualan', style: TextStyle(color: Colors.grey, fontSize: 12)),
                  const SizedBox(height: 8),
                  Text(
                    currencyFormatter.format(4200000),
                    style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Color(0xFFF5E6D3)),
                  ),
                  const SizedBox(height: 8),
                  const Row(
                    children: [
                      Icon(Icons.arrow_upward, color: Colors.green, size: 16),
                      SizedBox(width: 4),
                      Text('+15% dari periode sebelumnya', style: TextStyle(color: Colors.green, fontSize: 12)),
                    ],
                  )
                ],
              ),
            ),
            const SizedBox(height: 24),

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
            const SizedBox(height: 24),

            const Text('Produk Terlaris', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
            const SizedBox(height: 16),
            _buildBestSeller('Iced Americano', '30 Terjual'),
            _buildBestSeller('Matcha Latte', '25 Terjual'),
            _buildBestSeller('Caramel Latte', '18 Terjual'),
          ],
        ),
      ),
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
            color: const Color(0xFFF5E6D3), // Cream
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
      ],
    );
  }

  Widget _buildBestSeller(String name, String total) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF3E2723),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const Icon(Icons.local_cafe, color: Color(0xFFF5E6D3)),
          const SizedBox(width: 16),
          Expanded(
            child: Text(name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ),
          Text(total, style: const TextStyle(color: Colors.grey, fontSize: 12)),
        ],
      ),
    );
  }
}