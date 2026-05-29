import 'package:flutter/material.dart';
import '../widgets/forms/add_vaccine_form.dart';
import '../widgets/forms/add_appointment_form.dart';

class HealthScreen extends StatelessWidget {
  const HealthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Salud")),
      body: const Center(child: Text("Historial de Salud (Vacunas/Citas)")),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            heroTag: "addVaccine",
            onPressed: () => showDialog(context: context, builder: (_) => const AddVaccineForm()),
            child: const Icon(Icons.vaccines),
          ),
          const SizedBox(height: 10),
          FloatingActionButton(
            heroTag: "addAppt",
            onPressed: () => showDialog(context: context, builder: (_) => const AddAppointmentForm()),
            child: const Icon(Icons.calendar_today),
          ),
        ],
      ),
    );
  }
}

