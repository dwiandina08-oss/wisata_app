import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/place.dart';
import '../models/booking.dart';
import '../services/booking_service.dart';
import 'package:uuid/uuid.dart';

class DetailScreen extends StatelessWidget {
  final Place place;

  const DetailScreen({super.key, required this.place});

  String _nowFormatted() {
    final now = DateTime.now();
    return DateFormat('yyyy-MM-dd HH:mm').format(now);
  }

  Future<void> _confirmAndBook(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Konfirmasi Pemesanan'),
        content: Text('Pesan tiket/kunjungan untuk "${place.name}" sekarang?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Batal')),
          ElevatedButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Pesan')),
        ],
      ),
    );

    if (confirmed != true) return;

    // buat booking object
    final booking = Booking(
      id: const Uuid().v4(),
      type: 'wisata',
      title: place.name,
      sub: place.location,
      date: _nowFormatted(),
      price: 0.0,
    );

    await BookingService.saveBooking(booking);

    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Pemesanan berhasil disimpan di riwayat')),
      );
      Navigator.pop(context); // kembali ke home / list
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Image.network(place.imageUrl, height: 320, width: double.infinity, fit: BoxFit.cover, errorBuilder: (_, __, ___) => Container(color: Colors.grey, height: 320)),
          Container(
            height: 320,
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: [Colors.black.withOpacity(0.45), Colors.transparent], begin: Alignment.bottomCenter, end: Alignment.topCenter),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                Row(
                  children: [
                    IconButton(icon: const Icon(Icons.arrow_back, color: Colors.white), onPressed: () => Navigator.pop(context)),
                  ],
                ),
                const Spacer(),
                // card detail
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(place.name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      Row(children: [const Icon(Icons.location_on, size: 16), const SizedBox(width: 6), Text(place.location)]),
                      const SizedBox(height: 8),
                      Row(children: [const Icon(Icons.star, color: Colors.amber), const SizedBox(width: 6), Text(place.rating.toString())]),
                      const SizedBox(height: 12),
                      Text('Deskripsi', style: Theme.of(context).textTheme.titleMedium),
                      const SizedBox(height: 8),
                      Text(place.description),
                      const SizedBox(height: 18),
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () => _confirmAndBook(context),
                              icon: const Icon(Icons.shopping_bag),
                              label: const Text('Pesan Sekarang'),
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
