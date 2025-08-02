import '../models/health_log.dart';
import '../models/medication.dart';
import '../models/mood.dart';
import '../models/reminder.dart';
import 'package:flutter/material.dart';

final List<Mood> dummyMoods = [
  Mood(level: 0, emoji: '😞', label: 'Very Low'),
  Mood(level: 1, emoji: '😐', label: 'Low'),
  Mood(level: 2, emoji: '😊', label: 'Neutral'),
  Mood(level: 3, emoji: '😁', label: 'Good'),
  Mood(level: 4, emoji: '🤩', label: 'Great'),
];

final List<HealthLog> dummyLogs = [
  HealthLog(
      date: DateTime.now(),
      type: LogType.mood,
      moodLevel: 3,
      color: Colors.teal),
  HealthLog(
      date: DateTime.now(), type: LogType.text, text: 'Walked 2km today.'),
  HealthLog(
      date: DateTime.now(),
      type: LogType.photo,
      imagePath: 'assets/sample_photo.png'),
  HealthLog(
      date: DateTime.now(),
      type: LogType.audio,
      audioPath: 'assets/sample_audio.mp3'),
];

final List<Medication> dummyMeds = [
  Medication(name: 'Aspirin', dosage: '100mg', time: '8:00 AM', taken: true),
  Medication(name: 'Vitamin D', dosage: '500 IU', time: '12:00 PM'),
  Medication(name: 'Metformin', dosage: '500mg', time: '8:00 PM'),
];

final List<Reminder> dummyReminders = [
  Reminder(
      title: 'Take Aspirin',
      type: 'pill',
      time: DateTime.now().add(Duration(hours: 1))),
  Reminder(
      title: 'Drink Water',
      type: 'water',
      time: DateTime.now().add(Duration(hours: 2))),
  Reminder(
      title: 'Doctor Appointment',
      type: 'appointment',
      time: DateTime.now().add(Duration(days: 1))),
];
