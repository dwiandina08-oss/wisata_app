class Place {
  final String name;
  final String location;
  final double rating;
  final String imageUrl;
  final String category;
  final String description;

  Place({
    required this.name,
    required this.location,
    required this.rating,
    required this.imageUrl,
    required this.category,
    required this.description,
  });

  factory Place.fromMap(Map<String, dynamic> m) => Place(
    name: m['name'],
    location: m['location'],
    rating: (m['rating'] as num).toDouble(),
    imageUrl: m['imageUrl'],
    category: m['category'],
    description: m['description'],
  );

  Map<String, dynamic> toMap() => {
    'name': name,
    'location': location,
    'rating': rating,
    'imageUrl': imageUrl,
    'category': category,
    'description': description,
  };
}
