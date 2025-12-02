import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:intl/intl.dart';
import '../database/database_helper.dart';
import '../models/travel_plan_model.dart';
import 'plan_detail_screen.dart';
import 'osm_map_screen.dart'; 
import '../models/saved_place_model.dart';
import 'add_plan_screen.dart'; 

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final dbHelper = DatabaseHelper();
  Future<List<TravelPlan>>? _plansFuture;

  Future<List<SavedPlace>>? _savedPlacesFuture;

  String? _username;
  bool _countdownSnackbarShown = false;
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadAllData();
  }

  void _loadAllData() async {
    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getInt('userId');
    final username = prefs.getString('username');
    
    if (userId != null) {
      setState(() {
        _username = username;
     
        _plansFuture = dbHelper.getPlans(userId);
    
        _savedPlacesFuture = dbHelper.getSavedPlaces(userId);
        
        _countdownSnackbarShown = false;
      });
      WidgetsBinding.instance.addPostFrameCallback((_) {
         if (mounted) {
           _checkAndShowCountdownSnackbar();
         }
      });
    } else {
       setState(() {
         _username = "Pengguna";
         _plansFuture = Future.value([]);
         _savedPlacesFuture = Future.value([]); 
       });
    }
  }
  

  Future<void> _checkAndShowCountdownSnackbar() async {
    if (_plansFuture == null || !mounted || _countdownSnackbarShown) return;
    try {
      List<TravelPlan> plans = await _plansFuture!;
      TravelPlan? nearestUpcomingPlan;
      DateTime now = DateTime.now();
      Duration shortestDuration = const Duration(days: 365 * 10);
      for (var plan in plans) {
        try {
          DateTime planDate = DateFormat('yyyy-MM-dd').parse(plan.date);
           DateTime startOfToday = DateTime(now.year, now.month, now.day);
          if (planDate.isAfter(startOfToday)) {
            Duration duration = planDate.difference(now);
            if (duration < shortestDuration) {
              shortestDuration = duration;
              nearestUpcomingPlan = plan;
            }
          }
        } catch (e) { continue; }
      }
      if (nearestUpcomingPlan != null && mounted) {
        String countdownMessage = _formatDuration(shortestDuration);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('🗓️ Perjalanan "${nearestUpcomingPlan.title}" $countdownMessage'),
            backgroundColor: Theme.of(context).primaryColor.withOpacity(0.9),
            duration: const Duration(seconds: 8),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            margin: const EdgeInsets.all(10),
          ),
        );
         _countdownSnackbarShown = true;
      }
    } catch (e) { print("Error showing countdown snackbar: $e"); }
  }
  String _formatDuration(Duration duration) {
    if (duration.isNegative) return "sudah lewat.";
    int totalDays = duration.inDays;
    int hours = duration.inHours % 24;
    int minutes = duration.inMinutes % 60;
    List<String> parts = [];
    int weeks = totalDays ~/ 7;
    int days = totalDays % 7;
    if (weeks > 0) parts.add("$weeks minggu");
    if (days > 0) parts.add("$days hari");
    if (hours > 0 && weeks == 0) parts.add("$hours jam");
    if (minutes > 0 && weeks == 0 && days == 0) parts.add("$minutes menit");
    if (parts.isEmpty && duration.inSeconds > 0) return "kurang dari 1 menit lagi!";
    if (parts.isEmpty && duration.inSeconds <= 0) return "dimulai hari ini!";
    if (parts.length > 1) {
      String lastPart = parts.removeLast();
      return "tinggal ${parts.join(', ')} dan $lastPart lagi!";
    } else if (parts.isNotEmpty){
      return "tinggal ${parts.first} lagi!";
    } else {
      return "segera dimulai!";
    }
  }

  void _navigateToMapScreen() async {
    final String cityName = _searchController.text;
    if (cityName.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Harap masukkan nama kota atau wilayah.')),
      );
      return;
    }
    FocusManager.instance.primaryFocus?.unfocus();
    

    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => OsmMapScreen(cityName: cityName),
      ),
    );
    if (result == true && mounted) {
      _loadAllData(); 
      _searchController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: RefreshIndicator(
        onRefresh: () async => _loadAllData(), 
        child: ListView(
          children: [
            _buildNewHeader(), 
            _buildPlanSection(), 
         
            _buildSavedPlacesSection(),
           
          ],
        ),
      ),
    );
  }


  Widget _buildNewHeader() {
    return Container(
      padding: const EdgeInsets.all(24.0),
      decoration: BoxDecoration(
        color: Theme.of(context).primaryColor,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Selamat datang,',
              style: TextStyle(
                fontSize: 22,
                color: Colors.white70,
              ),
            ),
            Text(
              _username ?? 'Pengguna',
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 24),
            _buildSearchCallToAction(),
          ],
        ),
      ),
    );
  }
  Widget _buildSearchCallToAction() {
    return Card(
      elevation: 8.0,
      shadowColor: Colors.black.withOpacity(0.3),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.0),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '🌍 Mau liburan ke mana?',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Mulai rencana barumu dengan mencari destinasi.',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Cari kota atau tempat (mis: Solo)',
                prefixIcon: Icon(
                  Icons.search,
                  color: Theme.of(context).primaryColor,
                ),
                filled: true,
                fillColor: Colors.grey[150],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.0),
                  borderSide: BorderSide.none,
                ),
                contentPadding: EdgeInsets.zero,
              ),
              onSubmitted: (value) => _navigateToMapScreen(),
            ),
          ],
        ),
      ),
    );
  }


  Widget _buildPlanSection() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0), 
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Rencana Perjalanan Saya',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          FutureBuilder<List<TravelPlan>>(
            future: _plansFuture,
            builder: (context, snapshot) {
              if (_plansFuture == null || snapshot.connectionState == ConnectionState.waiting) {
                return const Center(heightFactor: 5, child: CircularProgressIndicator());
              }
              if (snapshot.hasError) {
                return _buildErrorState('Gagal memuat rencana: ${snapshot.error}');
              }
              if (!snapshot.hasData || snapshot.data!.isEmpty) {
                return _buildEmptyState(); 
              }
              final plans = snapshot.data!;
              return ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: plans.length,
                itemBuilder: (context, index) {
                  final plan = plans[index];
                  return Card(
                    elevation: 3,
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      leading: CircleAvatar(
                        backgroundColor: Theme.of(context).primaryColor.withOpacity(0.1),
                        child: Icon(Icons.flight_takeoff, color: Theme.of(context).primaryColor),
                      ),
                      title: Text(plan.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Text('${plan.destination}  •  ${plan.date}'),
                      trailing: const Icon(Icons.chevron_right, color: Colors.grey),
                      onTap: () async {
                        final result = await Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => PlanDetailScreen(plan: plan)),
                        );
                        if (result == true) {
                          _loadAllData(); 
                        }
                      },
                    ),
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }


  Widget _buildSavedPlacesSection() {
    return Padding(
      padding: const EdgeInsets.all(16.0), 
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Tempat Tersimpan',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          FutureBuilder<List<SavedPlace>>(
            future: _savedPlacesFuture,
            builder: (context, snapshot) {
              if (_savedPlacesFuture == null || snapshot.connectionState == ConnectionState.waiting) {
                return const Center(heightFactor: 3, child: CircularProgressIndicator());
              }
              if (snapshot.hasError) {
                return _buildErrorState('Gagal memuat tempat tersimpan: ${snapshot.error}');
              }
              if (!snapshot.hasData || snapshot.data!.isEmpty) {
                return _buildEmptyStateSavedPlaces(); 
              }

              final places = snapshot.data!;
              return SizedBox(
                height: 200,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: places.length,
                  itemBuilder: (context, index) {
                    final place = places[index];
                    return _buildSavedPlaceCard(place); 
                  },
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSavedPlaceCard(SavedPlace place) {
    return SizedBox(
      width: 280, 
      child: Card(
        elevation: 3,
        margin: const EdgeInsets.only(right: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        child: InkWell(
          borderRadius: BorderRadius.circular(15),
          onTap: () async {

            final result = await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => AddPlanScreen(prefilledDestination: place.name),
              ),
            );
            if (result == true && mounted) {
              _loadAllData();
            }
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
                  height: 100,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, e, s) => Container(
                    height: 100,
                    color: Colors.grey[200],
                    child: const Icon(Icons.broken_image, color: Colors.grey),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      place.name,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      place.province, 
                      style: TextStyle(fontSize: 13, color: Colors.grey[700]),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      "Klik untuk buat rencana perjalanan", 
                      style: TextStyle(fontSize: 13, color: Theme.of(context).primaryColor, fontStyle: FontStyle.italic),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyStateSavedPlaces() {
     return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ]
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(Icons.bookmark_border, size: 60, color: Colors.grey[400]),
          const SizedBox(height: 16),
          const Text(
            'Belum Ada Tempat Tersimpan',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            'Tempat yang kamu simpan dari menu "Fitur" akan muncul di sini.',
            style: TextStyle(color: Colors.grey[600], fontSize: 14, height: 1.4),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
   }

  Widget _buildEmptyState() {
     return Container(
      padding: const EdgeInsets.all(24),
      margin: const EdgeInsets.only(top: 20, bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ]
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(Icons.map_outlined, size: 80, color: Colors.grey[400]),
          const SizedBox(height: 16),
          const Text(
            'Belum Ada Rencana',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            'Mulai petualanganmu!\nCari destinasi di kotak pencarian di atas.',
            style: TextStyle(color: Colors.grey[600], fontSize: 15, height: 1.4),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
   }
   Widget _buildErrorState(String errorMessage) {
     return Container(
      padding: const EdgeInsets.all(24),
      margin: const EdgeInsets.only(top: 40),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(Icons.error_outline, size: 80, color: Colors.redAccent[100]),
          const SizedBox(height: 16),
          const Text('Oops! Terjadi Kesalahan', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black54), textAlign: TextAlign.center),
          const SizedBox(height: 8),
          Text(errorMessage, style: TextStyle(color: Colors.grey[600]), textAlign: TextAlign.center),
           const SizedBox(height: 16),
           ElevatedButton.icon(
             onPressed: _loadAllData, 
             icon: const Icon(Icons.refresh),
             label: const Text("Coba Lagi"),
            style: ElevatedButton.styleFrom(foregroundColor: Colors.white, backgroundColor: Theme.of(context).primaryColor),
           )
        ],
      ),
    );
   }
}