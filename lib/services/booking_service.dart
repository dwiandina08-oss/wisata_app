import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/booking.dart';

class BookingService {
  static const _key = 'bookings';

  static Future<List<Booking>> loadBookings() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);
    if (raw == null) return [];
    final List list = json.decode(raw) as List;
    return list.map((e) => Booking.fromMap(Map<String, dynamic>.from(e))).toList();
  }

  static Future<void> saveBooking(Booking booking) async {
    final prefs = await SharedPreferences.getInstance();
    final current = await loadBookings();
    current.insert(0, booking); // terakhir dipesan muncul paling atas
    final enc = json.encode(current.map((b) => b.toMap()).toList());
    await prefs.setString(_key, enc);
  }

  static Future<void> clearBookings() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);
  }
}
