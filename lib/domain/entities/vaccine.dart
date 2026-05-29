class Vaccine {
  final String id;
  final String petId;
  final String name;
  final DateTime dateAdministered;
  final DateTime dateDue;

  Vaccine({
    required this.id,
    required this.petId,
    required this.name,
    required this.dateAdministered,
    required this.dateDue,
  });
}
