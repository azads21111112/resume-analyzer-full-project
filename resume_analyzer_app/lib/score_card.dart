import 'package:flutter/material.dart';

class ScoreCard extends StatelessWidget {
  final double atsScore;
  final double matchScore;
  final double resumeScore;

  const ScoreCard({
    super.key,
    required this.atsScore,
    required this.matchScore,
    required this.resumeScore,
  });

  Widget buildItem(String title, String value, Color color) {
    return Expanded(
      child: Card(
        elevation: 4,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            vertical: 20,
            horizontal: 10,
          ),
          child: Column(
            children: [
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 15),
              Text(
                value,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        buildItem(
          "ATS Score",
          "${atsScore.toStringAsFixed(1)}%",
          Colors.green,
        ),

        const SizedBox(width: 10),

        buildItem(
          "Match",
          "${matchScore.toStringAsFixed(1)}%",
          Colors.blue,
        ),

        const SizedBox(width: 10),

        buildItem(
          "Resume",
          "${resumeScore.toStringAsFixed(1)}%",
          Colors.orange,
        ),
      ],
    );
  }
}