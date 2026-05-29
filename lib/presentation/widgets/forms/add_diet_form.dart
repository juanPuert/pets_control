import 'package:flutter/material.dart';

class AddDietForm extends StatelessWidget {
  const AddDietForm({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text("Planificar Comida"),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextFormField(decoration: const InputDecoration(labelText: "Nombre Comida")),
          TextFormField(decoration: const InputDecoration(labelText: "Porción")),
          TextFormField(decoration: const InputDecoration(labelText: "Hora (HH:mm)")),
        ],
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancelar")),
        ElevatedButton(onPressed: () {}, child: const Text("Registrar")),
      ],
    );
  }
}
