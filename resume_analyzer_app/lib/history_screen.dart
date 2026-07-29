import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'api_service.dart';
import 'history_model.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  List<HistoryModel> history = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadHistory();
  }

  Future<void> loadHistory() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final userId = prefs.getInt("user_id") ?? 1;

      final data = await ApiService.getHistory(userId);

      if (!mounted) return;

      setState(() {
        history = data;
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

  Future<void> deleteItem(int id) async {
    try {
      await ApiService.deleteHistory(id);

      if (!mounted) return;

      await loadHistory();
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString()),
        ),
      );
    }
  }

  Color scoreColor(double score) {
    if (score >= 80) return Colors.green;
    if (score >= 60) return Colors.orange;
    return Colors.red;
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

    if (history.isEmpty) {
      return Scaffold(
        appBar: AppBar(
          title: const Text("History"),
        ),
        body: const Center(
          child: Text(
            "No Resume Analysis Yet",
            style: TextStyle(fontSize: 18),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Analysis History"),
      ),
      body: RefreshIndicator(
        onRefresh: loadHistory,
        child: ListView.builder(
          padding: const EdgeInsets.all(15),
          itemCount: history.length,
          itemBuilder: (context, index) {
            final item = history[index];

            return Dismissible(
              key: Key(item.id.toString()),
              direction: DismissDirection.endToStart,
              background: Container(
                alignment: Alignment.centerRight,
                padding: const EdgeInsets.only(right: 25),
                color: Colors.red,
                child: const Icon(
                  Icons.delete,
                  color: Colors.white,
                ),
              ),
              onDismissed: (_) => deleteItem(item.id),
              child: Card(
                elevation: 5,
                margin: const EdgeInsets.only(bottom: 15),
                child: Padding(
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.fileName,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),

                      const SizedBox(height: 10),

                      Text(
                        "Date : ${item.date}",
                      ),

                      const SizedBox(height: 10),

                      Row(
                        children: [
                          Chip(
                            label: Text(
                              "ATS ${item.atsScore.toStringAsFixed(1)}%",
                            ),
                            backgroundColor: scoreColor(
                              item.atsScore,
                            ).withValues(alpha: 0.15),
                          ),

                          const SizedBox(width: 8),

                          Chip(
                            label: Text(
                              "Match ${item.matchScore.toStringAsFixed(1)}%",
                            ),
                            backgroundColor: Colors.blue.withValues(
                              alpha: 0.15,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 10),

                      Chip(
                        label: Text(
                          "Resume ${item.resumeScore.toStringAsFixed(1)}",
                        ),
                        backgroundColor: Colors.purple.withValues(
                          alpha: 0.15,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}