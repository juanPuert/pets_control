import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../application/providers/pet_provider.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pets = ref.watch(petsProvider);
    // Asumimos que el primer elemento es la mascota "activa" por ahora
    final activePet = pets.isNotEmpty ? pets.first : null;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          if (activePet != null) ...[
            _PetHeroCard(pet: activePet),
            const SizedBox(height: 16),
            _SmartChecklist(pet: activePet),
          ] else
            const Text("No hay mascotas registradas"),
        ],
      ),
    );
  }
}

class _PetHeroCard extends StatelessWidget {
  final dynamic pet; // Usar tipo Pet real cuando se importe
  const _PetHeroCard({required this.pet});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.orange.shade50,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.orange.shade100),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(pet.emoji, style: const TextStyle(fontSize: 32)),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(pet.name, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              Text("${pet.type} • ${pet.breed}"),
            ],
          ),
        ],
      ),
    );
  }
}

class _SmartChecklist extends StatelessWidget {
  final dynamic pet;
  const _SmartChecklist({required this.pet});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          const Row(
            children: [
              Icon(Icons.notifications_active, color: Colors.amber),
              SizedBox(width: 8),
              Text("Agenda de Cuidado", style: TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 16),
          const Text("No hay tareas pendientes para hoy. ✨"),
        ],
      ),
    );
  }
}
