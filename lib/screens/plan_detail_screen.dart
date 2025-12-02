// lib/screens/plan_detail_screen.dart (FIXED: URL Google Maps)

import 'package:flutter/material.dart';
import 'package:intl/intl.dart'; 
import 'package:url_launcher/url_launcher.dart'; // Sudah benar

import '../database/database_helper.dart';
import '../models/activity_model.dart';
import '../models/travel_plan_model.dart';
import 'add_plan_screen.dart';

class PlanDetailScreen extends StatefulWidget {
  final TravelPlan plan;
  final bool isAdminView;

  const PlanDetailScreen({
    Key? key,
    required this.plan,
    this.isAdminView = false,
  }) : super(key: key);

  @override
  _PlanDetailScreenState createState() => _PlanDetailScreenState();
}

class _PlanDetailScreenState extends State<PlanDetailScreen> {
  final dbHelper = DatabaseHelper();
  late Future<Map<int, List<Activity>>> _groupedActivities;

  @override
  void initState() {
    super.initState();
    _loadActivities();
  }

  void _loadActivities() {
    setState(() {
      _groupedActivities = _getGroupedActivities();
    });
  }

  Future<Map<int, List<Activity>>> _getGroupedActivities() async {
    final activities = await dbHelper.getActivitiesForPlan(widget.plan.id!);
    final Map<int, List<Activity>> grouped = {};
    for (var activity in activities) {
      if (!grouped.containsKey(activity.dayNumber)) grouped[activity.dayNumber] = [];
      grouped[activity.dayNumber]!.add(activity);
    }
    return grouped;
  }
  
  // --- ▼▼▼ PERBAIKAN DI FUNGSI INI ▼▼▼ ---
  Future<void> _launchGoogleMaps(String destination) async {
    final String query = Uri.encodeComponent(destination);
    
    // --- BARIS INI YANG DIPERBAIKI ---
    final String googleMapsUrl = "https://www.google.com/maps/search/?api=1&query=$query";
    // --- AKHIR PERBAIKAN ---

    final Uri uri = Uri.parse(googleMapsUrl);

    try {
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        throw 'Tidak bisa membuka Google Maps. Pastikan aplikasi Google Maps terinstal.';
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Gagal membuka peta: ${e.toString()}')),
        );
      }
    }
  }
  // --- ▲▲▲ AKHIR PERBAIKAN ▲▲▲ ---

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text(widget.plan.title),
        centerTitle: true,
      ),
      body: FutureBuilder<Map<int, List<Activity>>>(
        future: _groupedActivities,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          
          final groupedData = snapshot.data ?? {};
          final sortedDays = groupedData.keys.toList()..sort();

          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 80),
            children: [
              _buildPlanHeader(),
              const SizedBox(height: 24),
              const Text(
                'Rencana Harian',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const Divider(height: 20),

              if (groupedData.isEmpty) _buildEmptyState(),
              
              ...sortedDays.map((day) {
                final activities = groupedData[day]!;
                return _buildDaySection(day, activities);
              }),
            ],
          );
        },
      ),
      floatingActionButton: widget.isAdminView
        ? null
        : FloatingActionButton.extended(
            onPressed: () async {
              final result = await Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => AddPlanScreen(plan: widget.plan)),
              );
              
              if (result == true && mounted) {
                Navigator.pop(context, true); 
              }
            },
            icon: const Icon(Icons.edit_note_outlined),
            label: const Text('Edit Rencana'),
            backgroundColor: Theme.of(context).primaryColor,
            foregroundColor: Colors.white,
          ),
    );
  }

  Widget _buildPlanHeader() {
    String formattedBudget = "";
    if (widget.plan.budgetAmount != null && widget.plan.budgetAmount! > 0) {
      final format = NumberFormat.decimalPattern('id_ID');
      formattedBudget = "${widget.plan.budgetCurrency ?? ''} ${format.format(widget.plan.budgetAmount)}";
    }

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: _buildHeaderInfo(Icons.location_on, 'Destinasi', widget.plan.destination),
                ),
                IconButton(
                  icon: Icon(Icons.directions_outlined, color: Theme.of(context).primaryColor, size: 30),
                  tooltip: 'Buka di Google Maps',
                  onPressed: () => _launchGoogleMaps(widget.plan.destination), 
                ),
              ],
            ),
            const SizedBox(height: 12),
            _buildHeaderInfo(Icons.calendar_today, 'Tanggal', widget.plan.date),
            
            if (widget.plan.startTime != null && widget.plan.startTime!.isNotEmpty) ...[
              const SizedBox(height: 12),
              _buildHeaderInfo(Icons.access_time_outlined, 'Jam Mulai', widget.plan.startTime!),
            ],
            
            if (formattedBudget.isNotEmpty) ...[
              const SizedBox(height: 12),
              _buildHeaderInfo(Icons.wallet_outlined, 'Perkiraan Budget', formattedBudget),
            ],

            if (widget.plan.notes != null && widget.plan.notes!.isNotEmpty) ...[
              const Divider(height: 24),
              _buildHeaderInfo(Icons.note_alt, 'Catatan Umum', widget.plan.notes!),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderInfo(IconData icon, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: Theme.of(context).primaryColor, size: 20),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: const TextStyle(color: Colors.grey, fontSize: 14)),
              const SizedBox(height: 2),
              Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDaySection(int day, List<Activity> activities) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Hari $day',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Theme.of(context).primaryColor),
          ),
          const SizedBox(height: 8),
          ...activities.map((activity) => _buildActivityCard(activity)),
        ],
      ),
    );
  }

  Widget _buildActivityCard(Activity activity) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blue.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.access_time, color: Colors.blueAccent),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(activity.time, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black87)),
                  const SizedBox(height: 4),
                  Text(activity.description, style: const TextStyle(color: Colors.black54)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Container(
      padding: const EdgeInsets.all(24),
      margin: const EdgeInsets.only(top: 20),
      child: Column(
        children: [
          Icon(Icons.event_busy_outlined, size: 80, color: Colors.grey[400]),
          const SizedBox(height: 16),
          const Text(
            'Belum ada kegiatan',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black54),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            'Anda belum menambahkan rencana harian. Klik tombol "Edit Rencana" untuk memulai.',
            style: TextStyle(color: Colors.grey[600]),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}