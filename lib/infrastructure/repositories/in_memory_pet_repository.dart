import '../../domain/entities/pet.dart';
import '../../domain/repositories/pet_repository.dart';

class InMemoryPetRepository implements PetRepository {
  final List<Pet> _pets = [
    Pet(
      id: "pet-1",
      name: "Copito",
      type: "Perro",
      breed: "Bichón Maltés",
      birthDate: DateTime(2024, 3, 10),
      weight: 4.5,
      emoji: "🐶",
    ),
  ];

  @override
  List<Pet> getPets() => _pets;

  @override
  void addPet(Pet pet) {
    _pets.add(pet);
  }
}
