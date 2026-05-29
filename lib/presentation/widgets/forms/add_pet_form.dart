import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../application/providers/pet_provider.dart';
import '../../../domain/entities/pet.dart';

class AddPetForm extends ConsumerStatefulWidget {
  const AddPetForm({super.key});

  @override
  ConsumerState<AddPetForm> createState() => _AddPetFormState();
}

class _AddPetFormState extends ConsumerState<AddPetForm> {
  final _nameController = TextEditingController();
  final _breedController = TextEditingController();
  final _weightController = TextEditingController();
  String _type = 'Perro';
  String _emoji = '🐶';

  final List<String> _emojiOptions = ['🐶', '🐱', '🐹', '🐰', '🦜', '🦎'];

  DateTime? _birthDate;
  final _birthDateController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _breedController.dispose();
    _weightController.dispose();
    _birthDateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
        padding: const EdgeInsets.all(24),
        constraints: const BoxConstraints(maxWidth: 500),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Row(children: [Icon(Icons.pets, color: Color(0xFFDF7A5F)), SizedBox(width: 8), Text("Registrar Mascota", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))]),
                IconButton(icon: const Icon(Icons.close), onPressed: () => Navigator.pop(context)),
              ],
            ),
            const SizedBox(height: 20),
            _buildTextField("Nombre", "Ej. Firulais, Michi", _nameController),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(child: _buildDropdown("Tipo de Animal", ["Perro", "Gato", "Otro"])),
                const SizedBox(width: 16),
                Expanded(child: _buildTextField("Raza", "Ej. Golden, Mestizo", _breedController)),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(child: _buildDatePicker("F. de Nacimiento")),
                const SizedBox(width: 16),
                Expanded(child: _buildTextField("Peso (kg)", "Ej. 12.5", _weightController, keyboardType: TextInputType.number)),
              ],
            ),
            const SizedBox(height: 16),
            const Text("Elegir Avatar (Emoji)", style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Row(
              children: _emojiOptions.map((e) => GestureDetector(
                onTap: () => setState(() => _emoji = e),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(color: _emoji == e ? Colors.orange.shade100 : Colors.transparent, borderRadius: BorderRadius.circular(12)),
                  child: Text(e, style: const TextStyle(fontSize: 24)),
                ),
              )).toList(),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancelar", style: TextStyle(color: Colors.grey))),
                const SizedBox(width: 16),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFDF7A5F), foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                  onPressed: () {
                    final newPet = Pet(
                      id: DateTime.now().toString(),
                      name: _nameController.text,
                      type: _type,
                      breed: _breedController.text,
                      birthDate: _birthDate ?? DateTime.now(),
                      weight: double.tryParse(_weightController.text),
                      emoji: _emoji,
                    );
                    ref.read(petsProvider.notifier).addPet(newPet);
                    Navigator.pop(context);
                  },
                  child: const Text("Guardar"),
                ),
              ],
            ),
          ],
        ),
      );
  }

  Widget _buildTextField(String label, String hint, TextEditingController controller, {TextInputType keyboardType = TextInputType.text}) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
      const SizedBox(height: 4),
      TextField(controller: controller, keyboardType: keyboardType, decoration: InputDecoration(hintText: hint, filled: true, fillColor: Colors.grey.shade50, border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none))),
    ]);
  }

  Widget _buildDropdown(String label, List<String> options) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
      const SizedBox(height: 4),
      DropdownButtonFormField<String>(
        value: _type,
        items: options.map((o) => DropdownMenuItem(value: o, child: Text(o))).toList(),
        onChanged: (v) => setState(() => _type = v!),
        decoration: InputDecoration(filled: true, fillColor: Colors.grey.shade50, border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none)),
      ),
    ]);
  }

  Widget _buildDatePicker(String label) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
      const SizedBox(height: 4),
      TextField(
        readOnly: true,
        controller: _birthDateController,
        decoration: InputDecoration(
          hintText: "dd/mm/aaaa",
          suffixIcon: const Icon(Icons.calendar_today),
          filled: true,
          fillColor: Colors.grey.shade50,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
        ),
        onTap: () async {
          final DateTime? picked = await showDatePicker(
            context: context,
            initialDate: _birthDate ?? DateTime.now(),
            firstDate: DateTime(2000),
            lastDate: DateTime.now(),
          );
          if (picked != null && picked != _birthDate) {
            setState(() {
              _birthDate = picked;
              _birthDateController.text = "${picked.day}/${picked.month}/${picked.year}";
            });
          }
        },
      ),
    ]);
  }
}
