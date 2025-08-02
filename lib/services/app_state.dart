import 'package:flutter/material.dart';
import '../models/health_log.dart';
import '../models/medication.dart';
import '../models/reminder.dart';
import '../services/dummy_data.dart';

class AppState extends ChangeNotifier {
  List<HealthLog> logs = List.from(dummyLogs);
  List<Medication> meds = List.from(dummyMeds);
  List<Reminder> reminders = List.from(dummyReminders);

  void addLog(HealthLog log) {
    logs.insert(0, log);
    notifyListeners();
  }

  void toggleMedTaken(int index) {
    meds[index] = Medication(
      name: meds[index].name,
      dosage: meds[index].dosage,
      time: meds[index].time,
      taken: !meds[index].taken,
      expiry: meds[index].expiry,
    );
    notifyListeners();
  }

  void addReminder(Reminder reminder) {
    reminders.add(reminder);
    notifyListeners();
  }
}
