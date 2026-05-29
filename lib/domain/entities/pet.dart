class Pet {
  final String id;
  final String name;
  final String type;
  final String breed;
  final DateTime birthDate;
  final double? weight;
  final String emoji;

  Pet({
    required this.id,
    required this.name,
    required this.type,
    required this.breed,
    required this.birthDate,
    this.weight,
    required this.emoji,
  });
}
