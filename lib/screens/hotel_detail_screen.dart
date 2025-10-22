import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/hotel.dart';
import '../models/booking.dart';
import '../services/booking_service.dart';
import 'package:uuid/uuid.dart';

class HotelDetailScreen extends StatelessWidget {
  final Hotel hotel;
  const HotelDetailScreen({super.key, required this.hotel});

  String _nowFormatted() => DateFormat('yyyy-MM-dd HH:mm').format(DateTime.now());

  Future<void> _confirmBookHotel(BuildContext context) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Pesan ${hotel.name}?'),
        content: Text(
          'Harga per malam: Rp ${NumberFormat('#,###', 'id_ID').format(hotel.price)}\n'
              'Lanjutkan pemesanan?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Pesan'),
          ),
        ],
      ),
    );
    if (ok != true) return;

    final booking = Booking(
      id: const Uuid().v4(),
      type: 'hotel',
      title: hotel.name,
      sub: hotel.location,
      date: _nowFormatted(),
      price: hotel.price,
    );

    await BookingService.saveBooking(booking);

    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Hotel berhasil dipesan dan tersimpan di riwayat.')),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final formatter = NumberFormat('#,###', 'id_ID');

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Hotel'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.network(
              hotel.imageUrl,
              height: 260,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    hotel.name,
                    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(Icons.location_on, color: Colors.grey),
                      const SizedBox(width: 6),
                      Text(hotel.location, style: TextStyle(color: Colors.grey[700])),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.star, color: Colors.amber),
                          const SizedBox(width: 6),
                          Text('${hotel.rating}', style: const TextStyle(fontWeight: FontWeight.w600)),
                        ],
                      ),
                      Text(
                        'Rp ${formatter.format(hotel.price)} / malam',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.teal,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  const Text(
                    'Deskripsi Hotel',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Nikmati kenyamanan menginap di ${hotel.name} yang berlokasi di ${hotel.location}. '
                        'Hotel ini menawarkan fasilitas terbaik dengan rating tinggi dari para tamu. '
                        'Cocok untuk liburan maupun perjalanan bisnis.',
                    style: TextStyle(color: Colors.grey[800]),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () => _confirmBookHotel(context),
                      icon: const Icon(Icons.book_online),
                      label: const Text('Pesan Hotel Sekarang'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.teal,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
