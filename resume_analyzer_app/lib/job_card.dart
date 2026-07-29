import 'package:flutter/material.dart';

class JobCard extends StatelessWidget {
  final List<dynamic> jobs;

  const JobCard({
    super.key,
    required this.jobs,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 10),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,
          children: [

            const Row(
              children: [
                Icon(
                  Icons.work,
                  color: Colors.indigo,
                ),
                SizedBox(width: 8),
                Text(
                  "Recommended Jobs",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const Divider(),

            if (jobs.isEmpty)
              const Text(
                "No job recommendations.",
              )
            else
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: jobs.map((job) {
                  return Chip(
                    avatar: const Icon(
                      Icons.work_outline,
                      size: 18,
                    ),
                    label: Text(
                      job.toString(),
                    ),
                    padding: const EdgeInsets.all(8),
                  );
                }).toList(),
              ),
          ],
        ),
      ),
    );
  }
}