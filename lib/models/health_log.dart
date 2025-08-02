import 'package:flutter/material.dart';

enum LogType { mood, symptom, medication, water, audio, photo, text }

class HealthLog {
  final DateTime date;
  final LogType type;
  final String? text;
  final String? imagePath;
  final String? audioPath;
  final int? moodLevel; // 0-4
  final Color? color;

  HealthLog({
    required this.date,
    required this.type,
    this.text,
    this.imagePath,
    this.audioPath,
    this.moodLevel,
    this.color,
  });
}
