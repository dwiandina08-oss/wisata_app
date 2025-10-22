import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:carousel_slider_plus/carousel_slider_plus.dart' as cs;
import '../data/wisata_data.dart';
import '../models/place.dart';
import '../widgets/wisata_card.dart';
import 'detail_screen.dart';
import 'hotel_screen.dart';
import 'booking_history_screen.dart';
import 'login_screen.dart'; // pastikan kamu punya file ini

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String selectedCategory = 'Semua';

  final List<Tab> tabs = const [
    Tab(text: 'Wisata', icon: Icon(Icons.place)),
    Tab(text: 'Hotel', icon: Icon(Icons.hotel)),
    Tab(text: 'Riwayat', icon: Icon(Icons.history)),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: tabs.length, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  // Fungsi logout
  Future<void> _logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear(); // hapus semua data login
    if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );
    }
  }

  // Widget kategori
  Widget _categoryChips() {
    final categories = ['Semua', 'Activities', 'Cultural', 'Nature'];
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: categories.map((cat) {
          final bool isSelected = selectedCategory == cat;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ChoiceChip(
              label: Text(cat),
              selected: isSelected,
              onSelected: (_) => setState(() => selectedCategory = cat),
              selectedColor: Colors.teal,
              labelStyle: TextStyle(color: isSelected ? Colors.white : Colors.black),
            ),
          );
        }).toList(),
      ),
    );
  }

  // Widget carousel header
  Widget _carouselHeader() {
    final headerImages = dummyPlaces.map((e) => e.imageUrl).toList();
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: cs.CarouselSlider(
        items: headerImages.map((img) {
          return Stack(
            fit: StackFit.expand,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(img, fit: BoxFit.cover, width: double.infinity),
              ),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  gradient: const LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [Colors.black54, Colors.transparent],
                  ),
                ),
              ),
            ],
          );
        }).toList(),
        options: cs.CarouselOptions(
          height: 180,
          autoPlay: true,
          enlargeCenterPage: true,
          aspectRatio: 16 / 9,
          viewportFraction: 0.9,
        ),
      ),
    );
  }

  // Tab Wisata
  Widget _wisataTab() {
    final filteredPlaces = selectedCategory == 'Semua'
        ? dummyPlaces
        : dummyPlaces.where((p) => p.category == selectedCategory).toList();

    return ListView(
      children: [
        _carouselHeader(),
        const SizedBox(height: 10),
        _categoryChips(),
        const SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                'Rekomendasi Wisata',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        ...filteredPlaces.map((p) {
          return WisataCard(
            place: p,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => DetailScreen(place: p)),
            ),
          );
        }),
        const SizedBox(height: 80),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Travelogic App'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
            onPressed: _logout,
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          tabs: tabs,
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _wisataTab(),
          const HotelScreen(),
          const BookingHistoryScreen(),
        ],
      ),
    );
  }
}
