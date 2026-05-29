import 'package:flutter/material.dart';
import '../widgets/forms/add_pet_form.dart';

class AddPetScreen extends StatelessWidget {
  const AddPetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Registrar Mascota")),
      body: const SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: AddPetForm(),
        ),
      ),
    );
  }
}
