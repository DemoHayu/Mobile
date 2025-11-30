import 'package:flutter/material.dart';
import '../repositories/services_repository.dart';
import '../repositories/user_repository.dart';
import '../models/service.dart';
import '../models/user.dart';

class ServicesListPage extends StatefulWidget {
  final ServicesRepository services;
  final UserRepository users;
  final Function(String category)? onCategorySelected; // Callback baru

  const ServicesListPage({
    super.key,
    required this.services,
    required this.users,
    this.onCategorySelected,
  });

  @override
  State<ServicesListPage> createState() => _ServicesListPageState();
}

class _ServicesListPageState extends State<ServicesListPage> {
  late Future<List<Service>> _futureServices;
  late Future<User> _futureUser;
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _futureServices = widget.services.listServices();
    _futureUser = widget.users.me();
  }

  @override
  Widget build(BuildContext context) {
    final c = Theme.of(context).colorScheme;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        titleSpacing: 24,
        automaticallyImplyLeading: false,
        toolbarHeight: 80,
        title: FutureBuilder<User>(
          future: _futureUser,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Loading...',
                      style: TextStyle(fontSize: 12, color: Colors.grey)),
                  SizedBox(height: 4),
                  Text('Selamat pagi!',
                      style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.black)),
                ],
              );
            }

            if (snapshot.hasError) {
              debugPrint('ServicesListPage Error: ${snapshot.error}');
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Hai, Pelanggan',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.normal,
                          color: Colors.black87,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Selamat pagi!',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                  Image.asset(
                    'assets/illustrations/splash.png',
                    height: 40,
                    width: 40,
                  ),
                ],
              );
            }

            final user = snapshot.data;
            // Fallback to 'Pelanggan' only if user is null or username is empty
            final username =
                (user?.username != null && user!.username.isNotEmpty)
                    ? user.username
                    : 'Pelanggan';

            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Hai, $username',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.normal,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Selamat pagi!',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
                Image.asset(
                  'assets/illustrations/splash.png', // Placeholder avatar kucing
                  height: 40,
                  width: 40,
                ),
              ],
            );
          },
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search Bar
            Container(
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(30),
              ),
              child: TextField(
                controller: _searchController,
                decoration: const InputDecoration(
                  hintText: 'Cari',
                  border: InputBorder.none,
                  prefixIcon: Icon(Icons.search, color: Colors.grey),
                  contentPadding: EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Banner Promo (Kotak Oranye)
            Container(
              height: 140,
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: c.primary,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Text(
                          'Promo Grooming',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 16,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Diskon 20% untuk pelanggan baru',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.local_offer, color: Colors.white, size: 40),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Jenis Anabul
            const Text(
              'Jenis Anabul',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildCategoryItem('Kucing', context),
                _buildCategoryItem('Anjing', context),
              ],
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryItem(String label, BuildContext context) {
    final c = Theme.of(context).colorScheme;
    return GestureDetector(
      onTap: () {
        // Jika callback tersedia, panggil callback. Jika tidak, fallback ke navigasi push (opsional)
        if (widget.onCategorySelected != null) {
          widget.onCategorySelected!(label);
        } else {
          Navigator.pushNamed(context, '/services', arguments: label);
        }
      },
      child: Column(
        children: [
          Container(
            height: 100,
            width: 120,
            decoration: BoxDecoration(
              color: c.secondary,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.06),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Icon(Icons.pets, size: 48, color: c.primary),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}
