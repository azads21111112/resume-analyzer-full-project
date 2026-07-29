import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class SummaryCard extends StatelessWidget {
  final String summary;

  const SummaryCard({
    super.key,
    required this.summary,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 10),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Row(
              children: [
                const Icon(
                  Icons.smart_toy,
                  color: Colors.deepPurple,
                ),

                const SizedBox(width: 8),

                const Expanded(
                  child: Text(
                    "AI Resume Summary",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                IconButton(
                  icon: const Icon(Icons.copy),
                  tooltip: "Copy Summary",
                  onPressed: () {
                    Clipboard.setData(
                      ClipboardData(text: summary),
                    );

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          "Summary copied successfully!",
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),

            const Divider(),

            SelectableText(
              summary.isEmpty
                  ? "No summary available."
                  : summary,
              style: const TextStyle(
                fontSize: 16,
                height: 1.6,
              ),
            ),
          ],
        ),
      ),
    );
  }
}