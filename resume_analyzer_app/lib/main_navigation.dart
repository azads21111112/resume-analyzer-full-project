import 'package:flutter/material.dart';

import 'home_screen.dart';
import 'dashboard_screen.dart';
import 'history_screen.dart';
import 'profile_screen.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() =>
      _MainNavigationState();
}

class _MainNavigationState
    extends State<MainNavigation> {

  int currentIndex = 0;

  final pages = const [

    HomeScreen(),

    DashboardScreen(),

    HistoryScreen(),

    ProfileScreen(),

  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: pages[currentIndex],

      bottomNavigationBar: NavigationBar(

        selectedIndex: currentIndex,

        onDestinationSelected: (value) {

          setState(() {

            currentIndex = value;

          });

        },

        destinations: const [

          NavigationDestination(

            icon: Icon(Icons.home),

            label: "Home",

          ),

          NavigationDestination(

            icon: Icon(Icons.dashboard),

            label: "Dashboard",

          ),

          NavigationDestination(

            icon: Icon(Icons.history),

            label: "History",

          ),

          NavigationDestination(

            icon: Icon(Icons.person),

            label: "Profile",

          ),

        ],
      ),
    );
  }
}