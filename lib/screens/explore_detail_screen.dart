import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/mock_data.dart';
import '../database/database_helper.dart'; 
import '../models/saved_place_model.dart'; 
import 'add_plan_screen.dart'; 

class ExploreDetailScreen extends StatefulWidget {
  final Place place;

  const ExploreDetailScreen({Key? key, required this.place}) : super(key: key);

  @override
  _ExploreDetailScreenState createState() => _ExploreDetailScreenState();
}

class _ExploreDetailScreenState extends State<ExploreDetailScreen> {
  final dbHelper = DatabaseHelper();
  bool _isSaved = false;
  int? _userId;
  SavedPlace? _savedPlaceInstance;

  @override
  void initState() {
    super.initState();
    _checkIfSaved();
  }


  Future<void> _checkIfSaved() async {
    final prefs = await SharedPreferences.getInstance();
    _userId = prefs.getInt('userId');
    if (_userId == null) return;

    final existingPlace = await dbHelper.getSavedPlaceByName(_userId!, widget.place.name);
    if (existingPlace != null) {
      if (mounted) {
        setState(() {
          _isSaved = true;
          _savedPlaceInstance = existingPlace;
        });
      }
    }
  }


  void _toggleSavePlace() async {
    if (_userId == null) return;

    if (_isSaved) {

      if (_savedPlaceInstance?.id != null) {
        await dbHelper.deleteSavedPlace(_savedPlaceInstance!.id!);
        if (mounted) {
          setState(() {
            _isSaved = false;
            _savedPlaceInstance = null;
          });
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Tempat dihapus dari daftar'), backgroundColor: Colors.red),
          );
        }
      }
    } else {

      final newPlace = SavedPlace.fromMap(widget.place.toMap(_userId!));
      final id = await dbHelper.insertSavedPlace(newPlace);
      if (mounted) {
        setState(() {
          _isSaved = true;
          _savedPlaceInstance = SavedPlace.fromMap(newPlace.toMap()..['id'] = id);
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Tempat berhasil disimpan!'), backgroundColor: Colors.green),
        );
      }
    }
  }

  void _navigateToCreatePlan() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AddPlanScreen(
       
          prefilledDestination: widget.place.name,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.place.name),
   
      ),
      body: ListView(
        children: [
          // 1. Gambar
          Image.network(
            widget.place.imageUrl,
            height: 250,
            width: double.infinity,
            fit: BoxFit.cover,
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) return child;
              return Container(
                height: 250,
                color: Colors.grey[200],
                child: const Center(child: CircularProgressIndicator()),
              );
            },
            errorBuilder: (context, error, stackTrace) {
              return Container(
                height: 250,
                color: Colors.grey[200],
                child: Icon(Icons.broken_image, color: Colors.grey[400], size: 50),
              );
            },
          ),
          
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.place.name,
                  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(Icons.location_on_outlined, size: 16, color: Colors.grey[600]),
                    const SizedBox(width: 4),
                    Text(
                      widget.place.province,
                      style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                    ),
                  ],
                ),
                const Divider(height: 32),
                
          
                const Text(
                  "Deskripsi",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(
                  widget.place.description,
                  style: const TextStyle(fontSize: 15, height: 1.5),
                  textAlign: TextAlign.justify,
                ),
                const SizedBox(height: 24),
                
             
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: _navigateToCreatePlan,
                    icon: const Icon(Icons.edit_calendar_outlined),
                    label: const Text('Buat Rencana Perjalanan'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      backgroundColor: Theme.of(context).primaryColor,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ),
                const SizedBox(height: 12), 
                
               
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: _toggleSavePlace, 
                    icon: Icon(
                      _isSaved ? Icons.bookmark : Icons.bookmark_border, 
                      color: Theme.of(context).primaryColor,
                    ),
                    label: Text(
                      _isSaved ? 'Hapus dari Simpanan' : 'Simpan Tempat Wisata',
                      style: TextStyle(
                        fontSize: 16, 
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).primaryColor
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      side: BorderSide(color: Theme.of(context).primaryColor, width: 2),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ),
         
              ],
            ),
          ),
        ],
      ),
    );
  }
}