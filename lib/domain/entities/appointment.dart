class Appointment {
  final String id;
  final String petId;
  final String title;
  final DateTime date;
  final String time;
  final String? notes;
  final String status; // 'scheduled', 'completed'

  Appointment({
    required this.id,
    required this.petId,
    required this.title,
    required this.date,
    required this.time,
    this.notes,
    this.status = 'scheduled',
  });
}
