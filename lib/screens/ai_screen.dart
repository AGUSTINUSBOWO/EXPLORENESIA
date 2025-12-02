import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/my_explore_api_service.dart';
import '../models/ai_suggestion_model.dart';
import '../models/activity_model.dart';
import '../models/travel_plan_model.dart';
import '../database/database_helper.dart';

class AiScreen extends StatefulWidget {
  const AiScreen({Key? key}) : super(key: key);

  @override
  State<AiScreen> createState() => _AiScreenState();
}

class _AiScreenState extends State<AiScreen> {
  final TextEditingController _promptController = TextEditingController();
  final MyExploreAIService _apiService = MyExploreAIService();
  final DatabaseHelper _dbHelper = DatabaseHelper();

  bool _isLoading = false;
  String? _error;
  List<AiDailyPlan> _suggestions = [];


  void _generatePlan() async {
    if (_promptController.text.isEmpty) return;


    FocusScope.of(context).unfocus();

    setState(() {
      _isLoading = true;
      _error = null;
      _suggestions = [];
    });

    try {
      final plans = await _apiService.getItinerary(_promptController.text);
      setState(() {
        _suggestions = plans;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }


  Future<void> _showAddActivityDialog(AiDailyPlan plan, AiActivity activity) async {

    final prefs = await SharedPreferences.getInstance();
    final int? userId = prefs.getInt('userId');

    if (userId == null) {
      _showErrorSnackbar("Error: Pengguna tidak ditemukan.");
      return;
    }


    final List<TravelPlan> userPlans = await _dbHelper.getPlans(userId);

    if (userPlans.isEmpty) {
      _showErrorSnackbar("Buat Rencana Perjalanan dulu di Beranda!");
      return;
    }


    showDialog(
      context: context,
      builder: (BuildContext context) {
        return SimpleDialog(
          title: const Text('Pilih Rencana Perjalanan'),
          children: userPlans.map((travelPlan) {
            return SimpleDialogOption(
              onPressed: () {
                Navigator.pop(context); 
                _addActivityToDatabase(travelPlan, plan.day, activity);
              },
              child: Text(travelPlan.title), 
            );
          }).toList(),
        );
      },
    );
  }


  Future<void> _addActivityToDatabase(
      TravelPlan selectedPlan, int dayNumber, AiActivity aiActivity) async {
        

    final newActivity = Activity(
      planId: selectedPlan.id!, 
      dayNumber: dayNumber,     
      time: aiActivity.time,    
      description: "${aiActivity.description} - ${aiActivity.details}",
    );

    try {
      await _dbHelper.insertActivity(newActivity);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("${aiActivity.description} ditambahkan ke ${selectedPlan.title}!"),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      _showErrorSnackbar("Gagal menyimpan aktivitas: $e");
    }
  }

  void _showErrorSnackbar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("myExploreAI"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // 1. Input Prompt
            TextField(
              controller: _promptController,
              decoration: InputDecoration(
                labelText: "Ketik keinginan perjalananmu...",
                hintText: "Contoh: 3 hari di Yogyakarta, suka alam dan kuliner",
                border: const OutlineInputBorder(),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () => _promptController.clear(),
                ),
              ),
              onSubmitted: (_) => _generatePlan(),
            ),
            const SizedBox(height: 10),
            ElevatedButton.icon(
              onPressed: _isLoading ? null : _generatePlan,
              icon: const Icon(Icons.auto_awesome),
              label: Text(_isLoading ? "Membuat Rencana..." : "Buat Rencana!"),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 48),
              ),
            ),
            
            const SizedBox(height: 16),
            const Divider(),

            Expanded(
              child: _buildResultsWidget(),
            ),
          ],
        ),
      ),
    );
  }


  Widget _buildResultsWidget() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_error != null) {
      return Center(
        child: Text(
          "Error: $_error",
          style: const TextStyle(color: Colors.red),
          textAlign: TextAlign.center,
        ),
      );
    }

    if (_suggestions.isEmpty) {
      return const Center(
        child: Text("Hasil rekomendasi AI akan muncul di sini."),
      );
    }

 
    return ListView.builder(
      itemCount: _suggestions.length,
      itemBuilder: (context, index) {
        final plan = _suggestions[index];
        return Card(
          margin: const EdgeInsets.symmetric(vertical: 8.0),
          elevation: 2,
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Hari ke-${plan.day}",
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const Divider(),
  
                ...plan.activities.map((activity) {
                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: CircleAvatar(
                      child: Text(activity.time.split(':').first), 
                    ),
                    title: Text(activity.description),
                    subtitle: Text(activity.details),
        
                    trailing: IconButton(
                      icon: const Icon(Icons.add_circle, color: Colors.blue),
                      tooltip: "Tambah ke Rencana Perjalanan",
                      onPressed: () => _showAddActivityDialog(plan, activity),
                    ),
                  );
                }),
              ],
            ),
          ),
        );
      },
    );
  }
}