import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/app_state.dart';

class MedicationTrackerScreen extends StatelessWidget {
  const MedicationTrackerScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final meds = context.watch<AppState>().meds;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Medication Tracker'),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 24),
          child: Column(
            children: [
              const SizedBox(height: 16),
              // Pill List
              SizedBox(
                height: 170,
                child: meds.isEmpty
                    ? const Center(child: Text("No medications yet."))
                    : ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: meds.length,
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        itemBuilder: (context, i) {
                          final med = meds[i];
                          return _PillCard(
                            name: med.name,
                            dosage: med.dosage,
                            time: med.time,
                            taken: med.taken,
                            onToggle: (v) =>
                                context.read<AppState>().toggleMedTaken(i),
                          );
                        },
                      ),
              ),

              const SizedBox(height: 24),

              // Add Medication Button
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    minimumSize: const Size.fromHeight(50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  onPressed: () {
                    // TODO: Implement add medication form
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content: Text('Add medication coming soon!')),
                    );
                  },
                  icon: const Icon(Icons.add),
                  label: const Text('Add Medication'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PillCard extends StatelessWidget {
  final String name;
  final String dosage;
  final String time;
  final bool taken;
  final ValueChanged<bool> onToggle;

  const _PillCard({
    required this.name,
    required this.dosage,
    required this.time,
    required this.taken,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      margin: const EdgeInsets.symmetric(horizontal: 8),
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.medication,
                color: taken ? Colors.green : Colors.orange,
                size: 30,
              ),
              const SizedBox(height: 8),
              Text(
                name,
                style:
                    const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                textAlign: TextAlign.center,
              ),
              Text(dosage, style: const TextStyle(fontSize: 14)),
              Text('Time: $time',
                  style: const TextStyle(fontSize: 13, color: Colors.grey)),
              const Spacer(),
              Flexible(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Switch(
                      value: taken,
                      onChanged: onToggle,
                      activeColor: Colors.teal,
                    ),
                    Text(
                      taken ? 'Taken' : 'Missed',
                      style: TextStyle(
                        color: taken ? Colors.green : Colors.red,
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
