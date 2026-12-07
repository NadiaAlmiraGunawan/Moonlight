import 'package:afterhours/models/reservation.models.dart';
import 'package:afterhours/pages/cust/reservationform.page.dart';
import 'package:afterhours/services/reservation.services.dart';
import 'package:flutter/material.dart';

class ReservationHistoryPage extends StatefulWidget {
  const ReservationHistoryPage({super.key});

  @override
  State<ReservationHistoryPage> createState() => _ReservationHistoryPageState();
}

class _ReservationHistoryPageState extends State<ReservationHistoryPage> {
  List<ReservationModel> _reservations = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchHistory();
  }

  void _fetchHistory() async {
    setState(() => _isLoading = true);
    try {
      final data = await ReservationService.getMyReservations();
      setState(() {
        _reservations = data;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Riwayat Reservasi'),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _reservations.isEmpty
              ? const Center(child: Text('Belum ada riwayat reservasi', style: TextStyle(color: Colors.grey)))
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: _reservations.length,
                  itemBuilder: (context, index) {
                    final res = _reservations[index];
                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      decoration: BoxDecoration(
                        color: const Color(0xFF3E2723), // Cokelat
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: ListTile(
                        title: Text('Meja ${res.tableNumber}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                        subtitle: Text('${res.reservationDate} | ${res.startTime}', style: const TextStyle(color: Colors.grey)),
                        trailing: Chip(
                          label: Text(res.status, style: const TextStyle(fontSize: 10)),
                          backgroundColor: res.status == 'confirmed' ? Colors.green : Colors.orange,
                        ),
                      ),
                    );
                  },
                ),
      // TOMBOL UNTUK MEMBUAT RESERVASI BARU
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const ReservationFormPage()),
          ).then((_) => _fetchHistory());
        },
        backgroundColor: const Color(0xFFF5E6D3),
        child: const Icon(Icons.add, color: Color(0xFF121212)),
      ),
    );
  }
}