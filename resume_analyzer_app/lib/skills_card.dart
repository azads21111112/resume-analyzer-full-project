import 'package:flutter/material.dart';

class SkillsCard extends StatelessWidget {
  final List<dynamic> atsChecks;
  final List<dynamic> matchedSkills;
  final List<dynamic> missingSkills;

  const SkillsCard({
    super.key,
    required this.atsChecks,
    required this.matchedSkills,
    required this.missingSkills,
  });

  Widget buildSection(
      String title,
      List<dynamic> items,
      Color color,
      IconData icon,
      ) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Row(
              children: [
                Icon(icon, color: color),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            if (items.isEmpty)
              const Text("No data available")
            else
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: items.map((item) {
                  return Chip(
                    label: Text(item.toString()),
                    backgroundColor: color.withOpacity(.15),
                  );
                }).toList(),
              ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        buildSection(
          "ATS Checks",
          atsChecks,
          Colors.orange,
          Icons.fact_check,
        ),

        buildSection(
          "Matched Skills",
          matchedSkills,
          Colors.green,
          Icons.check_circle,
        ),

        buildSection(
          "Missing Skills",
          missingSkills,
          Colors.red,
          Icons.cancel,
        ),
      ],
    );
  }
}