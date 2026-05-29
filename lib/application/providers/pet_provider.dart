import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../../domain/entities/pet.dart';
import '../../domain/repositories/pet_repository.dart';
import '../../infrastructure/repositories/in_memory_pet_repository.dart';

// Provider for the repository
final petRepositoryProvider = Provider<PetRepository>((ref) {
  return InMemoryPetRepository();
});

// Provider for the list of pets
final petsProvider = StateNotifierProvider<PetListNotifier, List<Pet>>((ref) {
  final repository = ref.read(petRepositoryProvider);
  return PetListNotifier(repository);
});

class PetListNotifier extends StateNotifier<List<Pet>> {
  final PetRepository _repository;

  PetListNotifier(this._repository) : super(_repository.getPets());

  void addPet(Pet pet) {
    _repository.addPet(pet);
    state = List.from(_repository.getPets());
  }
}
