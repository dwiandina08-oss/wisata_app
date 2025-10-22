class Hotel {
  final String id;
  final String name;
  final String location;
  final double price; // per malam (dummy)
  final String imageUrl;
  final double rating;

  Hotel({
    required this.id,
    required this.name,
    required this.location,
    required this.price,
    required this.imageUrl,
    required this.rating,
  });

  factory Hotel.fromMap(Map<String, dynamic> m) => Hotel(
    id: m['id'],
    name: m['name'],
    location: m['location'],
    price: (m['price'] as num).toDouble(),
    imageUrl: m['imageUrl'],
    rating: (m['rating'] as num).toDouble(),
  );

  Map<String, dynamic> toMap() => {
    'id': id,
    'name': name,
    'location': location,
    'price': price,
    'imageUrl': imageUrl,
    'rating': rating,
  };
}
