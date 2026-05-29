class DietRecord {
  final String id;
  final String petId;
  final String mealName;
  final String portion;
  final String time;
  final bool completedToday;

  DietRecord({
    required this.id,
    required this.petId,
    required this.mealName,
    required this.portion,
    required this.time,
    this.completedToday = false,
  });
}
