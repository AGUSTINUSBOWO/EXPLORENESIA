

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../database/database_helper.dart'; 
import '../models/feedback_model.dart';   

class FeedbackScreen extends StatefulWidget {
  const FeedbackScreen({Key? key}) : super(key: key);

  @override
  _FeedbackScreenState createState() => _FeedbackScreenState();
}

class _FeedbackScreenState extends State<FeedbackScreen> {
  final _suggestionController = TextEditingController();
  final _impressionController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  final dbHelper = DatabaseHelper();
  int? _userId;

  @override
  void initState() {
    super.initState();
    _loadUserFeedback();
  }

  Future<void> _loadUserFeedback() async {
    final prefs = await SharedPreferences.getInstance();
    _userId = prefs.getInt('userId');
    if (_userId == null) return;

    final feedbackList = await dbHelper.getFeedbackForUser(_userId!);
    if (feedbackList.isNotEmpty && mounted) {

      setState(() {
        _suggestionController.text = feedbackList.first.suggestion;
        _impressionController.text = feedbackList.first.impression;
      });
    }
  }
  
  void _submitFeedback() async {
    if (_formKey.currentState!.validate()) {
      if (_userId == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Error: User tidak ditemukan.')),
        );
        return;
      }

      final feedback = FeedbackModel(
        userId: _userId!,
        suggestion: _suggestionController.text,
        impression: _impressionController.text,
      );


      await dbHelper.insertFeedback(feedback);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Terima kasih! Feedback Anda telah diperbarui.'), backgroundColor: Colors.green),
        );
        Navigator.pop(context);
      }
    }
  }


  @override
  Widget build(BuildContext context) {
    final Color primaryColor = Theme.of(context).primaryColor;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Saran dan Kesan'),
        centerTitle: true,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(24.0),
          children: [
            Container(
              padding: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: primaryColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12.0),
              ),
              child: const Row(
                children: [
                  Icon(Icons.lightbulb_outline, size: 40, color: Colors.blueAccent),
                  SizedBox(width: 16),
                  Expanded(
                    child: Text(
                      'Saran dan Kesan untuk Mata Kuliah Pemrograman Aplikasi Mobile',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            TextFormField(
              controller: _suggestionController,
              decoration: _inputDecoration(
                label: 'Saran',
                hint: 'Apa Saran Anda Untuk Mata Kuliah Pemrograman Aplikasi Mobile?',
                icon: Icons.edit_note,
                primaryColor: primaryColor
              ),
              maxLines: 5,
              validator: (value) {
                if (value == null || value.isEmpty) return 'Saran tidak boleh kosong.';
                return null;
              },
            ),
            const SizedBox(height: 24),
            TextFormField(
              controller: _impressionController,
              decoration: _inputDecoration(
                label: 'Kesan',
                hint: 'Bagaimana Kesan Anda Untuk Mata Kuliah Pemrograman Aplikasi Mobile?',
                icon: Icons.sentiment_satisfied_outlined,
                primaryColor: primaryColor
              ),
              maxLines: 5,
              validator: (value) {
                if (value == null || value.isEmpty) return 'Kesan tidak boleh kosong.';
                return null;
              },
            ),
            const SizedBox(height: 32),
            ElevatedButton.icon(
              onPressed: _submitFeedback,
              icon: const Icon(Icons.send_outlined),
              label: const Text('KIRIM / PERBARUI'), 
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.0),
                ),
                elevation: 5,
                textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }

  InputDecoration _inputDecoration({required String label, required String hint, required IconData icon, required Color primaryColor}) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      prefixIcon: Icon(icon, color: primaryColor),
      filled: true,
      fillColor: Colors.grey[100],
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.0),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.0),
        borderSide: BorderSide(color: primaryColor),
      ),
      alignLabelWithHint: true,
    );
  }
}