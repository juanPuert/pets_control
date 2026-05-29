import 'package:flutter/material.dart';

class AddVaccineForm extends StatelessWidget {
  const AddVaccineForm({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text("Registrar Vacuna"),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextFormField(decoration: const InputDecoration(labelText: "Nombre Vacuna")),
          TextFormField(decoration: const InputDecoration(labelText: "Fecha Aplicación")),
          TextFormField(decoration: const InputDecoration(labelText: "Fecha Próxima")),
        ],
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancelar")),
        ElevatedButton(onPressed: () {}, child: const Text("Registrar")),
      ],
    );
  }
}
