import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:url_launcher/url_launcher.dart';
import '../data/mock_data.dart';
import 'explore_detail_screen.dart';
import 'explore_province_screen.dart';


class ToolsScreen extends StatefulWidget {
  const ToolsScreen({Key? key}) : super(key: key);
  @override
  _ToolsScreenState createState() => _ToolsScreenState();
}

class _ToolsScreenState extends State<ToolsScreen> {
  
  final List<Place> _popularPlaces = MockDataService.getPopularPlaces();
  final List<String> _provinces = MockDataService.getProvinces();

  Future<void> _findNearbyPlaces(String place) async {
    try {
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied || permission == LocationPermission.deniedForever) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Izin lokasi ditolak untuk menggunakan fitur ini.')));
        return;
      }
      
      Position position = await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
      final lat = position.latitude;
      final lon = position.longitude;
      final query = Uri.encodeComponent(place);
      

      final url = 'https://www.google.com/maps/search/?api=1&query=$query,$lon?q=$query';
      final uri = Uri.parse(url);

      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        throw 'Tidak bisa membuka $url';
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Gagal membuka peta: ${e.toString()}')));
    }
  }


  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2, 
      child: Scaffold(
        backgroundColor: Colors.grey[100],
        appBar: AppBar(
          title: const Text('Fitur'), 
          centerTitle: true,
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.explore_outlined), text: 'Cari Tempat Wisata'),
              Tab(icon: Icon(Icons.assistant_navigation), text: 'Bantuan Terdekat'),
            ],
            indicatorColor: Colors.white,
            indicatorWeight: 3.0,
          ),
        ),
        body: TabBarView(
          children: [
            _buildExploreTab(), // Tab 1
            ListView( // Tab 2
              padding: const EdgeInsets.all(16.0),
              children: [ _buildLbsCard(), ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLbsCard() {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.location_on_outlined, color: Colors.blueAccent),
                SizedBox(width: 8),
                Text('Cari Tempat Terdekat', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildLbsButton(Icons.restaurant_menu, 'Restoran', () => _findNearbyPlaces('restoran terdekat')),
                _buildLbsButton(Icons.local_gas_station, 'SPBU', () => _findNearbyPlaces('spbu terdekat')),
                _buildLbsButton(Icons.local_atm, 'ATM', () => _findNearbyPlaces('atm terdekat')),
              ],
            ),
          ],
        ),
      ),
    );
  }
  Widget _buildLbsButton(IconData icon, String label, VoidCallback onPressed) {
    return Column(
      children: [
        ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            shape: const CircleBorder(),
            padding: const EdgeInsets.all(20),
            backgroundColor: Theme.of(context).primaryColor.withOpacity(0.1),
            foregroundColor: Theme.of(context).primaryColor,
            elevation: 0,
          ),
          child: Icon(icon, size: 30),
        ),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(fontSize: 12))
      ]
    );
  }

  Widget _buildExploreTab() {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        _buildExploreHeaderCard(),
        const SizedBox(height: 20),
        _buildPopularSection(),
        const SizedBox(height: 20),
        _buildProvinceSearchSection(),
      ],
    );
  }
  
  Widget _buildExploreHeaderCard() {
    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      color: Theme.of(context).primaryColor,
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Bingung mau liburan ke mana?',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Silakan eksplorasi tempat populer atau cari provinsi di bawah ini.',
              style: TextStyle(
                fontSize: 15,
                color: Colors.white.withOpacity(0.8),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPopularSection() {
    final List<Place> popularPlaces = MockDataService.getPopularPlaces();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Ranking Tempat Populer',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 240, 
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: popularPlaces.length,
            itemBuilder: (context, index) { 
              final place = popularPlaces[index];
              return _buildPopularPlaceCard(place);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildPopularPlaceCard(Place place) {
    return SizedBox(
      width: 180,
      child: Card(
        elevation: 3,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        margin: const EdgeInsets.only(right: 12),
        child: InkWell(
          borderRadius: BorderRadius.circular(15),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => ExploreDetailScreen(place: place)),
            );
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(15),
                  topRight: Radius.circular(15),
                ),
                child: Image.network(
                  place.imageUrl,
                  height: 140,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, e, s) => Container(height: 140, color: Colors.grey[200], child: const Icon(Icons.broken_image)),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: Text(
                  place.name,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProvinceSearchSection() {
    final List<String> provinces = MockDataService.getProvinces();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Jelajahi per Provinsi (Top 3 Tempat Wisata)',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        InkWell(
          onTap: () async {
            final String? selectedProvince = await showSearch(
              context: context, 
              delegate: ProvinceSearchDelegate(allProvinces: provinces),
              query: '',
            );
            
            if (selectedProvince != null && selectedProvince.isNotEmpty && mounted) {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ExploreProvinceScreen(provinceName: selectedProvince),
                ),
              );
            }
          },
          child: Card(
            elevation: 2,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  Icon(Icons.search, color: Colors.grey[600]),
                  const SizedBox(width: 0),
                  Text(
                    'Cari provinsi', 
                    style: TextStyle(color: Colors.grey[700], fontSize: 16)
                  ),
                  const Spacer(),
                  const Icon(Icons.chevron_right, color: Colors.grey),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class ProvinceSearchDelegate extends SearchDelegate<String> {
  final List<String> allProvinces;
  ProvinceSearchDelegate({required this.allProvinces});

  @override
  String get searchFieldLabel => 'Ketik nama provinsi...';

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
        icon: const Icon(Icons.clear),
        onPressed: () {
          query = ''; 
          showSuggestions(context);
        },
      ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () {
        close(context, '');
      },
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    return _buildSuggestions(context);
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    return _buildSuggestions(context);
  }
  
  Widget _buildSuggestions(BuildContext context) {
    final List<String> suggestions = allProvinces.where((province) {
      return province.toLowerCase().contains(query.toLowerCase());
    }).toList();

    return ListView.builder(
      itemCount: suggestions.length,
      itemBuilder: (context, index) {
        final province = suggestions[index];
        return ListTile(
          title: Text(province),
          leading: const Icon(Icons.map_outlined),
          onTap: () {
            query = province;
            close(context, province);
          },
        );
      },
    );
  }
}