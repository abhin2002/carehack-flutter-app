class Reminder {
  final String title;
  final String type; // e.g. 'pill', 'water', 'appointment', 'bill'
  final DateTime time;
  final bool enabled;
  Reminder(
      {required this.title,
      required this.type,
      required this.time,
      this.enabled = true});
}
