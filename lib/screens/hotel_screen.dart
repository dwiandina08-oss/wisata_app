import 'package:flutter/material.dart';
import '../data/hotel_data.dart';
import '../models/hotel.dart';
import 'hotel_detail_screen.dart';
import 'package:intl/intl.dart';

class HotelScreen extends StatelessWidget {
  const HotelScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final formatter = NumberFormat('#,###', 'id_ID');

    return Scaffold(
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: dummyHotels.length,
        itemBuilder: (ctx, i) {
          final Hotel h = dummyHotels[i];
          return Card(
            elevation: 3,
            margin: const EdgeInsets.symmetric(vertical: 8),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            child: ListTile(
              contentPadding: const EdgeInsets.all(12),
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(
                  h.imageUrl,
                  width: 96,
                  height: 80,
                  fit: BoxFit.cover,
                ),
              ),
              title: Text(
                h.name,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      h.location,
                      style: TextStyle(color: Colors.grey[700]),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.amber, size: 16),
                        const SizedBox(width: 4),
                        Text('${h.rating}', style: const TextStyle(fontWeight: FontWeight.w500)),
                      ],
                    ),
                  ],
                ),
              ),
              trailing: Text(
                'Rp ${formatter.format(h.price)}',
                style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.teal),
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => HotelDetailScreen(hotel: h)),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
