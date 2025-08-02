import 'package:flutter/material.dart';

class ReminderCenterScreen extends StatelessWidget {
  const ReminderCenterScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Reminders'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _ReminderTile(title: 'Medicine', enabled: true),
          _ReminderTile(title: 'Water Intake', enabled: false),
          _ReminderTile(title: 'Entry Prompt', enabled: true),
          _ReminderTile(title: 'Bill Expiry', enabled: false),
        ],
      ),
    );
  }
}

class _ReminderTile extends StatelessWidget {
  final String title;
  final bool enabled;
  const _ReminderTile({required this.title, required this.enabled});
  @override
  Widget build(BuildContext context) {
    return SwitchListTile(
      title: Text(title),
      value: enabled,
      onChanged: (v) {},
    );
  }
}
