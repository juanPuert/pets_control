import 'package:flutter/material.dart';
import '../widgets/forms/add_diet_form.dart';

class DietScreen extends StatelessWidget {
  const DietScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Alimentación")),
      body: const Center(child: Text("Lista de Dietas")),
      floatingActionButton: FloatingActionButton(
        onPressed: () => showDialog(context: context, builder: (_) => const AddDietForm()),
        child: const Icon(Icons.add),
      ),
    );
  }
}

