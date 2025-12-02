import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class SearchDestinationScreen extends StatefulWidget {
  const SearchDestinationScreen({Key? key}) : super(key: key);

  @override
  State<SearchDestinationScreen> createState() => _SearchDestinationScreenState();
}

class _SearchDestinationScreenState extends State<SearchDestinationScreen> {
  final _searchController = TextEditingController();

  void _searchTourismPlace() async {
    if (_searchController.text.isNotEmpty) {
      final query = 'tempat wisata ${_searchController.text}';
      final encodedQuery = Uri.encodeComponent(query);
      final url = 'https://maps.google.com/?q=$encodedQuery';
      final uri = Uri.parse(url);

      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Tidak bisa membuka aplikasi peta.')),
        );
      }
    } else {
       ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Harap masukkan nama destinasi.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final Color primaryColor = Theme.of(context).primaryColor;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Cari Destinasi Wisata'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(24.0),
        children: [
          Icon(
            Icons.travel_explore,
            size: 80,
            color: primaryColor,
          ),
          const SizedBox(height: 16),
          const Text(
            'Temukan Destinasi Impianmu',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            'Ketik nama kota atau tempat wisata di Indonesia untuk melihatnya di peta.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16, color: Colors.grey[600]),
          ),
          const SizedBox(height: 40),
          TextField(
            controller: _searchController,
            decoration: InputDecoration(
              labelText: 'Masukkan kota atau wilayah',
              hintText: 'Contoh: Yogyakarta, Bali, Raja Ampat',
              prefixIcon: Icon(Icons.search, color: primaryColor),
              filled: true,
              fillColor: Colors.grey[100],
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15.0),
                borderSide: BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15.0),
                borderSide: BorderSide(color: primaryColor),
              ),
            ),
            onSubmitted: (_) => _searchTourismPlace(),
          ),
          const SizedBox(height: 24),

          ElevatedButton.icon(
            onPressed: _searchTourismPlace,
            icon: const Icon(Icons.location_on_outlined),
            label: const Text('CARI DI PETA'),
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryColor,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15.0),
              ),
              elevation: 5,
              textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}