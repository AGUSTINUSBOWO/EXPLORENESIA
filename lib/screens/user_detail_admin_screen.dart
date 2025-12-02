import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import '../models/feedback_model.dart';
import '../models/travel_plan_model.dart';
import 'plan_detail_screen.dart';

class UserDetailAdminScreen extends StatefulWidget {
  final int userId;
  final String username;

  const UserDetailAdminScreen({
    Key? key,
    required this.userId,
    required this.username,
  }) : super(key: key);

  @override
  _UserDetailAdminScreenState createState() => _UserDetailAdminScreenState();
}

class _UserDetailAdminScreenState extends State<UserDetailAdminScreen> {
  final dbHelper = DatabaseHelper();
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: Colors.grey[100],
        appBar: AppBar(
          title: Text(widget.username),
          backgroundColor: Colors.grey[900],
          foregroundColor: Colors.white,
          bottom: const TabBar(
            indicatorColor: Colors.blueAccent,
            indicatorWeight: 3,
            tabs: [
              Tab(
                icon: Icon(Icons.card_travel_outlined),
                text: 'Rencana Perjalanan',
              ),
              Tab(
                icon: Icon(Icons.feedback_outlined),
                text: 'Saran & Kesan',
              ),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildPlansList(),
            _buildFeedbackList(),
          ],
        ),
      ),
    );
  }

  Widget _buildPlansList() {
    return FutureBuilder<List<TravelPlan>>(
      future: dbHelper.getPlans(widget.userId),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) return const Center(child: CircularProgressIndicator());
        if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return _buildEmptyState('Pengguna ini belum membuat rencana perjalanan.');
        }
        
        final plans = snapshot.data!;
        return ListView.builder(
          padding: const EdgeInsets.all(8.0),
          itemCount: plans.length,
          itemBuilder: (context, index) {
            final plan = plans[index];
            return Card(
              elevation: 3,
              margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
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
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => PlanDetailScreen(plan: plan, isAdminView: true)),
                  );
                },
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildFeedbackList() {
    return FutureBuilder<List<FeedbackModel>>(
      future: dbHelper.getFeedbackForUser(widget.userId),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) return const Center(child: CircularProgressIndicator());
        if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return _buildEmptyState('Pengguna ini belum memberikan saran atau kesan.');
        }

        final feedbacks = snapshot.data!;
        return ListView.builder(
          padding: const EdgeInsets.all(12.0),
          itemCount: feedbacks.length,
          itemBuilder: (context, index) {
            final feedback = feedbacks[index];
            return Card(
              elevation: 3,
              margin: const EdgeInsets.symmetric(vertical: 6),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.edit_note, color: Colors.blueAccent),
                        SizedBox(width: 8),
                        Text('Saran', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(feedback.suggestion, style: const TextStyle(color: Colors.black87)),
                    const Divider(height: 24),
                    const Row(
                      children: [
                        Icon(Icons.sentiment_satisfied_outlined, color: Colors.green),
                        SizedBox(width: 8),
                        Text('Kesan', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(feedback.impression, style: const TextStyle(color: Colors.black87)),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildEmptyState(String message) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.search_off, size: 80, color: Colors.grey[400]),
            const SizedBox(height: 16),
            Text(
              'Tidak Ada Data',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.grey[600]),
            ),
            const SizedBox(height: 8),
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey[500]),
            ),
          ],
        ),
      ),
    );
  }
}