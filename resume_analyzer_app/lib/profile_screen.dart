
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/material.dart';

import 'login_screen.dart';
import 'profile_model.dart';
import 'api_service.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() =>
      _ProfileScreenState();
}

class _ProfileScreenState
    extends State<ProfileScreen> {

  ProfileModel? profile;

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadProfile();
  }



  Future<void> loadProfile() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final userId = prefs.getInt("user_id") ?? 1;

      final data = await ApiService.getProfile(userId);

      if (!mounted) return;

      setState(() {
        profile = data;
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        isLoading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString()),
        ),
      );
    }
  }




  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => LoginScreen(),
      ),
    );
  }



  Widget buildTile(
      String title,
      String value,
      IconData icon,
      Color color) {
    return Card(
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor:
          color.withValues(alpha: 0.15),
          child: Icon(
            icon,
            color: color,
          ),
        ),
        title: Text(title),
        subtitle: Text(value),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    if (isLoading) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    if (profile == null) {
      return const Scaffold(
        body: Center(
          child: Text("Profile not found"),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile"),
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),

        children: [

          const CircleAvatar(
            radius: 45,
            child: Icon(
              Icons.person,
              size: 50,
            ),
          ),

          const SizedBox(height: 20),

          Center(
            child: Text(
              profile!.name,
              style: const TextStyle(
                fontSize: 24,
                fontWeight:
                FontWeight.bold,
              ),
            ),
          ),

          Center(
            child: Text(
              profile!.email,
            ),
          ),

          const SizedBox(height: 25),

          buildTile(
            "Total Analysis",
            profile!.totalAnalysis.toString(),
            Icons.analytics,
            Colors.blue,
          ),

          buildTile(
            "Average ATS",
            "${profile!.averageATS.toStringAsFixed(1)}%",
            Icons.score,
            Colors.green,
          ),

          buildTile(
            "Average Match",
            "${profile!.averageMatch.toStringAsFixed(1)}%",
            Icons.handshake,
            Colors.orange,
          ),

          const SizedBox(height: 30),

          ElevatedButton.icon(
            onPressed: logout,
            icon: const Icon(Icons.logout),
            label: const Text("Logout"),
          ),
        ],
      ),
    );
  }
}