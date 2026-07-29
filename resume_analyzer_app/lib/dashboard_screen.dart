import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dashboard_model.dart';
import 'api_service.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  DashboardModel? dashboard;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadDashboard();
  }




  Future<void> loadDashboard() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final userId = prefs.getInt("user_id") ?? 1;

      dashboard = await ApiService.getDashboard(userId);

      if (!mounted) return;

      setState(() {
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        isLoading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error: $e"),
        ),
      );
    }
  }



  Widget buildCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Card(
      elevation: 5,
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Row(
          children: [
            CircleAvatar(
              radius: 28,
              backgroundColor: color.withValues(alpha: 0.15),
              child: Icon(
                icon,
                color: color,
                size: 30,
              ),
            ),
            const SizedBox(width: 18),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    value,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 24,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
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

    if (dashboard == null) {
      return const Scaffold(
        body: Center(
          child: Text("No dashboard data found"),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Dashboard"),
      ),
      body: RefreshIndicator(
        onRefresh: loadDashboard,
        child: ListView(
          padding: const EdgeInsets.all(15),
          children: [
            buildCard(
              title: "Total Analyses",
              value: dashboard!.totalAnalysis.toString(),
              icon: Icons.analytics,
              color: Colors.blue,
            ),
            buildCard(
              title: "Average ATS Score",
              value:
              "${dashboard!.averageATS.toStringAsFixed(1)}%",
              icon: Icons.score,
              color: Colors.green,
            ),
            buildCard(
              title: "Average Match Score",
              value:
              "${dashboard!.averageMatch.toStringAsFixed(1)}%",
              icon: Icons.handshake,
              color: Colors.orange,
            ),
            buildCard(
              title: "Average Resume Score",
              value: dashboard!.averageResumeScore
                  .toStringAsFixed(1),
              icon: Icons.description,
              color: Colors.purple,
            ),
            buildCard(
              title: "Best Job Match",
              value: dashboard!.bestJob,
              icon: Icons.work,
              color: Colors.red,
            ),
          ],
        ),
      ),
    );
  }
}