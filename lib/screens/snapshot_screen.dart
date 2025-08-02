import 'package:flutter/material.dart';

class SnapshotScreen extends StatelessWidget {
  const SnapshotScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final chartSections = [
      _ChartData(
          title: 'Mood Trends', icon: Icons.emoji_emotions, color: Colors.teal),
      _ChartData(
          title: 'Symptom Frequency',
          icon: Icons.healing,
          color: Colors.orange),
      _ChartData(
          title: 'Medication Adherence',
          icon: Icons.medication,
          color: Colors.indigo),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Health Snapshot'),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          ...chartSections.map((chart) => _ChartCard(chart: chart)).toList(),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                    content: Text('PDF exported successfully! (Demo)')),
              );
            },
            icon: const Icon(Icons.picture_as_pdf, color: Colors.white),
            label: const Text('Export as PDF'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.teal,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ChartData {
  final String title;
  final IconData icon;
  final Color color;

  _ChartData({required this.title, required this.icon, required this.color});
}

class _ChartCard extends StatelessWidget {
  final _ChartData chart;

  const _ChartCard({required this.chart});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: chart.color.withOpacity(0.15),
                  child: Icon(chart.icon, color: chart.color),
                ),
                const SizedBox(width: 12),
                Text(
                  chart.title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: chart.color,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Container(
              height: 120,
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0, end: 0.7),
                  duration: const Duration(seconds: 2),
                  builder: (context, value, child) => Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        width: 70,
                        height: 70,
                        child: CircularProgressIndicator(
                          value: value,
                          strokeWidth: 8,
                          color: chart.color,
                          backgroundColor: chart.color.withOpacity(0.15),
                        ),
                      ),
                      Text(
                        '${(value * 100).toInt()}%',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: chart.color,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
