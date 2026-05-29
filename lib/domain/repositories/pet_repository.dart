import '../../domain/entities/pet.dart';

abstract class PetRepository {
  List<Pet> getPets();
  void addPet(Pet pet);
}
