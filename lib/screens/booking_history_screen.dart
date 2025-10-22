import 'package:flutter/material.dart';
import '../models/booking.dart';
import '../services/booking_service.dart';

class BookingHistoryScreen extends StatefulWidget {
  const BookingHistoryScreen({super.key});

  @override
  State<BookingHistoryScreen> createState() => _BookingHistoryScreenState();
}

class _BookingHistoryScreenState extends State<BookingHistoryScreen> {
  List<Booking> bookings = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => loading = true);
    bookings = await BookingService.loadBookings();
    setState(() => loading = false);
  }

  Future<void> _clearAll() async {
    await BookingService.clearBookings();
    await _load();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : bookings.isEmpty
          ? Center(child: Column(mainAxisSize: MainAxisSize.min, children: const [
        Icon(Icons.history, size: 64, color: Colors.grey),
        SizedBox(height: 12),
        Text('Belum ada riwayat pemesanan', style: TextStyle(color: Colors.grey)),
      ]))
          : RefreshIndicator(
        onRefresh: _load,
        child: ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: bookings.length,
          itemBuilder: (ctx, i) {
            final b = bookings[i];
            return Card(
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: ListTile(
                leading: Icon(b.type == 'hotel' ? Icons.hotel : Icons.place),
                title: Text(b.title),
                subtitle: Text('${b.sub} • ${b.date}'),
                trailing: Text(b.price > 0 ? 'Rp ${b.price.toInt()}' : '-'),
              ),
            );
          },
        ),
      ),
      floatingActionButton: bookings.isNotEmpty
          ? FloatingActionButton.extended(
        onPressed: _clearAll,
        icon: const Icon(Icons.delete_forever),
        label: const Text('Hapus Semua'),
      )
          : null,
    );
  }
}
