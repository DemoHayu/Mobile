import 'package:flutter/material.dart';
import '../repositories/services_repository.dart';
import '../repositories/user_repository.dart';
import '../repositories/auth_repository.dart';
import 'services_list_page.dart';
import 'services_page.dart';
import 'profile_page.dart';

class HomePage extends StatefulWidget {
  final ServicesRepository services;
  final UserRepository users;
  final AuthRepository auth;
  const HomePage(
      {super.key,
      required this.services,
      required this.users,
      required this.auth});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _index = 0;
  String? _selectedCategory; // State untuk menyimpan kategori yang dipilih

  void _onCategorySelected(String category) {
    setState(() {
      _selectedCategory = category; // Set kategori
      _index = 1; // Pindah ke tab Layanan (index 1)
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      ServicesListPage(
        services: widget.services,
        users: widget.users,
        onCategorySelected: _onCategorySelected, // Pass callback
      ), // Beranda (List Layanan)
      ServicesPage(
        services: widget.services,
        initialCategory: _selectedCategory, // Pass kategori terpilih
      ), // Halaman Layanan Baru dengan Tab (Layanan, Paket, Review)
      ProfilePage(users: widget.users, auth: widget.auth), // Profil
    ];
    return Scaffold(
      body: pages[_index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Beranda',
          ),
          NavigationDestination(
            icon: Icon(Icons.pets_outlined),
            selectedIcon: Icon(Icons.pets),
            label: 'Layanan',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profil',
          ),
        ],
        onDestinationSelected: (i) {
          setState(() {
            _index = i;
            // Reset kategori jika user pindah tab secara manual (opsional)
            // if (i != 1) _selectedCategory = null;
          });
        },
      ),
    );
  }
}
