import 'package:flutter/material.dart';

class PillCard extends StatelessWidget {
  final String name;
  final String dosage;
  final String time;
  final bool taken;
  final ValueChanged<bool> onToggle;
  const PillCard({
    required this.name,
    required this.dosage,
    required this.time,
    required this.taken,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Container(
        width: 140,
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(name, style: TextStyle(fontWeight: FontWeight.bold)),
            Text(dosage),
            Text(time),
            Switch(value: taken, onChanged: onToggle),
          ],
        ),
      ),
    );
  }
}
