import 'package:flutter/material.dart';

class AddAppointmentForm extends StatelessWidget {
  const AddAppointmentForm({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text("Agendar Cita"),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextFormField(decoration: const InputDecoration(labelText: "Motivo / Veterinario")),
          TextFormField(decoration: const InputDecoration(labelText: "Fecha")),
          TextFormField(decoration: const InputDecoration(labelText: "Hora")),
          TextFormField(decoration: const InputDecoration(labelText: "Notas")),
        ],
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancelar")),
        ElevatedButton(onPressed: () {}, child: const Text("Agendar")),
      ],
    );
  }
}
