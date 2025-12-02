import 'dart:convert';
import 'dart:async'; // Untuk Timer
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:intl/intl.dart'; 
import 'package:timezone/timezone.dart' as tz;
import 'add_plan_screen.dart';


class OsmGeocodeResult {
  final LatLng location;
  final String name;
  final String type;
  OsmGeocodeResult({required this.location, required this.name, required this.type});
}
class OsmPlace {
  final LatLng location;
  final String name;
  final int id;
  OsmPlace({required this.location, required this.name, required this.id});
}
class PlaceDetails {
  final String description;
  final String? imageUrl;
  PlaceDetails({required this.description, this.imageUrl});
}

class OsmMapScreen extends StatefulWidget {
  final String cityName;
  const OsmMapScreen({Key? key, required this.cityName}) : super(key: key);

  @override
  _OsmMapScreenState createState() => _OsmMapScreenState();
}

class _OsmMapScreenState extends State<OsmMapScreen> {
  final MapController _mapController = MapController();
  bool _isLoading = true;
  String? _errorMessage;
  final List<Marker> _markers = [];
  
  OsmPlace? _selectedPlace;
  PlaceDetails? _placeDetails;
  bool _isDetailsLoading = false;
  late Timer _timer;
  DateTime _currentTime = DateTime.now();

  final Map<String, String> _availableTimezones = {
    'WIB (Jakarta)': 'Asia/Jakarta',
    'WITA (Bali)': 'Asia/Makassar',
    'WIT (Jayapura)': 'Asia/Jayapura',
    'London (GMT)': 'Europe/London',
    'New York (EST)': 'America/New_York',
    'Tokyo (JST)': 'Asia/Tokyo',
    'Sydney (AEST)': 'Australia/Sydney',
    'Mekkah (AST)': 'Asia/Riyadh',
  };

  late String _selectedTimezoneId;
  final Map<String, String> _nominatimHeaders = {
    'User-Agent': 'com.example.pa_124230028.explorenesia',
  };

  @override
  void initState() {
    super.initState();
    _selectedTimezoneId = _availableTimezones.values.first; 
    _loadMapData();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted) {
        setState(() {
          _currentTime = DateTime.now();
        });
      }
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }
 
  Future<OsmGeocodeResult?> _getGeocodeResult(String query) async {
    final url = Uri.parse('https://nominatim.openstreetmap.org/search?q=${Uri.encodeComponent(query)}&format=json&limit=1&countrycodes=id');
    try {
      final response = await http.get(url, headers: _nominatimHeaders);
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data != null && data.isNotEmpty) {
          final result = data[0];
          final lat = double.parse(result['lat']);
          final lon = double.parse(result['lon']);
          final String name = (result['display_name'] as String).split(',')[0];
          final String type = result['type'] as String; 
          return OsmGeocodeResult(location: LatLng(lat, lon), name: name, type: type);
        }
      }
    } catch (e) { print("Error Nominatim: $e"); }
    return null;
  }
  Future<List<OsmPlace>> _fetchNearbyAttractions(LatLng center) async { 
    const double radius = 10000;
    String query = """[out:json];(node(around:$radius,${center.latitude},${center.longitude})["tourism"]["name"];way(around:$radius,${center.latitude},${center.longitude})["tourism"]["name"];);out center;""";
    final url = Uri.parse('https://overpass-api.de/api/interpreter');
    try {
      final response = await http.post(url, body: {'data': query});
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        List<OsmPlace> places = [];
        List elements = data['elements'] ?? [];
        for (var element in elements) {
          if (element['tags'] != null && element['tags']['name'] != null) {
            LatLng location;
            if (element['type'] == 'way' && element['center'] != null) {
              location = LatLng(element['center']['lat'], element['center']['lon']);
            } else if (element['type'] == 'node' && element['lat'] != null) {
              location = LatLng(element['lat'], element['lon']);
            } else { continue; }
            places.add(OsmPlace(id: element['id'], location: location, name: element['tags']['name']));
          }
        }
        return places;
      }
    } catch (e) { print("Error Overpass: $e"); }
    return [];
  }
  Future<void> _fetchPlaceDetails(String placeName) async {
    if (!mounted) return;
    setState(() { _isDetailsLoading = true; _placeDetails = null; });
    try {
      String searchUrl = 'https://id.wikipedia.org/w/api.php?action=query&list=search&srsearch=${Uri.encodeComponent(placeName)}&format=json&utf8=';
      var searchResponse = await http.get(Uri.parse(searchUrl));
      if (searchResponse.statusCode != 200) throw Exception('Gagal mencari di Wikipedia');
      var searchData = json.decode(searchResponse.body);
      if (searchData['query']['search'].isEmpty) {
        throw Exception('Tidak ada artikel Wikipedia ditemukan.');
      }
      String pageTitle = searchData['query']['search'][0]['title'];
      String pageUrl = 'https://id.wikipedia.org/w/api.php?action=query&prop=extracts|pageimages&exintro&explaintext&redirects=1&piprop=thumbnail&pithumbsize=500&titles=${Uri.encodeComponent(pageTitle)}&format=json&utf8=';
      var pageResponse = await http.get(Uri.parse(pageUrl));
      if (pageResponse.statusCode != 200) throw Exception('Gagal mengambil data halaman');
      var pageData = json.decode(pageResponse.body);
      var pages = pageData['query']['pages'];
      var pageId = pages.keys.first;
      String description = pages[pageId]['extract'] ?? 'Deskripsi tidak tersedia.';
      String? imageUrl = pages[pageId]['thumbnail']?['source'];
      if (mounted) {
        setState(() {
          _placeDetails = PlaceDetails(description: description, imageUrl: imageUrl);
          _isDetailsLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _placeDetails = PlaceDetails(description: 'Gagal memuat deskripsi: ${e.toString().replaceAll("Exception: ", "")}', imageUrl: null);
          _isDetailsLoading = false;
        });
      }
    }
  }
  Future<void> _loadMapData() async { 
    if (!mounted) return;
    setState(() { _isLoading = true; _errorMessage = null; _markers.clear(); });
    try {
      final OsmGeocodeResult? geocodeResult = await _getGeocodeResult(widget.cityName);
      if (geocodeResult == null) {
        throw Exception("Lokasi '${widget.cityName}' tidak ditemukan. Cek ejaan.");
      }
      if (!mounted) return;
      _mapController.move(geocodeResult.location, 13.0);
      List<OsmPlace> placesToShow = [];
      bool isAreaSearch = ['administrative', 'city', 'town', 'village', 'region', 'state', 'county'].contains(geocodeResult.type);
      if (isAreaSearch) {
        placesToShow = await _fetchNearbyAttractions(geocodeResult.location);
        if (!mounted) return;
        if (placesToShow.isEmpty) {
          setState(() { _errorMessage = "Tidak ada tempat wisata ditemukan di area ini."; });
        }
      } else {
        placesToShow.add(OsmPlace(location: geocodeResult.location, name: geocodeResult.name, id: 0));
      }
      List<Marker> markers = placesToShow.map((place) {
        return Marker(
          width: 80.0,
          height: 80.0,
          point: place.location,
          child: GestureDetector(
            onTap: () {
              if (mounted) {
                setState(() {
                  _selectedPlace = place;
                  _isDetailsLoading = true;
                  _placeDetails = null;
                  _mapController.move(place.location, 14.0);
                });
                _fetchPlaceDetails(place.name); 
              }
            },
            child: Icon(Icons.location_pin, color: Theme.of(context).primaryColor, size: 40),
          ),
        );
      }).toList();
      if (mounted) setState(() { _markers.addAll(markers); });
    } catch (e) {
       if (mounted) setState(() { _errorMessage = e.toString().replaceAll("Exception: ", ""); });
    } finally {
       if (mounted) setState(() { _isLoading = false; });
    }
  }
  void _onAddToPlanPressed() { /* ... (sama) ... */ 
    if (_selectedPlace == null || !mounted) return;
    final String destinationName = _selectedPlace!.name;
     setState(() { _selectedPlace = null; });
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => AddPlanScreen(prefilledDestination: destinationName)),
    ).then((planWasCreated) {
       if (planWasCreated == true && mounted) {
         Navigator.pop(context, true);
       }
    });
  }

  String _getIndonesianTimezone(LatLng location) {
    double longitude = location.longitude;
    if (longitude >= 127.0) return "WIT"; 
    if (longitude >= 114.0) return "WITA";
    return "WIB";
  }


  String _getIanaIdForZone(String zone) {
    if (zone == "WIB") return "Asia/Jakarta";
    if (zone == "WITA") return "Asia/Makassar";
    if (zone == "WIT") return "Asia/Jayapura";
    return "Asia/Jakarta"; 
  }

  String _convertTime(DateTime now, String ianaTimezoneId) {
    try {
      final format = DateFormat('HH:mm:ss', 'id_ID');
      final location = tz.getLocation(ianaTimezoneId);
      final zonedTime = tz.TZDateTime.from(now, location);
      return format.format(zonedTime);
    } catch (e) {
      print("Error konversi waktu: $e");
      return "--:--:--";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Peta: ${widget.cityName}"),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: LatLng(-2.5489, 118.0149),
              initialZoom: 11.0,
              onTap: (tapPosition, point) {
                 if (mounted) setState(() { _selectedPlace = null; });
              },
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png',
                subdomains: const ['a', 'b', 'c'],
                userAgentPackageName: 'com.example.pa_124230028.explorenesia',
              ),
              MarkerLayer(markers: _markers),
            ],
          ),
          if (_isLoading)
            const Center(child: CircularProgressIndicator()),
          if (_errorMessage != null)
            Positioned(
              top: 10, left: 10, right: 10,
              child: Material(
                elevation: 4, borderRadius: BorderRadius.circular(10),
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration( color: Colors.redAccent.withOpacity(0.9), borderRadius: BorderRadius.circular(10)),
                  child: Text(_errorMessage!, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              ),
            ),
          AnimatedPositioned(
            duration: const Duration(milliseconds: 300),
            bottom: _selectedPlace != null ? 0 : -450,
            left: 0,
            right: 0,
            child: Material(
              elevation: 20,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
              child: Container(
                constraints: BoxConstraints(
                  maxHeight: MediaQuery.of(context).size.height * 0.6,
                ),
                child: SafeArea(
                  top: false,
                  child: _buildPlaceDetailsPanel(), 
                ),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildPlaceDetailsPanel() {
    if (_isDetailsLoading) {
      return const SizedBox(
        height: 300,
        child: Center(child: CircularProgressIndicator()),
      );
    }
    
    String localZoneLabel = "WIB";
    String localIanaId = "Asia/Jakarta";

    if (_selectedPlace != null) {
      localZoneLabel = _getIndonesianTimezone(_selectedPlace!.location);
      localIanaId = _getIanaIdForZone(localZoneLabel);
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (_placeDetails?.imageUrl != null)
            ClipRRect(
              borderRadius: BorderRadius.circular(12.0),
              child: Image.network(
                _placeDetails!.imageUrl!,
                height: 180,
                width: double.infinity,
                fit: BoxFit.cover,
                loadingBuilder: (context, child, p) => (p == null) ? child : Container(height: 180, color: Colors.grey[200], child: const Center(child: CircularProgressIndicator())),
                errorBuilder: (context, e, s) => Container(height: 180, color: Colors.grey[200], child: const Center(child: Icon(Icons.image_not_supported, color: Colors.grey))),
              ),
            ),
          
          const SizedBox(height: 16),

          Text(
            _selectedPlace?.name ?? "Memuat...",
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          
          const SizedBox(height: 20),

          const Text(
            "Waktu di Lokasi",
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black54),
          ),
          const SizedBox(height: 8),
          

          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Theme.of(context).primaryColor.withOpacity(0.08),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  localZoneLabel, 
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).primaryColor,
                  ),
                ),
                const SizedBox(width: 16),
                Text(
                  _convertTime(_currentTime, localIanaId),
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'monospace',
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 12),
          

          Row(
            children: [
              Expanded(
                flex: 3, 
                child: DropdownButtonFormField<String>(
                  value: _selectedTimezoneId,
                  items: _availableTimezones.entries.map((entry) {
                    return DropdownMenuItem<String>(
                      value: entry.value, 
                      child: Text(
                        entry.key, 
                        style: const TextStyle(fontSize: 14),
                        overflow: TextOverflow.ellipsis,
                      ),
                    );
                  }).toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() {
                        _selectedTimezoneId = value;
                      });
                    }
                  },
                  decoration: InputDecoration(
                    labelText: 'Konversi ke',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              

              Expanded(
                flex: 2, 
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 13), 
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: Text(
                      _convertTime(_currentTime, _selectedTimezoneId),
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'monospace',
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),


          const Text(
            "Deskripsi",
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black54),
          ),
          const SizedBox(height: 8),
          Text(
            _placeDetails?.description ?? "...",
            style: TextStyle(fontSize: 15, color: Colors.grey[800], height: 1.5),
            textAlign: TextAlign.justify,
          ),
          
          const SizedBox(height: 24),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _onAddToPlanPressed,
              icon: const Icon(Icons.add_location_alt_outlined),
              label: const Text("Jadikan Rencana"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).primaryColor,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)
              ),
            ),
          )
        ],
      ),
    );
  }
}