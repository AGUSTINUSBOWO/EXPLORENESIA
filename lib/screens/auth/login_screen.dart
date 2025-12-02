// lib/screens/auth/login_screen.dart (BCRYPT Version)

import 'package:bcrypt/bcrypt.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

// --- ▼▼▼ IMPORT YANG DIPERLUKAN ▼▼▼ ---
import '../../models/travel_plan_model.dart';
import '../../utils/notification_helper.dart'; 
// --- ▲▲▲ AKHIR IMPORT ▲▲▲ ---

import '../../database/database_helper.dart';
import '../main_screen.dart';
import 'register_screen.dart';
import '../admin_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  final dbHelper = DatabaseHelper();
  
  final NotificationHelper _notificationHelper = NotificationHelper();

  void _login() async {
    if (_formKey.currentState!.validate()) {
      String username = _usernameController.text;
      String password = _passwordController.text;

      // --- Logika Login Admin ---
      if (username.toLowerCase() == 'admin' && password == 'admin') {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setBool('isAdmin', true);
        await prefs.setString('username', 'Admin');
        await prefs.setInt('userId', 0); 
        
        if(mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Login berhasil! Selamat datang, Admin.'), backgroundColor: Colors.green),
          );
          Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => const AdminScreen()), (Route<dynamic> route) => false);
        }
        return;
      }

      // --- Logika Login Pengguna Biasa (BCRYPT) ---
      var user = await dbHelper.getUserByUsername(username);

      if (!mounted) return;

      if (user != null && BCrypt.checkpw(password, user['password'])) {
        final prefs = await SharedPreferences.getInstance();
        int userId = user['id']; 
        await prefs.setInt('userId', userId);
        await prefs.setString('username', user['username']);
        await prefs.setBool('isAdmin', false);

        await _checkAndShowUpcomingPlanNotification(userId);

        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Login berhasil!'), backgroundColor: Colors.green),
        );
        
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const MainScreen()),
          (Route<dynamic> route) => false,
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Username atau password salah!')),
        );
      }
    }
  }

  // --- FUNGSI NOTIFIKASI (TIDAK DIUBAH) ---
  Future<void> _checkAndShowUpcomingPlanNotification(int userId) async {
    try {
      List<TravelPlan> plans = await dbHelper.getPlans(userId);
      TravelPlan? nearestUpcomingPlan;
      DateTime now = DateTime.now();
      DateTime oneWeekFromNow = now.add(const Duration(days: 7));
      Duration shortestDuration = const Duration(days: 365); 

      for (var plan in plans) {
        try {
          final String dateStr = plan.date;
          final String timeStr = plan.startTime ?? '00:00'; 
          
          String formattedTimeStr = '00:00';
          if (timeStr.contains(':')) {
            final timeParts = timeStr.split(':');
            formattedTimeStr = '${timeParts[0].padLeft(2, '0')}:${timeParts[1].padLeft(2, '0')}';
          }
          
          final DateTime planDateTime = DateTime.parse('$dateStr $formattedTimeStr');

          if (planDateTime.isAfter(now) && planDateTime.isBefore(oneWeekFromNow)) {
            Duration duration = planDateTime.difference(now);
            if (duration < shortestDuration) {
              shortestDuration = duration;
              nearestUpcomingPlan = plan;
            }
          }
        } catch (e) { 
          print("Gagal parse waktu rencana: $e");
        }
      }

      if (nearestUpcomingPlan != null) {
        int daysLeft = shortestDuration.inDays;
        String dayText = "segera";
        
        if (daysLeft > 1) {
          dayText = "dalam $daysLeft hari";
        } else if (daysLeft == 1 || (daysLeft == 0 && shortestDuration.inHours >= 1)) {
          dayText = "besok";
        } else if (daysLeft == 0 && shortestDuration.inHours < 1) {
          dayText = "kurang dari 1 jam lagi";
        }

        await _notificationHelper.showImmediateNotification(
          id: nearestUpcomingPlan.id!, 
          title: '🗓️ Pengingat Perjalanan Mendatang!',
          body: 'Perjalanan "${nearestUpcomingPlan.title}" ke ${nearestUpcomingPlan.destination} akan dimulai $dayText.',
        );
      }
    } catch (e) {
      print("Error checking/showing notification on login: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    final Color primaryColor = Theme.of(context).primaryColor;
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft, end: Alignment.bottomRight,
            colors: [ Colors.blue.shade200, Colors.white ],
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(32.0),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.explore, size: 80, color: primaryColor),
                  const SizedBox(height: 20),
                  ShaderMask(
                    shaderCallback: (bounds) => LinearGradient(
                      colors: [primaryColor, Colors.blue.shade800],
                      tileMode: TileMode.mirror,
                    ).createShader(bounds),
                    child: const Text(
                      'ExploreNESIA',
                      style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text('Your Personal Travel Planner', style: TextStyle(color: Colors.grey[700])),
                  const SizedBox(height: 40),
                  TextFormField(
                    controller: _usernameController,
                    decoration: InputDecoration(
                      labelText: 'Username',
                      prefixIcon: Icon(Icons.person_outline, color: primaryColor),
                      filled: true,
                      fillColor: Colors.white.withOpacity(0.8),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.0),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    validator: (value) => value!.isEmpty ? 'Username tidak boleh kosong' : null,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _passwordController,
                    decoration: InputDecoration(
                      labelText: 'Password',
                      prefixIcon: Icon(Icons.lock_outline, color: primaryColor),
                      filled: true,
                      fillColor: Colors.white.withOpacity(0.8),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.0),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    obscureText: true,
                    validator: (value) => value!.isEmpty ? 'Password tidak boleh kosong' : null,
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _login,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryColor,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
                        elevation: 5,
                      ),
                      child: const Text('LOGIN', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    ),
                  ),
                  TextButton(
                    onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const RegisterScreen())),
                    child: Text('Belum punya akun? Daftar di sini', style: TextStyle(color: Colors.grey[800])),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
