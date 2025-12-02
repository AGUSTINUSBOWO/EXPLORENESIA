
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../database/database_helper.dart';
import 'auth/login_screen.dart';
import 'user_detail_admin_screen.dart';

class AdminScreen extends StatefulWidget {
  const AdminScreen({Key? key}) : super(key: key);

  @override
  _AdminScreenState createState() => _AdminScreenState();
}

class _AdminScreenState extends State<AdminScreen> {
  final dbHelper = DatabaseHelper();
  String? _adminImagePath;


  @override
  void initState() {
    super.initState();
    _loadAdminProfilePicture();
  }

  Future<void> _loadAdminProfilePicture() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _adminImagePath = prefs.getString('admin_profile_picture');
    });
  }

  Future<void> _pickAdminImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('admin_profile_picture', image.path);
      setState(() {
        _adminImagePath = image.path;
      });
    }
  }

  void _logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('userId');
    await prefs.remove('username');
    await prefs.remove('isAdmin');
    if (mounted) {
      Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => const LoginScreen()), (Route<dynamic> route) => false);
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: const Text('Dasbor Admin'),
        backgroundColor: Colors.grey[900], 
        foregroundColor: Colors.white,
        centerTitle: true,
        actions: [IconButton(icon: const Icon(Icons.logout), onPressed: _logout, tooltip: 'Logout')],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildAdminHeader(),
          const Padding(
            padding: EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 8.0),
            child: Row(
              children: [
                Icon(Icons.people_outline, color: Colors.black54),
                SizedBox(width: 8),
                Text(
                  'Daftar Pengguna Terdaftar',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
                ),
              ],
            ),
          ),
          Expanded(child: _buildUsersList()),
        ],
      ),
    );
  }


  Widget _buildAdminHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20.0),
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
      ),
      child: Row(
        children: [
          InkWell(
            onTap: _pickAdminImage,
            child: Stack(
              alignment: Alignment.bottomRight,
              children: [
                CircleAvatar(
                  radius: 35,
                  backgroundColor: Colors.grey[700],
                  backgroundImage: _adminImagePath != null ? FileImage(File(_adminImagePath!)) : null,
                  child: _adminImagePath == null ? const Icon(Icons.admin_panel_settings, size: 35, color: Colors.white70) : null,
                ),
                const CircleAvatar(
                  radius: 12,
                  backgroundColor: Colors.blueAccent,
                  child: Icon(Icons.edit, size: 14, color: Colors.white),
                )
              ],
            ),
          ),
          const SizedBox(width: 16),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Selamat datang,', style: TextStyle(fontSize: 18, color: Colors.white70)),
              Text('Admin', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)),
            ],
          ),
        ],
      ),
    );
  }


  Widget _buildUsersList() {
    return FutureBuilder<List<Map<String, dynamic>>>(
      future: dbHelper.getAllUsers(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) return const Center(child: CircularProgressIndicator());
        if (!snapshot.hasData || snapshot.data!.isEmpty) return const Center(child: Text('Belum ada pengguna terdaftar.'));
        
        final users = snapshot.data!;
        return ListView.builder(
          padding: const EdgeInsets.all(8.0),
          itemCount: users.length,
          itemBuilder: (context, index) {
            final user = users[index];
            final imagePath = user['profilePicturePath'];
            return Card(
              elevation: 4,
              shadowColor: Colors.black.withOpacity(0.2),
              margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                leading: CircleAvatar(
                  radius: 25,
                  backgroundColor: Theme.of(context).primaryColor.withOpacity(0.1),
                  backgroundImage: imagePath != null ? FileImage(File(imagePath)) : null,
                  child: imagePath == null ? Text(user['username'][0].toUpperCase(), style: TextStyle(color: Theme.of(context).primaryColor, fontWeight: FontWeight.bold)) : null,
                ),
                title: Text(user['username'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                trailing: Icon(Icons.arrow_forward_ios, color: Colors.grey[400], size: 16),
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => UserDetailAdminScreen(userId: user['id'], username: user['username'])));
                },
              ),
            );
          },
        );
      },
    );
  }
}