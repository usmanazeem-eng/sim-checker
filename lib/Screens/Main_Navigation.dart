import 'package:flutter/material.dart';


import 'sim_webview_screen.dart';
import 'guide_screen.dart';
import 'about_screen.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;

  final List<Widget> _screens =  [
    SimWebViewScreen(),   // index 0 → DEFAULT SCREEN

    GuideScreen(),        // index 3
    AboutScreen(),        // index 4
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,

      // MAIN CONTENT
      body: _screens[_currentIndex],

      // BOTTOM NAVIGATION
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },

        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.black.withOpacity(0.25),
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,
        selectedLabelStyle: const TextStyle(fontFamily: 'Poppins'),
        unselectedLabelStyle: const TextStyle(fontFamily: 'Poppins'),

        items: const [

          BottomNavigationBarItem(
            icon: Icon(Icons.menu_book),
            label: "Guide",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.sim_card),
            label: "SIM",
          ),


          BottomNavigationBarItem(
            icon: Icon(Icons.info_outline),
            label: "About",
          ),
        ],
      ),
    );
  }
}
