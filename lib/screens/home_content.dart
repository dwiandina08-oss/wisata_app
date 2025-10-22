import 'package:flutter/material.dart';
import '../widgets/carousel_header.dart';
import '../widgets/wisata_card.dart';
import '../data/wisata_data.dart';
import 'detail_screen.dart';

class HomeContent extends StatefulWidget {
  const HomeContent({super.key});

  @override
  State<HomeContent> createState() => _HomeContentState();
}

class _HomeContentState extends State<HomeContent> {
  String selectedCategory = 'All';

  @override
  Widget build(BuildContext context) {
    final images = dummyPlaces.map((e) => e.imageUrl).take(4).toList();

    final filtered = selectedCategory == 'All'
        ? dummyPlaces
        : dummyPlaces.where((p) => p.category == selectedCategory).toList();

    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CarouselHeader(images: images),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Text(
              'Temukan Wisata',
              style: Theme.of(context)
                  .textTheme
                  .titleLarge
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            child: Wrap(
              spacing: 8,
              children: [
                _chip('All'),
                _chip('Activities'),
                _chip('Cultural'),
                _chip('Nature'),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: ListView.builder(
              itemCount: filtered.length,
              itemBuilder: (context, index) {
                final p = filtered[index];
                return WisataCard(
                  place: p,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => DetailScreen(place: p),
                    ),
                  ),
                );
              },
            ),
          )
        ],
      ),
    );
  }

  Widget _chip(String label) {
    final active = selectedCategory == label;
    return ChoiceChip(
      label: Text(label),
      selected: active,
      onSelected: (_) => setState(() => selectedCategory = label),
    );
  }
}
