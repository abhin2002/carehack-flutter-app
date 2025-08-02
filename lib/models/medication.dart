class Medication {
  final String name;
  final String dosage;
  final String time;
  final bool taken;
  final DateTime? expiry;
  Medication({
    required this.name,
    required this.dosage,
    required this.time,
    this.taken = false,
    this.expiry,
  });
}
