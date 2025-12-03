import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'tools_screen.dart';
import 'profile_screen.dart';
import 'ai_screen.dart'; 
import 'game_screen.dart'; 

class MainScreen extends StatefulWidget {
  const MainScreen({Key? key}) : super(key: key);

  @override
  _MainScreenState createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;
  static const List<Widget> _screens = <Widget>[
    HomeScreen(),
    ToolsScreen(),
    AiScreen(),
    GameScreen(), 
    ProfileScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: _screens,
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[

          BottomNavigationBarItem(
            icon: Icon(Icons.home_filled),
            label: 'Beranda',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.construction_outlined),
            label: 'Fitur',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.auto_awesome),
            label: 'AI',
          ),
 
          BottomNavigationBarItem(
            icon: Icon(Icons.videogame_asset), 
            label: 'Game',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profil',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Theme.of(context).primaryColor,
        unselectedItemColor: Colors.grey, 
        onTap: _onItemTapped,
        
  
        type: BottomNavigationBarType.fixed, 
        
        showUnselectedLabels: true, 
        selectedFontSize: 12,
        unselectedFontSize: 12,
      ),
    );
  }
}