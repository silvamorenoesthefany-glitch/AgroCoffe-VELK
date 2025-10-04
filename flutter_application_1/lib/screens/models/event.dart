class Event {
  final String title;
  final String hour;   // formato: "14:30"
  final String status; // 'urgent', 'medium', 'long'

  Event({
    required this.title,
    required this.hour,
    required this.status,
  });

  @override
  String toString() => '$title - $hour';
}
