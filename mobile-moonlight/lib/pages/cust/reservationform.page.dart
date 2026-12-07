import 'package:afterhours/services/reservation.services.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ReservationFormPage extends StatefulWidget {
  const ReservationFormPage({super.key});

  @override
  State<ReservationFormPage> createState() => _ReservationFormPageState();
}

class _ReservationFormPageState extends State<ReservationFormPage> {
  List<dynamic> _tables = [];
  bool _isLoading = true;
  bool _isSubmitting = false;

  int? _selectedTableId;
  final _peopleController = TextEditingController();
  final _notesController = TextEditingController();
  DateTime _selectedDate = DateTime.now();
  TimeOfDay _selectedTime = TimeOfDay.now();
  int _duration = 60;

  @override
  void initState() {
    super.initState();
    _fetchTables();
  }

  void _fetchTables() async {
    try {
      final tables = await ReservationService.getTables();
      setState(() {
        _tables = tables;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
    }
  }

  void _submitReservation() async {
    if (_selectedTableId == null || _peopleController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Mohon lengkapi data reservasi')),
      );
      return;
    }

    setState(() => _isSubmitting = true);

    final dateStr = DateFormat('yyyy-MM-dd').format(_selectedDate);
    final timeStr = '${_selectedTime.hour.toString().padLeft(2, '0')}:${_selectedTime.minute.toString().padLeft(2, '0')}:00';

    final response = await ReservationService.createReservation({
      'table_id': _selectedTableId,
      'number_of_people': int.parse(_peopleController.text),
      'reservation_date': dateStr,
      'start_time': timeStr,
      'duration': _duration,
      'notes': _notesController.text,
    });

    setState(() => _isSubmitting = false);

    if (response['success']) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Reservasi berhasil dibuat, menunggu konfirmasi admin.')),
      );
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(response['message'] ?? 'Gagal membuat reservasi')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Buat Reservasi'),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Pilih Meja', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                  const SizedBox(height: 8),
                  DropdownButtonFormField<int>(
                    items: _tables.map((table) {
                      return DropdownMenuItem<int>(
                        value: table['id'],
                        child: Text('Meja ${table['table_number']} (Kapasitas: ${table['capacity']})', style: const TextStyle(color: Colors.white)),
                      );
                    }).toList(),
                    onChanged: (val) => setState(() => _selectedTableId = val),
                    decoration: const InputDecoration(hintText: 'Pilih Meja'),
                  ),
                  const SizedBox(height: 16),
                  const Text('Jumlah Orang', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _peopleController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(hintText: 'Contoh: 2'),
                  ),
                  const SizedBox(height: 16),
                  const Text('Tanggal Reservasi', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                  const SizedBox(height: 8),
                  InkWell(
                    onTap: () async {
                      final picked = await showDatePicker(
                        context: context,
                        initialDate: _selectedDate,
                        firstDate: DateTime.now(),
                        lastDate: DateTime.now().add(const Duration(days: 30)),
                      );
                      if (picked != null) setState(() => _selectedDate = picked);
                    },
                    child: InputDecorator(
                      decoration: const InputDecoration(),
                      child: Text(DateFormat('dd MMM yyyy').format(_selectedDate), style: const TextStyle(color: Colors.white)),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text('Jam Mulai', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                  const SizedBox(height: 8),
                  InkWell(
                    onTap: () async {
                      final picked = await showTimePicker(context: context, initialTime: _selectedTime);
                      if (picked != null) setState(() => _selectedTime = picked);
                    },
                    child: InputDecorator(
                      decoration: const InputDecoration(),
                      child: Text(_selectedTime.format(context), style: const TextStyle(color: Colors.white)),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text('Durasi (Menit)', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                  const SizedBox(height: 8),
                  DropdownButtonFormField<int>(
                    value: _duration,
                    items: const [
                      DropdownMenuItem(value: 60, child: Text('60 Menit (1 Jam)', style: TextStyle(color: Colors.white))),
                      DropdownMenuItem(value: 90, child: Text('90 Menit (1.5 Jam)', style: TextStyle(color: Colors.white))),
                      DropdownMenuItem(value: 120, child: Text('120 Menit (2 Jam)', style: TextStyle(color: Colors.white))),
                    ],
                    onChanged: (val) => setState(() => _duration = val!),
                    decoration: const InputDecoration(),
                  ),
                  const SizedBox(height: 16),
                  const Text('Catatan (Opsional)', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _notesController,
                    decoration: const InputDecoration(hintText: 'Contoh: Tolong dekat jendela'),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _isSubmitting ? null : _submitReservation,
                      child: _isSubmitting
                          ? const CircularProgressIndicator(color: Color(0xFF121212))
                          : const Text('Kirim Reservasi', style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}