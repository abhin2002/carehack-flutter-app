import 'package:flutter/material.dart';

class InsightsScreen extends StatelessWidget {
  const InsightsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final suggestions = [
      _InsightData(
        icon: Icons.bedtime,
        title: 'Sleep & Headaches',
        message: 'You reported headaches after poor sleep.',
        color: Colors.deepPurple,
        actionLabel: 'Sleep Tips',
      ),
      _InsightData(
        icon: Icons.sentiment_dissatisfied,
        title: 'Mood & Medication',
        message: 'Mood seems lower after medication.',
        color: Colors.indigo,
        actionLabel: 'Track Mood',
      ),
      _InsightData(
        icon: Icons.self_improvement,
        title: 'Mindfulness',
        message: 'Try this breathing exercise.',
        color: Colors.green,
        actionLabel: 'Start Exercise',
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Insights & Suggestions'),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: suggestions.length,
        itemBuilder: (context, index) {
          return _SuggestionCard(data: suggestions[index]);
        },
      ),
    );
  }
}

class _InsightData {
  final IconData icon;
  final String title;
  final String message;
  final Color color;
  final String actionLabel;

  const _InsightData({
    required this.icon,
    required this.title,
    required this.message,
    required this.color,
    required this.actionLabel,
  });
}

class _SuggestionCard extends StatelessWidget {
  final _InsightData data;
  const _SuggestionCard({required this.data});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      margin: const EdgeInsets.symmetric(vertical: 10),
      child: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: data.color.withOpacity(0.15),
                  child: Icon(data.icon, color: data.color),
                ),
                const SizedBox(width: 12),
                Text(
                  data.title,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                    color: data.color,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              data.message,
              style: const TextStyle(fontSize: 15),
            ),
            const SizedBox(height: 16),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: () {
                  // Action handler (future implementation)
                },
                icon: Icon(Icons.arrow_forward, size: 18, color: data.color),
                label: Text(
                  data.actionLabel,
                  style: TextStyle(color: data.color),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
