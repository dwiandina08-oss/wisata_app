class Booking {
  final String id;
  final String type; // 'wisata' atau 'hotel'
  final String title; // nama wisata / hotel
  final String sub; // lokasi atau info tambahan
  final String date; // tanggal booking (string)
  final double price; // 0 untuk wisata jika tidak ada harga

  Booking({
    required this.id,
    required this.type,
    required this.title,
    required this.sub,
    required this.date,
    required this.price,
  });

  factory Booking.fromMap(Map<String, dynamic> m) => Booking(
    id: m['id'],
    type: m['type'],
    title: m['title'],
    sub: m['sub'],
    date: m['date'],
    price: (m['price'] as num).toDouble(),
  );

  Map<String, dynamic> toMap() => {
    'id': id,
    'type': type,
    'title': title,
    'sub': sub,
    'date': date,
    'price': price,
  };
}
